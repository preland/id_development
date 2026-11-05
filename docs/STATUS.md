# Status

> **Status: generated.** Written by `statusgen --write` from the working tree, never by hand. A number that changes belongs here and nowhere else: other documents point to this page or to the command that prints the number.

Regenerate it from the checkout root, with `IDSTD_HOME` set when the standard library is not beside the checkout:

```
idc/bin/idc idc/tools/statusgen -o statusgen
./statusgen --write
```

`idc/tests/run.sh statusgen` fails when this page is not what `statusgen` prints now, so a merge that changes a count also regenerates the page.

## Trees

| tree | files | functions | cases | short of two | exempt |
|---|---:|---:|---:|---:|---:|
| `bench` | 97 | 214 | 444 | 0 | 0 |
| `blocks` | 269 | 622 | 1836 | 0 | 0 |
| `c2id` | 1106 | 2707 | 5728 | 297 | 0 |
| `callgraph` | 50 | 105 | 239 | 0 | 0 |
| `daw` | 1105 | 2655 | 7399 | 52 | 0 |
| `demos` | 336 | 718 | 1642 | 0 | 0 |
| `editor` | 152 | 383 | 875 | 0 | 0 |
| `gym` | 299 | 616 | 2385 | 0 | 0 |
| `iconcheck` | 5 | 10 | 25 | 0 | 0 |
| `idem` | 1105 | 2547 | 5356 | 0 | 0 |
| `idmcp` | 62 | 140 | 550 | 0 | 0 |
| `idtheme` | 18 | 45 | 109 | 0 | 0 |
| `kernel` | 107 | 238 | 503 | 11 | 0 |
| `launcher` | 83 | 187 | 626 | 0 | 0 |
| `quill` | 613 | 1455 | 4015 | 0 | 0 |
| `quillcheck` | 74 | 186 | 552 | 0 | 0 |
| `themecheck` | 22 | 60 | 151 | 0 | 0 |
| `trials` | 383 | 900 | 2752 | 0 | 0 |
| `uicheck` | 7 | 19 | 40 | 0 | 0 |
| `videos` | 272 | 571 | 1475 | 0 | 0 |
| `idc/compiler` | 1802 | 4569 | 11769 | 3 | 0 |
| `idc/driver` | 7 | 18 | 36 | 0 | 0 |
| `idc/runtime` | 82 | 173 | 376 | 0 | 0 |
| `idc/tools` | 671 | 1643 | 4470 | 3 | 0 |
| `idstd/core/data` | 176 | 450 | 1352 | 0 | 0 |
| `idstd/core/fmt` | 457 | 1100 | 3839 | 0 | 0 |
| `idstd/core/learn` | 12 | 27 | 175 | 0 | 0 |
| `idstd/core/math` | 23 | 57 | 155 | 0 | 0 |
| `idstd/core/text` | 94 | 227 | 809 | 0 | 0 |
| `idstd/host/dev` | 147 | 286 | 623 | 0 | 0 |
| `idstd/host/io` | 271 | 494 | 1468 | 0 | 0 |
| `idstd/host/num` | 20 | 16 | 91 | 0 | 0 |
| `idstd/host/os` | 125 | 189 | 483 | 0 | 0 |
| `idstd/kit/app` | 11 | 30 | 76 | 0 | 0 |
| `idstd/kit/media` | 566 | 1466 | 4016 | 2 | 0 |
| `idstd/kit/ui` | 383 | 938 | 2906 | 0 | 0 |
| **all** | 11012 | 26061 | 69346 | 368 | 0 |
| of which idstd | 2285 | 5280 | 15993 | 2 | 0 |

*short of two* counts the functions with fewer than two test cases that the compiler does not exempt: only a native, or in `idc/runtime` a function named after a runtime helper, is exempt (a freestanding function that reaches an `asm` body is short like any other until the asm function has a host overload), and `kernel` and `idc/runtime` are asked of the compiler with the flags `idc/tools/kbuild` builds them with. Functions are found by their headers (`idc/tools/lib/fnhead`) and their cases by `mutscore lint`, not by the compiler's own parse. `idc/tests` is not counted: it holds the inputs of the compiler's own tests, some of which break the rules on purpose. `statusgen --untested [TREE]` lists the functions that are short.

## Cases per function

