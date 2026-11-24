# Documentation index

> **Status: describes current practice.** Every document in this directory is
> listed here once, with what it is for, and nothing that is not in this
> directory is listed. `idc/tests/run.sh` (section `core_rest`) fails when a
> `docs/*.md` file is missing from this table or a row names a file that does
> not exist. A document's own first line says whether it describes what is
> built, a plan, or a proposal; this page does not repeat that.

Numbers that change (functions, cases, untested functions, depth, the mutation
score, benchmark ratios) are not written in any document. They are in
[`STATUS.md`](STATUS.md), which `idc/tools/statusgen` writes from the tree, or
come from the command a document names.

## Rules you will hit first

The compiler enforces these before anything else. Each row links to its
[`ERRORS.md`](ERRORS.md) entry; `idc --explain CODE` prints the same text.

| rule | limit | code | the usual fix |
| --- | --- | --- | --- |
| functions per file | 3 (a function and its `chain` segments count as one) | [E0203](ERRORS.md#e0203-too-many-functions-in-one-file) | move the extra functions into a new file in the same directory |
| actions per block | 3: each statement, `if`, `else` and `while`; `return` is free | [E0201](ERRORS.md#e0201-a-block-performs-more-than-three-actions) | `chain` into a new block, or split into two functions |
| nesting | 2 levels of `if`/`while` | [E0202](ERRORS.md#e0202-code-is-nested-more-than-two-levels-deep) | move the innermost block into its own function |
| nested calls | 1 level of call inside an argument: `f(g(x))`, not `f(g(h(x)))` | [E0205](ERRORS.md#e0205-a-call-nested-two-levels-deep-in-an-argument) | name the inner result on its own line, pass the name |
| one-operation function | a function that is only one operation on its inputs, such as `n + n`, is rejected | [E0408](ERRORS.md#e0408-a-function-that-is-one-operation-on-its-inputs) | write the expression at the call site |
| duplicate logic | two functions with the same signature and logic | [E0402](ERRORS.md#e0402-two-functions-with-the-same-signature-and-logic) | delete one and call the other (check the standard library first) |
| test cases | at least 2 per function, different behaviours | [E0501](ERRORS.md#e0501-a-function-has-fewer-than-two-test-cases) | add `(ARGS):(EXPECTED)` lines under the function (`docs/TESTS.md`) |

Function and variable names are program-wide and shared with idstd: a name idstd
declares is taken ([E0401](ERRORS.md#e0401-two-functions-with-one-name)). Start
every name in your project with its own prefix (`mygame_edge`, not `graph_edge`);
idstd's are in the prefix table under "Status" in `/home/preland/git/idstd/README.md`.
A variable keeps one type program-wide, so `exponent` as `int[]` in one file and `int` in another is [E0303](ERRORS.md#e0303-one-name-two-types).
E0402 is reported, not fixed: `idc` and `idc --fix` both leave your function in place, so delete it yourself and call idstd's public function.

`--allow-untested` skips only the two-case rule, for code that is not finished
yet; it is a way to get started, not a way to ship (root `README.md`).

## Language and compiler

| doc | what it is for |
| --- | --- |
| [`SPEC.md`](SPEC.md) | what an `id` program means: the language, normative, each claim a case under `idc/tests/conform/` |
| [`STRUCTS.md`](STRUCTS.md) | records (`struct`): the design, its decisions, and what was built |
| [`ASM.md`](ASM.md) | `asm` functions and the platform triples that select among them |
| [`DISPATCH.md`](DISPATCH.md) | calling a function chosen at run time: the proposal and what function values replaced |
| [`MEMORY.md`](MEMORY.md) | freeing memory before exit: the design and the first slice of it |
| [`THREADS.md`](THREADS.md) | threads: the audit of what the runtime shares, the options, and the slices built |
| [`ERRORS.md`](ERRORS.md) | every error code the compiler emits, with the example each is tested against |
| [`DIAGNOSTICS.md`](DIAGNOSTICS.md) | the diagnostic record and its output formats |
| [`HACKING.md`](HACKING.md) | changing the language: where each feature lives in the compiler, the bootstrap rule, the loop |
| [`BUDGET.md`](BUDGET.md) | `IDC_BUDGET`: a build that pauses at a time budget (exit 75) and continues when run again |

## Tests

| doc | what it is for |
| --- | --- |
| [`TESTS.md`](TESTS.md) | test cases as part of a function: the case form, the rules, mutation score, how the harness runs |
| [`STATUS.md`](STATUS.md) | generated: per-tree counts, cases per function, shape, test sections, benchmark ratios, mutation score |

## Backends, interop and performance

| doc | what it is for |
| --- | --- |
| [`BACKENDS.md`](BACKENDS.md) | making the self-hosted compiler backend-agnostic: the plan and which steps have landed |
| [`LLVM.md`](LLVM.md) | the LLVM target and the IR it is printed from |
| [`INTEROP.md`](INTEROP.md) | id and JavaScript, id as a library, calling C from id, id instead of Python, and translating C to id |
| [`INTERPRETER.md`](INTERPRETER.md) | an interpreted mode: the scoping and the milestone built |
| [`PERFORMANCE.md`](PERFORMANCE.md) | how far id is from C and Rust, how it is measured, and what the numbers are attributed to |
| [`RELIANCES.md`](RELIANCES.md) | where this project is not written in `id`, with the cost of moving each piece |
| [`NON_ID_INVENTORY.md`](NON_ID_INVENTORY.md) | snapshot of 2026-11-16: every non-id dependency (C, shell, awk, external tool calls) in the umbrella, compiler and library |
| [`NON_ID_INVENTORY_2.md`](NON_ID_INVENTORY_2.md) | snapshot of 2026-11-16: the same inventory for the editor, kernel, vscode, c2id and idem submodules |
| [`C_NEEDED.md`](C_NEEDED.md) | snapshot of 2026-11-16: how much hand-written C in `idstd/host` is still necessary |
| [`LLVM_STATE.md`](LLVM_STATE.md) | snapshot of 2026-11-16: the LLVM back end against the C back end, by measurement |

## Projects and programs

| doc | what it is for |
| --- | --- |
| [`PROJECT.md`](PROJECT.md) | starting an `id` project: the layout rules, the project model, the standard library, the things that go wrong |
| [`UI.md`](UI.md) | the GUI toolkit, laid out by idml |
| [`EDITOR.md`](EDITOR.md) | the OpenDocument editor |
| [`QUILL.md`](QUILL.md) | the word processor grown from the editor: plan, seams and work packages |
| [`KERNEL.md`](KERNEL.md) | the kernel and the runtime under it |
| [`RUNNING.md`](RUNNING.md) | running the kernel and the editor |
| [`HYPRLAND.md`](HYPRLAND.md) | running the graphics demos without losing your place, for one compositor |
| [`RUBRIC.md`](RUBRIC.md) | what each row of the ecosystem assessment has to show before it is graded A |
