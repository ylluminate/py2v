"""External module lookup walks dot-prefixes in O(depth) without scanning all modules."""

import ast
from collections.abc import Mapping
from pathlib import Path
import sys
import unittest

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "frontend"))
import infer
import symbols


class _NoScanMapping(Mapping):
    """Mapping that forbids full-table iteration so O(N) scans fail deterministically."""

    def __init__(self, data: dict) -> None:
        self._data = data
        self.lookups = 0

    def __getitem__(self, key: str):
        self.lookups += 1
        return self._data[key]

    def __contains__(self, key: object) -> bool:
        self.lookups += 1
        return key in self._data

    def __iter__(self):
        raise AssertionError("external_entry must not iterate over all external modules")

    def __len__(self) -> int:
        return len(self._data)


def _reference_external_entry(externals: dict, qualified: str):
    """Original longest-prefix scan over externals, used as the behavioral oracle."""
    if qualified in externals:
        return {"kind": "module", "module": qualified}
    for module in sorted(externals, key=lambda x: (-len(x), x)):
        if not qualified.startswith(module + "."):
            continue
        path = qualified[len(module) + 1:].split(".")
        summary = externals[module]
        name = path.pop(0)
        entry = None
        if name in summary.get("functions", {}):
            entry = {"kind": "function", "module": module, "name": name,
                     "data": summary["functions"][name]}
        elif name in summary.get("classes", {}):
            entry = {"kind": "class", "module": module, "name": name,
                     "data": summary["classes"][name]}
        elif name in summary.get("variables", {}):
            entry = {"kind": "variable", "module": module, "name": name,
                     "data": summary["variables"][name]}
        if entry is None:
            continue
        while path:
            child = path.pop(0)
            if entry["kind"] == "class":
                cls = entry["data"]
                if child in cls.get("methods", {}):
                    entry = {"kind": "function", "module": module,
                             "name": entry["name"] + "." + child,
                             "data": cls["methods"][child]}
                elif child in cls.get("fields", {}):
                    entry = {"kind": "field", "module": module, "name": child,
                             "data": cls["fields"][child]}
                else:
                    return None
            else:
                return None
        return entry
    return None


def _make_analyzer(externals) -> infer.Analyzer:
    tree = ast.parse("x = 1\n", filename="case.py")
    table = symbols.analyze(tree)
    return infer.Analyzer(tree, table, externals=externals, module_name="case", is_package=False)


class InferExternalLookupTest(unittest.TestCase):
    def test_prefix_lookup_matches_longest_prefix_oracle(self) -> None:
        int_t = {"k": "int"}
        str_t = {"k": "str"}
        externals = {
            "": {
                "variables": {"leading": {"inferred": int_t}},
            },
            "a": {
                "functions": {"top": {"params": [], "ret_inferred": int_t}},
                "classes": {
                    "b": {
                        "methods": {"c": {"params": [], "ret_inferred": str_t}},
                        "fields": {"flag": {"inferred": int_t}},
                    },
                },
                "variables": {"v": {"inferred": str_t}},
            },
            "a.b": {
                "functions": {"own": {"params": [], "ret_inferred": int_t}},
                "classes": {
                    "Box": {
                        "methods": {"get": {"params": [], "ret_inferred": int_t}},
                        "fields": {"val": {"inferred": str_t}},
                    },
                },
            },
            "a.bc": {
                "variables": {"x": {"inferred": int_t}},
            },
            "pkg.sub.leaf": {
                "functions": {"run": {"params": [], "ret_inferred": str_t}},
            },
        }
        guarded = _NoScanMapping(externals)
        analyzer = _make_analyzer(guarded)
        queries = [
            "",
            ".leading",
            ".missing",
            "a",
            "a.top",
            "a.v",
            "a.b",
            "a.b.own",
            "a.b.c",          # a.b lacks 'c', must fall back to class 'b' in module 'a'
            "a.b.flag",       # a.b lacks 'flag', must fall back to class 'b' in module 'a'
            "a.b.Box",
            "a.b.Box.get",
            "a.b.Box.val",
            "a.b.Box.missing",  # matched class in longer module -> returns None, no fallback
            "a.b.own.extra",
            "a.bc.x",
            "a.b.x",          # must not match sibling prefix a.bc
            "pkg",
            "pkg.sub",
            "pkg.sub.leaf",
            "pkg.sub.leaf.run",
            "re.compile",
            "os.path.join",
            "plain_missing",
        ]
        for query in queries:
            with self.subTest(query=query):
                self.assertEqual(
                    analyzer.external_entry(query),
                    _reference_external_entry(externals, query),
                )

    def test_negative_results_are_cached(self) -> None:
        externals = {
            f"yt_dlp.extractor.site_{i:04d}": {"functions": {}, "classes": {}, "variables": {}}
            for i in range(500)
        }
        guarded = _NoScanMapping(externals)
        analyzer = _make_analyzer(guarded)

        self.assertIsNone(analyzer.external_type("urllib.parse.urljoin"))
        lookups_after_first = guarded.lookups
        self.assertLessEqual(lookups_after_first, 6)
        for _ in range(50):
            self.assertIsNone(analyzer.external_type("urllib.parse.urljoin"))
        self.assertEqual(guarded.lookups, lookups_after_first)

        cls_t = analyzer.p.add("class", class_binding=None, name="unknown.pkg.Widget")
        self.assertIsNone(analyzer.external_class(cls_t))
        lookups_after_cls = guarded.lookups
        self.assertLessEqual(lookups_after_cls - lookups_after_first, 6)
        for _ in range(50):
            self.assertIsNone(analyzer.external_class(cls_t))
        self.assertEqual(guarded.lookups, lookups_after_cls)

    def test_inference_uses_prefix_lookup_over_large_project_summaries(self) -> None:
        externals = {
            f"pkg.mod_{i:04d}": {
                "module": f"pkg.mod_{i:04d}",
                "is_package": False,
                "functions": {"f": {"params": [], "ret_inferred": {"k": "int"}, "ret_assumed": {"k": "int"}}},
                "classes": {},
                "variables": {},
            }
            for i in range(1200)
        }
        guarded = _NoScanMapping(externals)
        source = (
            "import re\n"
            "import os.path\n"
            "from pkg.mod_0777 import f\n\n"
            "def work(p: str):\n"
            "    _ = re.compile(p)\n"
            "    _ = os.path.join(p, 'a')\n"
            "    return f()\n"
        )
        tree = ast.parse(source, filename="caller.py")
        table = symbols.analyze(tree)
        facts = infer.run(tree, table, externals=guarded, module_name="caller", is_package=False)
        work_fn = next(fn for fn in facts.functions if table.bindings[fn["binding"]].name == "work")
        self.assertEqual(facts.types[work_fn["ret_inferred"]]["k"], "int")


if __name__ == "__main__":
    unittest.main()