| tree | 0 cases | 1 | 2 | 3-4 | 5+ |
|---|---:|---:|---:|---:|---:|
| `bench` | 0 | 0 | 201 | 13 | 0 |
| `blocks` | 0 | 0 | 336 | 219 | 67 |
| `c2id` | 297 | 0 | 1859 | 493 | 58 |
| `callgraph` | 0 | 0 | 90 | 11 | 4 |
| `daw` | 52 | 0 | 1489 | 893 | 221 |
| `demos` | 0 | 0 | 586 | 123 | 9 |
| `editor` | 0 | 0 | 311 | 67 | 5 |
| `gym` | 0 | 0 | 203 | 254 | 159 |
| `iconcheck` | 0 | 0 | 6 | 4 | 0 |
| `idem` | 0 | 0 | 2412 | 111 | 24 |
| `idmcp` | 0 | 0 | 43 | 60 | 37 |
| `idtheme` | 0 | 0 | 36 | 6 | 3 |
| `kernel` | 11 | 0 | 197 | 25 | 5 |
| `launcher` | 0 | 0 | 85 | 62 | 40 |
| `quill` | 0 | 0 | 878 | 466 | 111 |
| `quillcheck` | 0 | 0 | 78 | 92 | 16 |
| `themecheck` | 0 | 0 | 44 | 12 | 4 |
| `trials` | 0 | 0 | 464 | 320 | 116 |
| `uicheck` | 0 | 0 | 17 | 2 | 0 |
| `videos` | 0 | 0 | 377 | 165 | 29 |
| `idc/compiler` | 0 | 3 | 2849 | 1536 | 181 |
| `idc/driver` | 0 | 0 | 18 | 0 | 0 |
| `idc/runtime` | 0 | 0 | 153 | 18 | 2 |
| `idc/tools` | 3 | 0 | 1027 | 494 | 119 |
| `idstd/core/data` | 0 | 0 | 250 | 143 | 57 |
| `idstd/core/fmt` | 0 | 0 | 520 | 365 | 215 |
| `idstd/core/learn` | 0 | 0 | 1 | 8 | 18 |
| `idstd/core/math` | 0 | 0 | 33 | 19 | 5 |
| `idstd/core/text` | 0 | 0 | 119 | 38 | 70 |
| `idstd/host/dev` | 0 | 0 | 252 | 31 | 3 |
| `idstd/host/io` | 0 | 0 | 283 | 148 | 63 |
| `idstd/host/num` | 0 | 0 | 1 | 4 | 11 |
| `idstd/host/os` | 0 | 0 | 121 | 60 | 8 |
| `idstd/kit/app` | 0 | 0 | 23 | 5 | 2 |
| `idstd/kit/media` | 0 | 2 | 987 | 350 | 127 |
| `idstd/kit/ui` | 0 | 0 | 532 | 278 | 128 |
| **all** | 363 | 5 | 16881 | 6895 | 1917 |
| of which idstd | 0 | 2 | 3122 | 1449 | 707 |

A distribution, not a mean: a mean of two is met by one function with many cases beside others with none.

## Shape

