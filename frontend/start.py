"""Run ast_dump as an imported module.

Python keeps the compiled form of a module, but it compiles the script it is started with
every time. For ast_dump.py that took most of the time of a small translation.
"""
import ast_dump

ast_dump.main()
