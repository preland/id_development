# id

id stands for inherently determinable: what a program does, which code runs, what each name means and what each value may become can be read off the source without running it and without guessing.

Run `./bootstrap.sh` once. It builds the compiler and tools, and is safe to re-run.

There is no documentation except `docs/SPEC.md`, which says what the language is. The code is the documentation: search it with the tools below. Never write README or .md files; write only .id and .idml (a hook enforces this).

Where is function NAME defined:

`$ ./id --where graphics_open`

Which functions have TEXT in their name:

`$ ./id --search sha256`

What an error code means and how to fix it:

`$ ./id --explain E0402`

Callees of a function (add --callers for callers):

`$ idc/tools/calltree.sh demos/hello main`

Which programs use a function:

`$ rg -l graphics_open -g '*.id' demos`