| tree | filler dirs | max depth | median depth | silent | echo | bare | count | constant |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `bench` | 0 | 5 | 3 | 4 | 15 | 0 | 0 | 0 |
| `blocks` | 0 | 2 | 1 | 0 | 6 | 0 | 0 | 0 |
| `c2id` | 15 | 11 | 5 | 3250 | 2020 | 6 | 982 | 0 |
| `callgraph` | 0 | 1 | 1 | 0 | 0 | 0 | 0 | 0 |
| `daw` | 0 | 3 | 2 | 67 | 132 | 4 | 120 | 0 |
| `demos` | 2 | 9 | 4 | 44 | 31 | 43 | 35 | 0 |
| `editor` | 5 | 8 | 5 | 2 | 14 | 2 | 41 | 0 |
| `gym` | 0 | 2 | 1 | 0 | 44 | 0 | 0 | 0 |
| `iconcheck` | 0 | 1 | 1 | 0 | 0 | 0 | 0 | 0 |
| `idem` | 23 | 15 | 6 | 9 | 71 | 25 | 1035 | 0 |
| `idmcp` | 0 | 2 | 1 | 2 | 15 | 0 | 0 | 0 |
| `idtheme` | 0 | 4 | 2 | 0 | 1 | 0 | 0 | 0 |
| `kernel` | 5 | 8 | 5 | 17 | 3 | 2 | 30 | 0 |
| `launcher` | 0 | 1 | 1 | 0 | 39 | 0 | 0 | 0 |
| `quill` | 16 | 11 | 6 | 1 | 76 | 0 | 3 | 0 |
| `quillcheck` | 4 | 9 | 5 | 1 | 27 | 0 | 0 | 0 |
| `themecheck` | 1 | 4 | 3 | 0 | 6 | 0 | 2 | 0 |
| `trials` | 3 | 8 | 5 | 3 | 90 | 0 | 3 | 0 |
| `uicheck` | 0 | 2 | 1 | 3 | 1 | 0 | 0 | 0 |
| `videos` | 0 | 2 | 1 | 0 | 75 | 0 | 0 | 0 |
| `idc/compiler` | 67 | 14 | 8 | 150 | 130 | 7 | 654 | 711 |
| `idc/driver` | 1 | 2 | 1 | 11 | 0 | 0 | 0 | 0 |
| `idc/runtime` | 5 | 5 | 3 | 3 | 4 | 1 | 0 | 0 |
| `idc/tools` | 22 | 7 | 4 | 20 | 151 | 3 | 15 | 0 |
| `idstd/core/data` | 0 | 2 | 2 | 0 | 37 | 0 | 0 | 0 |
| `idstd/core/fmt` | 0 | 3 | 1 | 0 | 49 | 20 | 6 | 0 |
| `idstd/core/learn` | 0 | 0 | 0 | 0 | 1 | 0 | 0 | 0 |
| `idstd/core/math` | 0 | 1 | 1 | 0 | 3 | 0 | 0 | 0 |
| `idstd/core/text` | 0 | 2 | 1 | 0 | 5 | 0 | 3 | 0 |
| `idstd/host/dev` | 0 | 3 | 2 | 0 | 4 | 0 | 0 | 0 |
| `idstd/host/io` | 0 | 4 | 2 | 0 | 4 | 0 | 4 | 0 |
| `idstd/host/num` | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| `idstd/host/os` | 0 | 2 | 1 | 0 | 1 | 0 | 0 | 0 |
| `idstd/kit/app` | 0 | 2 | 2 | 0 | 0 | 0 | 0 | 0 |
| `idstd/kit/media` | 0 | 3 | 2 | 0 | 40 | 0 | 94 | 0 |
| `idstd/kit/ui` | 0 | 3 | 2 | 0 | 3 | 0 | 22 | 0 |
| **all** | 169 | 15 | 3 | 3587 | 3098 | 113 | 3049 | 711 |
| of which idstd | 0 | 4 | 2 | 0 | 147 | 20 | 129 | 0 |

*filler dirs* are directories named more, rest, tail, cont or partN. *depth* is the number of directories between a tree's root and a source file; *median* is the lower median. *silent*, *echo*, *bare*, *count* (a case whose only assertions are call counts) and *constant* (a case whose only assertions call a function that returns a literal) are the cases `mutscore lint` finds that prove nothing (docs/TESTS.md, "Mutation score").

## Test sections

`idc/tests/run.sh --list` shows the sections and their indices: `core`, `core_parse`, `core_guard`, `core_self`, `core_fix`, `core_rest`, `invalid_1of4`, `invalid_2of4`, `invalid_3of4`, `invalid_4of4`, `diagnostics`, `diagnostics_docs` (3 parts), `runtime_invalid`, `self_host_build_demos`, `self_host_build_link`, `self_host_build_project` (3 parts), `self_host_build_stage0`, `self_host_build_boot_cold`, `self_host_build_expr`, `backends_fs`, `backends_fs_list`, `backends_ipc`, `backends_link`, `backends_link_lib`, `backends_link_att`, `backends_link_pkg`, `backends_link_gfx`, `backends_demos`, `backends_display`, `backends_galaxy`, `backends_galaxy_run`, `stdlib_import`, `stdlib_dce`, `stdlib_precheck`, `wasm`, `wasm_js`, `wasm_js_std`, `lib`, `lib_csv`, `opt`, `conform_bytes`, `conform_chan`, `conform_eprint`, `conform_float`, `conform_flow`, `conform_fn`, `conform_free_1of4`, `conform_free_2of4`, `conform_free_3of4`, `conform_free_4of4`, `conform_int`, `conform_list_1of2`, `conform_list_2of2`, `conform_order`, `conform_store`, `conform_str`, `conform_struct`, `conform_trap`, `conform_closure`, `conform_const`, `conform_leak`, `conform_cabi`, `tests_feature` (5 parts), `fix`, `idstd_real` (3 parts), `kernel_build`, `kernel_boot`, `kernel_kfree`, `editor`, `mutscore`, `statusgen`, `gui_1of4`, `gui_2of4`, `gui_3of4`, `gui_4of4`, `tmpguard` (22 parts)

## Benchmarks

### Wall time, ratio to gcc-O2 (lower is faster)
| bench | gcc-O2 | gcc-O3n | clang-O2 | rust-O3 | rust-O3n | id-c | id-llvm |
|---|---|---|---|---|---|---|---|
| nbody | 1.00 | 0.94 | 0.88 | 0.66 | 0.61 | 1.03 | 2.71 |
| spectral | 1.00 | 1.00 | 1.23 | 1.46 | 1.41 | 1.00 | 1.29 |
| fannkuch | 1.00 | 1.10 | 1.04 | 0.80 | 0.79 | 1.09 | 2.10 |
| mandel | 1.00 | 1.00 | 0.98 | 0.98 | 0.98 | 0.99 | 0.81 |
| btrees | 1.00 | 1.00 | 1.13 | 0.75 | 0.75 | 3.13 | 3.71 |
| fasta | 1.00 | 0.98 | 0.85 | 0.88 | 0.85 | 1.04 | 1.13 |
| knuc | 1.00 | 1.00 | 1.04 | 1.32 | 1.31 | 3.95 | 4.34 |
| sortb | 1.00 | 1.00 | 0.80 | 1.00 | 1.03 | 1.34 | 1.89 |
| strbuild | 1.00 | 1.00 | 1.00 | 0.75 | 0.77 | 3.14 | 3.68 |
| expr | 1.00 | 0.82 | 0.77 | 0.82 | 0.82 | 1.00 | 1.45 |
| csv | 1.00 | 1.00 | 1.10 | 2.14 | 2.14 | 6.10 | 6.38 |
| json | 1.00 | 0.96 | 0.96 | 0.81 | 0.81 | FAIL | FAIL |

From `bench/results/results.md`, which the benchmark program `bench/run` writes (docs/PERFORMANCE.md).

## Mutation score

No mutscore results. Run `mutscore run ROOT --out bench/results/mutscore` until it says `0 left`; `mutscore report bench/results/mutscore --tsv` then prints the score this page reads (docs/TESTS.md, "Mutation score").

## Untested functions

`statusgen --untested [TREE]` prints each function with fewer than two cases as `PATH:LINE NAME (N cases)`; the list is not copied here because it changes with every function written.

## Workplan

From `.claude/plan.json`: the id, title and status of each item and step, nested by phase, item and step. Notes are left out, so the page moves only when a status or the shape of the plan does.

- `A` Grade A on all 14 ecosystem tasks (active)
  - `P0` Clear the decks and define done (done)
    - `P0.1` Finish open hand-off items (init_units ruling, bootstrap regen, core-case lanes) (done)
    - `P0.2` Write an A-grade rubric per row: flagship program, perf bar vs C, blind-agent build trial, soak/limits test (done)
    - `P0.1b` Mutation-adequacy pass on the compiler (mutscore-driven), after the regen (done)
    - `P0.3` Fix doc drift: MEMORY.md vs QUILL.md on freeing; idstd README module table; JSON bench FAIL cause recorded (done)
    - `P0.4` Make idem engine/editor pass --check again (done)
    - `P0.5` Decide platform scope for an A (Linux only, or Linux+macOS+Windows) (done)
  - `P1` Language and runtime foundations (active)
    - `P1.1` Memory: everything freed (finish escape analysis + ownership for strings, structs, flat store) (active)
      - `P1.1a` Inventory what is still freed only at exit (per allocation kind) (done)
      - `P1.1b` Close each kind; RSS-slope test over N iterations, resumable, <=60s steps (active)
        - `P1.1b1` Lists passed to natives are freed: audit C shims, mark non-retaining parameters `borrows` (step 7 L2) (done)
        - `P1.1b2` SPEC.md: Native contracts / borrows section the compiler cites (done)
        - `P1.1b3` Step 7 L3: word parameters get keeps bits in the escape summary (analysis only) (done)
        - `P1.1b4` Step 7 L4: scratch proof for alloc/mem_of_str-rooted word locals (analysis only; report accepted fraction of production sites) (done)
        - `P1.1b5` Step 7 L5: store free lists + emitted frees (hosted C, LLVM twin); L0 slope flat on c/llvm/wasm (done)
        - `P1.1b6` Step 7 L6: extend the scratch proof to alias locals where idstd hot paths are refused (str_pad, errtext, tree text) (done)
        - `P1.1b7` Step 7 L7: bytes twins for fs_load-style APIs, migrate callers, retire word-box API (active)
        - `P1.1b8` Step 7 L8: IDW_KEEPS for natives; shout measurement flat in tests/wasm_js (active)
        - `P1.1b9` Step 7 L9: freestanding store free list; fork F9 (mem_of_str alias vs copy) for the user (done)
        - `P1.1b10` Step 2b: structs reached by name (param/element made fresh by callee): design (done)
        - `P1.1b11` Verify the earlier steps 1-6 with the leak conform area on c/llvm/wasm (allocated == freed per case) (done)
        - `P1.1b12` Step 2b implementation: structs freed when reached by name (done)
          - `P1.1b12a` S1 moves by name (strings and structs into constructors); cases free/62-67 (done)
          - `P1.1b12b` S2 lists of structs get a deep-free kind (C+LLVM); cases free/68-70 (done)
          - `P1.1b12c` S3 read-only element alias; cases free/71-72 (done)
          - `P1.1b12d` S4 replaced-field free + literal field store; cases free/73-74 (done)
          - `P1.1b12e` S5 summary tweak for callee-pushed structs; cases free/75-76 (done)
          - `P1.1b12f` S6 docs drift: MEMORY.md 3.5b/idfr_NAME, README closures row (done)
        - `P1.1b13` idc: compiler self-rebuild resumable in ≤60 s chunks (progress persists across killed runs) (done)
          - `P1.1b13a` Measure: lex vs parse/check time of the stage-1 frontend over compiler/parse (<=60 s probes) (done)
          - `P1.1b13b` Design: resumable rebuild (options + recommendation) for the user (done)
          - `P1.1b13c` Implement the chosen design; a compiler edit verifies in <=60 s chunks (done)
      - `P1.1c` wasm: growable heap instead of the 1 MiB cap (done)
    - `P1.2` bytes type (NUL-safe binary) end to end: builtins, idstd fs/sock/http, C and wasm boundaries (active)
    - `P1.3` Integer model: unsigned 32/64, wide multiply (u64xu64->u128), checked vs wrapping ops, constant-time primitives (active)
    - `P1.4` SIMD: vector types or guaranteed auto-vectorisation of bounds-hoisted loops (active)
    - `P1.5` Concurrency: share-nothing channels/actors + pure noalloc real-time tier (active)
      - `P1.5a` Channels between threads that own their state (active)
      - `P1.5b` noalloc proof + real-time actor kind (id code on the audio thread) (todo)
      - `P1.5c` Event-loop runtime (epoll scheduler) usable from id without hand-rolling (todo)
    - `P1.6` C ABI v2: structs by value/pointer, function-pointer tables, persistent library state, callbacks from C into id (active)
      - `P1.6a` Struct layout across the boundary (repr C) (todo)
      - `P1.6b` Export vtables / accept host callbacks (closures that survive to C) (todo)
      - `P1.6c` Freestanding shared object (no libc) for kernel/plugin hosts (todo)
    - `P1.7` Perf parity: get every bench within the rubric bar (knuc, csv, strbuild, btrees, json) (active)
    - `P1.8` I/O path performance to the same 1.25x bar: buffered/zero-copy IO, sendfile/splice, batched syscalls, parsing without copies (todo)
    - `P1.9` Test diagnostics print floats round-trippably (done)
    - `P1.10` Bug: int variable inside a float[] list literal stores garbage (done)
    - `P1.11` Remove idc --allow-untested (user, 2026-11-02): every project builds with two cases per function (active)
      - `P1.11a` Inventory every tree that builds with --allow-untested (done)
      - `P1.11b` idstd_md5_block second case (the one row every idc tool and demo lacked) (done)
      - `P1.11c` ccrun input-pump cases pin the real main.id size (done)
      - `P1.11d` daw/mcp builds without the flag (done)
      - `P1.11e` daw/engine builds without the flag (done)
      - `P1.11f` daw/gui builds without the flag (done)
      - `P1.11g` idc compiler/parse: fix_xreset4 second case (done)
      - `P1.11h` Umbrella projects built with the flag reach zero untested rows (c2id, idem, others per P1.11a) (active)
      - `P1.11i` idc's own uses of the flag removed (tool builds ccrun/idlayout/iddiag/idwhere, lib precheck, --keeps) and tools/scripts (idtest.sh, regen_bootstrap.sh, casework.sh, mutscore, tmpguard, buildrun, kbuild, idrun) (active)
      - `P1.11j` Delete the --allow-untested flag from bin/idc, docs and tests (todo)
  - `P2` idstd libraries, in dependency order (active)
    - `P2.1` Data and compression (active)
      - `P2.1a` Full JSON (tree, \u escapes, errors) and CSV in idstd (done)
      - `P2.1b` DEFLATE encoder (zip writer, gzip, PNG, HTTP) (done)
        - `P2.1b1` Stored + fixed-Huffman blocks with LZ77 hash-chain matcher (done)
        - `P2.1b2` gzip and zlib framing (crc32, new adler32) (done)
        - `P2.1b3` External proof: gzip -t and gzip -dc | cmp on 3 files; size vs gzip -6 (done)
        - `P2.1b4` NAMES.md registration (done)
        - `P2.1b5` Dynamic-Huffman blocks (code lengths limited to 15) (done)
      - `P2.1c` Embedded KV/database (or SQLite via FFI) for web backends and daemons (done)
    - `P2.2` Crypto core (active)
      - `P2.2a` Hashes: SHA-2 family, SHA-3/Keccak, BLAKE2b, HMAC, HKDF (done)
        - `P2.2a1` SHA-512 and SHA-384 (done)
        - `P2.2a2` idstd names checker (.tests/tool) builds again (= vs == comparisons) (done)
        - `P2.2a3` HMAC-SHA256 and HMAC-SHA512 (RFC 4231 vectors) (done)
        - `P2.2a4` HKDF-SHA256 (RFC 5869 case 1) (done)
        - `P2.2a5` SHA-3/Keccak (done)
        - `P2.2a6` BLAKE2b (done)
        - `P2.2a7` E0705 false positive: sha512 directory rejected as a numbered copy of sha256 (done)
      - `P2.2b` Symmetric: ChaCha20-Poly1305, AES-GCM (done)
      - `P2.2c` Field/bigint arithmetic, X25519, Ed25519, P-256 (done)
      - `P2.2d` Constant-time test harness (timing variance checks on secret-dependent code) (done)
    - `P2.3` Networking (active)
      - `P2.3a` TLS 1.3 client+server (X.509 parsing, cert verification) (active)
      - `P2.3b` HTTP/1.1 complete: keep-alive, chunked, range, redirects, gzip; concurrent server on P1.5 (active)
      - `P2.3c` WebSocket; HTTP/2 later if the rubric asks (done)
    - `P2.4` Media codecs (active)
      - `P2.4a` Images: PNG, JPEG (enc/dec), WebP decode, colour management (ICC basics) (active)
      - `P2.4b` Audio: FLAC, Ogg/Vorbis or Opus, MP3 decode; resampler (active)
      - `P2.4c` Video: MP4/MKV demux+mux in id; decode/encode via FFI (VA-API / system libs) (todo)
      - `P2.4d` Pure-id video codec (one modern codec) replacing the FFI path (parked)
    - `P2.5` Devices and OS (todo)
      - `P2.5a` Audio: ALSA + JACK backends, device choice/hot-plug, MIDI in/out (todo)
      - `P2.5b` GPU: Vulkan (or GL compute) binding for image/video/game (todo)
      - `P2.5c` Daemon kit: daemonize, pidfile, sd_notify, log rotation, reload on SIGHUP (active)
  - `P3` Shared UI and app framework (build once, used by rows 7-11, 14) (todo)
    - `P3.1` Native idml renderer complete; external idml files parse; one tiler instead of three (todo)
    - `P3.2` Wayland: clipboard, IME, touch, GL/Vulkan surfaces, HiDPI (todo)
    - `P3.3` Text: shaping (complex scripts, bidi), CFF/variable fonts, .ttc (todo)
    - `P3.4` App kit: document model, undo/redo, autosave, file dialogs, plugin loading, accessibility (todo)
    - `P3.5` Canvas/compositor: layered tiled surfaces with GPU path (shared by image, video, DAW, game) (todo)
  - `P4` Flagships (one per row, cheapest first) (todo)
    - `R1` Simple CLI: reference CLI + arg parser + blind-agent trial (todo)
    - `R2` Sorting: idstd sort at parity with C qsort/pdqsort, perf-bounded cases (todo)
    - `R4` Daemon: long-running service with flat RSS soak (todo)
    - `R3` Website: HTTPS static + API backend serving real traffic (todo)
    - `R6` Web app: id_webdemo grown to a real app, verified in a real browser (todo)
    - `R7` Desktop app: a polished native utility on the app kit (todo)
    - `R11` Game engine: idem shipping a game with threaded frame loop (todo)
    - `R8` Word processor: quill to daily-driver (.odt/.docx round-trip) (todo)
    - `R5` Kernel module: loadable Linux module written in id (todo)
    - `R9` Image editor: layers, brushes, filters, PNG/JPEG, large canvases (todo)
    - `R12` Crypto: Monero block/tx verifier that syncs testnet (todo)
    - `R13` VST/CLAP plugin running in a real host (todo)
    - `R14` DAW: tracks, mixing, plugin hosting, MIDI (active)
      - `R14.1` DSP primitives (osc, SVF, biquad, env, LFO, delay lines) (done)
      - `R14.2` Instruments: poly/supersaw, fm, drums, sampler (done)
      - `R14.3` Effects: eq, comp+sidechain, limiter, gate, reverb, delay, chorus, phaser, flanger, distortion, bitcrusher, autofilter, utility (done)
      - `R14.4` MIDI I/O: rawmidi discovery, non-blocking I/O, parser/encoder (done)
      - `R14.5` APC mini mk2 native control surface (Ableton-style session ring, modes, LEDs) (done)
      - `R14.6` Project model: .iddaw line format, edits, undo/redo (done)
      - `R14.7` Engine: transport, clip launch, arrangement, automation, mixer/sends, meters, recording, offline render (done)
      - `R14.8` Control protocol over unix socket (done)
      - `R14.9` MCP server daw-mcp (typed tools, resources, headless engine) (done)
      - `R14.10` GUI: session, arrangement, mixer, devices, piano roll, browser (active)
      - `R14.11` Integration: dispatcher, APC in engine, GUI+MCP live, demo projects (active)
      - `R14.12` Plugin hosting (CLAP/VST) (active)
      - `R14.13` Human verification pass (done)
      - `R14.14` Time-signature and tempo map (changes mid-song, odd meters, tempo ramps) (done)
      - `R14.15` Automation curve shapes (per-point curve, mixer volume/pan/send automation) (done)
      - `R14.16` APC faders apply on first move (no pickup dead zone) (done)
      - `R14.17` Showcase track that pushes the application (odd/changing meters, curved automation, resampling, many devices) (active)
      - `R14.18` Stand-out features (user 2026-11-02: 'complex features that would allow this to stand out') (active)
        - `R14.18a` Granular instrument (grain size/density/position/spray/pitch, freeze) on samples (done)
        - `R14.18b` Modulation system: LFO / envelope follower / random sources routable to any device or mixer parameter, depth per route (Bitwig-style) (done)
        - `R14.18c` Spectral effects: FFT freeze/blur, spectral delay, vocoder (done)
        - `R14.18d` Multiband upward/downward compression (OTT-style) (done)
        - `R14.18e` Generative clips: per-note probability, ratchets, Euclidean patterns, follow actions (done)
        - `R14.18f` Microtonal tuning (Scala .scl) per instrument (done)
        - `R14.18g` Physical modeling instrument (Karplus-Strong strings, modal percussion) (done)
        - `R14.18h` Resampling: bounce-in-place to an audio clip, reverse, stretch (done)
      - `R14.19` Test debt: remove --allow-untested from the DAW builds (active)
    - `R10` Video editor: timeline, decode/encode, GPU effects (todo)
  - `X` Cross-cutting, every phase (todo)
    - `X.1` Discoverability: diagnostics name the fix; idstd searchable by intent (todo)
    - `X.2` Re-run the 14-row assessment after each phase; update grades (todo)
    - `X.3` Platform pass per row after its Linux A: aarch64 Linux, macOS M4, Windows 11 (todo)
    - `X.4` Compiler batch in <= 10 min, ideally < 5 (pipeline optimization; P1/P2 paused for it, user 2026-11-05) (active)
      - `X.4a` Measure each batch part and profile the front end (done)
      - `X.4b` Fix the front-end, unit-build, sharding and precheck costs (10 commits in idc) (done)
      - `X.4c` Pool schedule: 6 wide x 2 unit jobs, core_self first and un-niced, its steps parallel (alone 105 -> 65 s) (done)
      - `X.4d` Next front-end hotspots: done fn_index (4 callers), const_add memo, esc_xscan index; rejected per-function case index (2%) and (name, unit) variable index (0%); left: count_file/check_file_at, reg_report3 (active)
      - `X.4e` Cut conform CPU: done cached LLVM runtime object (-12% conform job-s); left: bin/idc per-build overhead (~0.1 s), wasm steps (todo)

## Known debt

The `debt` list of each item in `.claude/plan.json`.

- `P1.1b7`: idc compiler/parse/conf.id lines 126-127: NUL-byte trap advice still names stdio_slurp (retired); say stdio_slurp_bytes at the next compiler batch.
- `P1.1b7`: trials/play does not build: show.id and fix/a.id call aud_sine_s16, which is not in idstd e315a15 (pre-existing); w72 pl_open cases unchecked because of it.
- `P1.1b7`: No gate builds a c2id-translated program against current idstd: idstd b668715 broke every translation (E0402 fd_k vs idstd_csv_error) for 2 days unnoticed. Add one c2id case build to the idstd gate.
- `P1.1b13`: 2026-11-04 measured on the GMKtec: cold stage-1 rebuild after sync is one ~130 s step (frontend 71 s, cases 28 s, link 10 s), not two <=55 s runs; a warm compiler/parse --check is 29 s. Lanes (58 s cap) still cannot rebuild stage 1.
- `P1.5a`: idrun has no channel builtins.
- `P1.5a`: The exit close epilogue needs an owned kind for end types in the escape pass (esc_dkind, esc_free_base, esc_c_ty fall through to list defaults).
- `P1.6`: lw_cx_loc (back/ir/build/.../set.id) still tests cx_kind "view" and adds an unused idvl_ alloca per list local
- `P1.6`: lw_cx_vpick has no unit case for int[]
- `P1.6`: a user function named like a builtin (copy) gives a confusing E0640
- `P1.6`: conform_free ~130 s, conform_trap ~106 s, core_self 251 s, core_parse ~120 s exceed the 60 s rule
- `P1.6`: four ERRORS.md struct examples (E0831/32/34/41) are unchecked text blocks
- `P1.6`: std precheck goes cold silently after every rebuild (~100-145 s, no output)
- `P1.6`: free/95 export-replacement leak (C2b)
- `P1.6`: a word into an i32 field is still E0623
- `P1.7`: The shallow-free mutation of the unwrap was never run.
- `P1.11h`: statusgen exits 2 with no message when its 55 s mutscore build (cli/build.id sg_mutbuild) is killed by a cold library precheck: it prints the empty output. Warm with `idc/bin/idc idc/tools/mutscore` at 180 s first. The error should name the build and the limit.
- `P1.11h`: The path-free precheck key (idc d03d3371) is not yet shown to hit across two workspace paths.
- `P2.1`: HTTP server does not gzip responses (title lists HTTP for the DEFLATE encoder).
- `P2.1`: kv_compact leaves the open handle stale (caller must reopen).
- `P2.2`: No RSA signature verification (RSASSA-PKCS1-v1_5 / PSS) and no general bigint: TLS cannot verify RSA certificate chains.
- `P2.2`: AES table S-box is not cache-constant-time (P1.3 ct goal); no AES decrypt.
- `P2.2`: statusgen has no ct row; hmac_sha256 fixed-vs-random |t| 476 unexplained.
- `P2.2d`: statusgen has no ct row yet.
- `P2.4a`: WebP mutant next.id grouped(0) -> symbol(0) did not go red at G6: the body.id end-to-end case either cannot tell group 0 from group 1 for pixel 13 or was not run (check with IDC_SHOW_NOT_RUN=1, or build a fixture whose two groups give different green).
- `X.4`: The std pre-check and the whole-idstd run keep separate pass lists, so a batch runs the 16000 stdlib cases twice unless the program build is --no-std.
- `X.4`: statusgen fails with "mutscore lint printed no summary for the tree c2id" under batch load only (r10); alone it is green. Not investigated.
- `X.4`: tests/cache.sh "a build creates one front-end cache entry (had 0, now 3)" is red and was already red at 1cef29ba; cache.sh is not a run.sh section, so no gate runs it.
- `X.4`: Outside the batch, wasm_js_std and lib fail "a lib_exports name that is an idstd function is refused": the fixture idstd_daemon_fixture_double (idstd 4d5c002, P2.5c) has the logic of the tests' twice helper, so E0402 fires first. Already red before the pipeline work. idstd fixtures share the uniqueness space with user programs, so any x*2 helper collides.
- `X.4`: Outside the batch, diagnostics_docs_2 fails the E0808 Correct example: native weigh has no linux implementation, so the example cannot build. Already red before the pipeline work (docs/ERRORS.md, C ABI v2).
- `X.4`: tools/libgen, jsgen, iddiag and idwhere are still built straight to their cache path; ccrun raced that way (71b514c0), these have not been seen failing.
- `X.4`: tools/buildrun fixture br_t_ok tests a shell variable named out, so an exported out in the environment turns its failing case green-or-red (found when batch.sh exported out).
