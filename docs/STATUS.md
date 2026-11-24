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
| `bench` | 97 | 213 | 442 | 0 | 0 |
| `blocks` | 267 | 616 | 1824 | 0 | 0 |
| `c2id` | 1104 | 2699 | 5712 | 297 | 0 |
| `callgraph` | 50 | 103 | 235 | 0 | 0 |
| `daw` | 1105 | 2655 | 7399 | 52 | 0 |
| `demos` | 327 | 699 | 1597 | 0 | 0 |
| `editor` | 151 | 379 | 863 | 0 | 0 |
| `gym` | 299 | 613 | 2380 | 0 | 0 |
| `iconcheck` | 5 | 10 | 25 | 0 | 0 |
| `idem` | 1080 | 2524 | 5314 | 0 | 0 |
| `idmcp` | 62 | 140 | 550 | 0 | 0 |
| `idtheme` | 17 | 43 | 105 | 0 | 0 |
| `interview` | 162 | 410 | 798 | 144 | 0 |
| `kernel` | 107 | 233 | 495 | 10 | 0 |
| `launcher` | 83 | 185 | 622 | 0 | 0 |
| `quill` | 611 | 1437 | 3981 | 0 | 0 |
| `quillcheck` | 74 | 183 | 545 | 0 | 0 |
| `themecheck` | 22 | 57 | 145 | 0 | 0 |
| `trials` | 381 | 891 | 2728 | 0 | 0 |
| `uicheck` | 7 | 18 | 38 | 0 | 0 |
| `videos` | 272 | 571 | 1475 | 0 | 0 |
| `idc/compiler` | 1978 | 4994 | 13017 | 9 | 0 |
| `idc/driver` | 7 | 17 | 34 | 0 | 0 |
| `idc/runtime` | 149 | 337 | 902 | 0 | 0 |
| `idc/tools` | 908 | 2204 | 6037 | 0 | 0 |
| `idstd/core/data` | 231 | 562 | 1720 | 1 | 0 |
| `idstd/core/fmt` | 486 | 1165 | 4182 | 0 | 0 |
| `idstd/core/learn` | 12 | 27 | 175 | 0 | 0 |
| `idstd/core/math` | 25 | 61 | 193 | 0 | 0 |
| `idstd/core/text` | 117 | 279 | 1062 | 0 | 0 |
| `idstd/host/dev` | 147 | 280 | 618 | 0 | 0 |
| `idstd/host/io` | 338 | 642 | 1869 | 0 | 0 |
| `idstd/host/num` | 24 | 24 | 143 | 0 | 0 |
| `idstd/host/os` | 123 | 175 | 453 | 0 | 0 |
| `idstd/kit/app` | 11 | 29 | 74 | 0 | 0 |
| `idstd/kit/media` | 580 | 1488 | 4108 | 2 | 0 |
| `idstd/kit/ui` | 382 | 923 | 2876 | 0 | 0 |
| **all** | 11801 | 27886 | 74736 | 515 | 0 |
| of which idstd | 2476 | 5655 | 17473 | 3 | 0 |

*short of two* counts the functions with fewer than two test cases that the compiler does not exempt: only a native, or in `idc/runtime` a function named after a runtime helper, is exempt (a freestanding function that reaches an `asm` body is short like any other until the asm function has a host overload), and `kernel` and `idc/runtime` are asked of the compiler with the flags `idc/tools/kbuild` builds them with. Functions are found by their headers (`idc/tools/lib/fnhead`) and their cases by `mutscore lint`, not by the compiler's own parse. `idc/tests` is not counted: it holds the inputs of the compiler's own tests, some of which break the rules on purpose. `statusgen --untested [TREE]` lists the functions that are short.

## Cases per function

| tree | 0 cases | 1 | 2 | 3-4 | 5+ |
|---|---:|---:|---:|---:|---:|
| `bench` | 0 | 0 | 200 | 13 | 0 |
| `blocks` | 0 | 0 | 330 | 219 | 67 |
| `c2id` | 297 | 0 | 1851 | 493 | 58 |
| `callgraph` | 0 | 0 | 88 | 11 | 4 |
| `daw` | 52 | 0 | 1489 | 893 | 221 |
| `demos` | 0 | 0 | 571 | 119 | 9 |
| `editor` | 0 | 0 | 308 | 67 | 4 |
| `gym` | 0 | 0 | 201 | 252 | 160 |
| `iconcheck` | 0 | 0 | 6 | 4 | 0 |
| `idem` | 0 | 0 | 2387 | 112 | 25 |
| `idmcp` | 0 | 0 | 43 | 60 | 37 |
| `idtheme` | 0 | 0 | 34 | 6 | 3 |
| `interview` | 144 | 0 | 128 | 111 | 27 |
| `kernel` | 10 | 0 | 193 | 25 | 5 |
| `launcher` | 0 | 0 | 83 | 62 | 40 |
| `quill` | 0 | 0 | 859 | 467 | 111 |
| `quillcheck` | 0 | 0 | 76 | 91 | 16 |
| `themecheck` | 0 | 0 | 41 | 12 | 4 |
| `trials` | 0 | 0 | 458 | 317 | 116 |
| `uicheck` | 0 | 0 | 16 | 2 | 0 |
| `videos` | 0 | 0 | 377 | 165 | 29 |
| `idc/compiler` | 0 | 9 | 3078 | 1683 | 224 |
| `idc/driver` | 0 | 0 | 17 | 0 | 0 |
| `idc/runtime` | 0 | 0 | 222 | 91 | 24 |
| `idc/tools` | 0 | 0 | 1353 | 690 | 161 |
| `idstd/core/data` | 0 | 1 | 283 | 205 | 73 |
| `idstd/core/fmt` | 0 | 0 | 528 | 399 | 238 |
| `idstd/core/learn` | 0 | 0 | 1 | 8 | 18 |
| `idstd/core/math` | 0 | 0 | 33 | 20 | 8 |
| `idstd/core/text` | 0 | 0 | 132 | 55 | 92 |
| `idstd/host/dev` | 0 | 0 | 242 | 35 | 3 |
| `idstd/host/io` | 0 | 0 | 380 | 190 | 72 |
| `idstd/host/num` | 0 | 0 | 2 | 5 | 17 |
| `idstd/host/os` | 0 | 0 | 109 | 58 | 8 |
| `idstd/kit/app` | 0 | 0 | 22 | 5 | 2 |
| `idstd/kit/media` | 0 | 2 | 983 | 372 | 131 |
| `idstd/kit/ui` | 0 | 0 | 517 | 278 | 128 |
| **all** | 503 | 12 | 17641 | 7595 | 2135 |
| of which idstd | 0 | 3 | 3232 | 1630 | 790 |

A distribution, not a mean: a mean of two is met by one function with many cases beside others with none.

## Shape

| tree | filler dirs | max depth | median depth | silent | echo | bare | count | constant |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| `bench` | 0 | 5 | 3 | 4 | 15 | 0 | 0 | 0 |
| `blocks` | 0 | 2 | 1 | 0 | 6 | 0 | 0 | 0 |
| `c2id` | 15 | 11 | 5 | 3250 | 2020 | 6 | 982 | 0 |
| `callgraph` | 0 | 1 | 1 | 0 | 0 | 0 | 0 | 0 |
| `daw` | 0 | 3 | 2 | 67 | 132 | 4 | 120 | 0 |
| `demos` | 2 | 9 | 4 | 43 | 29 | 44 | 34 | 0 |
| `editor` | 5 | 8 | 5 | 2 | 14 | 2 | 41 | 0 |
| `gym` | 0 | 2 | 1 | 0 | 44 | 0 | 0 | 0 |
| `iconcheck` | 0 | 1 | 1 | 0 | 0 | 0 | 0 | 0 |
| `idem` | 23 | 15 | 7 | 9 | 70 | 25 | 1024 | 0 |
| `idmcp` | 0 | 2 | 1 | 2 | 15 | 0 | 0 | 0 |
| `idtheme` | 0 | 4 | 2 | 0 | 1 | 0 | 0 | 0 |
| `interview` | 0 | 2 | 1 | 0 | 19 | 0 | 0 | 0 |
| `kernel` | 5 | 8 | 5 | 17 | 3 | 2 | 29 | 0 |
| `launcher` | 0 | 1 | 1 | 0 | 39 | 0 | 0 | 0 |
| `quill` | 16 | 11 | 6 | 1 | 76 | 0 | 3 | 0 |
| `quillcheck` | 4 | 9 | 5 | 1 | 27 | 0 | 0 | 0 |
| `themecheck` | 1 | 4 | 3 | 0 | 6 | 0 | 2 | 0 |
| `trials` | 3 | 8 | 5 | 3 | 91 | 0 | 3 | 0 |
| `uicheck` | 0 | 2 | 1 | 3 | 1 | 0 | 0 | 0 |
| `videos` | 0 | 2 | 1 | 0 | 75 | 0 | 0 | 0 |
| `idc/compiler` | 67 | 14 | 8 | 187 | 155 | 10 | 724 | 725 |
| `idc/driver` | 1 | 2 | 1 | 11 | 0 | 0 | 0 | 0 |
| `idc/runtime` | 5 | 5 | 3 | 7 | 18 | 1 | 0 | 0 |
| `idc/tools` | 22 | 7 | 3 | 25 | 190 | 3 | 16 | 0 |
| `idstd/core/data` | 0 | 2 | 2 | 0 | 52 | 0 | 0 | 0 |
| `idstd/core/fmt` | 0 | 3 | 1 | 1 | 48 | 22 | 6 | 0 |
| `idstd/core/learn` | 0 | 0 | 0 | 0 | 1 | 0 | 0 | 0 |
| `idstd/core/math` | 0 | 1 | 1 | 0 | 3 | 0 | 0 | 0 |
| `idstd/core/text` | 0 | 2 | 1 | 0 | 15 | 0 | 3 | 0 |
| `idstd/host/dev` | 0 | 3 | 2 | 0 | 4 | 0 | 0 | 0 |
| `idstd/host/io` | 0 | 4 | 2 | 0 | 14 | 2 | 4 | 0 |
| `idstd/host/num` | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| `idstd/host/os` | 0 | 2 | 1 | 0 | 0 | 0 | 0 | 0 |
| `idstd/kit/app` | 0 | 2 | 2 | 0 | 0 | 0 | 0 | 0 |
| `idstd/kit/media` | 0 | 3 | 2 | 0 | 38 | 0 | 94 | 0 |
| `idstd/kit/ui` | 0 | 3 | 2 | 0 | 3 | 0 | 22 | 0 |
| **all** | 169 | 15 | 3 | 3633 | 3224 | 121 | 3107 | 725 |
| of which idstd | 0 | 4 | 2 | 1 | 178 | 24 | 129 | 0 |

*filler dirs* are directories named more, rest, tail, cont or partN. *depth* is the number of directories between a tree's root and a source file; *median* is the lower median. *silent*, *echo*, *bare*, *count* (a case whose only assertions are call counts) and *constant* (a case whose only assertions call a function that returns a literal) are the cases `mutscore lint` finds that prove nothing (docs/TESTS.md, "Mutation score").

## Test sections

`idc/tests/run.sh --list` shows the sections and their indices: `core`, `core_parse`, `core_guard`, `core_self`, `core_fix`, `core_rest`, `invalid_1of4`, `invalid_2of4`, `invalid_3of4`, `invalid_4of4`, `diagnostics`, `diagnostics_docs` (3 parts), `runtime_invalid`, `self_host_build_demos`, `self_host_build_link`, `self_host_build_project` (3 parts), `self_host_build_stage0`, `self_host_build_boot_cold`, `self_host_build_expr`, `backends_fs`, `backends_fs_list`, `backends_ipc`, `backends_link`, `backends_link_lib`, `backends_link_att`, `backends_link_pkg`, `backends_link_gfx`, `backends_demos`, `backends_display`, `backends_galaxy`, `backends_galaxy_run`, `stdlib_import`, `stdlib_dce`, `stdlib_precheck`, `wasm`, `wasm_js`, `wasm_js_std`, `lib`, `lib_csv`, `opt`, `conform_bytes`, `conform_chan`, `conform_eprint`, `conform_float`, `conform_flow`, `conform_fn`, `conform_free_1of4`, `conform_free_2of4`, `conform_free_3of4`, `conform_free_4of4`, `conform_int`, `conform_list_1of2`, `conform_list_2of2`, `conform_order`, `conform_store`, `conform_str`, `conform_struct`, `conform_trap`, `conform_closure`, `conform_const`, `conform_leak`, `conform_cabi`, `tests_feature` (5 parts), `fix`, `idstd_real` (3 parts), `kernel_build`, `kernel_boot`, `kernel_kfree`, `editor`, `mutscore`, `statusgen`, `gui_1of4`, `gui_2of4`, `gui_3of4`, `gui_4of4`, `tmpguard` (22 parts)

## Benchmarks

### Wall time, ratio to gcc-O2 (lower is faster)
| bench | gcc-O2 | gcc-O3n | clang-O2 | rust-O3 | rust-O3n | id-c | id-llvm |
|---|---|---|---|---|---|---|---|
| nbody | 1.00 | 0.95 | 0.95 | 0.68 | 0.60 | 1.89 | 1.51 |
| spectral | 1.00 | 1.09 | 1.47 | 1.55 | 1.52 | 1.09 | 1.50 |
| fannkuch | 1.00 | 1.10 | 1.05 | 0.83 | 0.81 | 1.15 | 1.13 |
| mandel | 1.00 | 1.03 | 0.96 | 0.97 | 1.03 | 1.00 | 0.99 |
| btrees | 1.00 | 1.00 | 1.13 | 0.75 | 0.75 | 1.50 | 1.75 |
| fasta | 1.00 | 1.00 | 0.86 | 0.90 | 0.78 | 1.02 | 1.08 |
| knuc | 1.00 | 1.01 | 1.03 | 1.29 | 1.27 | 2.27 | 2.56 |
| sortb | 1.00 | 1.00 | 0.79 | 1.02 | 1.02 | 1.32 | 1.40 |
| strbuild | 1.00 | 1.00 | 1.00 | 0.75 | 0.77 | 2.05 | 2.27 |
| expr | 1.00 | 0.82 | 0.82 | 0.82 | 0.82 | 2.32 | 1.00 |
| csv | 1.00 | 1.00 | 1.14 | 1.90 | 1.86 | 3.57 | 3.67 |
| json | 1.00 | 0.96 | 0.96 | 0.82 | 0.82 | 0.93 | 0.82 |

From `bench/results/results.md`, which the benchmark program `bench/run` writes (docs/PERFORMANCE.md).

## Mutation score

No mutscore results. Run `mutscore run ROOT --out bench/results/mutscore` until it says `0 left`; `mutscore report bench/results/mutscore --tsv` then prints the score this page reads (docs/TESTS.md, "Mutation score").

## Untested functions

`statusgen --untested [TREE]` prints each function with fewer than two cases as `PATH:LINE NAME (N cases)`; the list is not copied here because it changes with every function written.

## Workplan

From `.claude/plan.json`: the id, title and status of each item and step, nested by phase, item and step. Notes are left out, so the page moves only when a status or the shape of the plan does.

- `A` Iteration speed: every shell command finishes in 15 s and no finished work is lost (active)
  - `P1` Resumable driver: a build stops cleanly at its budget and the same command continues it (active)
    - `P1.1` IDC_BUDGET: no new phase starts after the budget; exit 75 names what is done and what is next (done)
    - `P1.2` Front end survives the budget: keyed single-flight job, a rerun attaches instead of restarting (done)
    - `P1.3` Stage-0 cc, unit cc and links survive the budget the same way (done)
    - `P1.4` Case waves sized to the budget; finished cases recorded before the pause (done)
    - `P1.5` Rule in docs and hooks: 15 s is the target for the edit loop, not a cap on every command (done)
    - `P1.6` Land the 11-12 budget work: gates run against it, then committed in idc and the umbrella (done)
    - `P1.7` The full gate is green at HEAD, so a red section means the change under test broke it (active)
      - `P1.7.1` Production key-repeat code is fragile at the ticks() wrap (done)
      - `P1.7.7` host/os/proc/poll.id and capture_run.id compared raw ticks() values and broke across the wrap (done)
      - `P1.7.8` docs/SPEC.md:1464 calls ticks() monotonic milliseconds from an unspecified origin without the signed 32-bit wrap (done)
      - `P1.7.9` A red case can hide behind the library build's time cap (todo)
      - `P1.7.10` tests/cache.sh and tests/cache_files.sh: fixtures repaired, one check each still red on gmktec (done)
        - `P1.7.11` tests/cache.sh 'a build creates one front-end cache entry' (had 0, now 4) on gmktec (done)
        - `P1.7.12` tests/cache_files.sh 'a cold build runs every case' reads the first idc: cases line, which is a stage rebuild's, not the fixture's (done)
      - `P1.7.2` trials/kv memory_block_byte_at and idstd_jpeg_fixture_pixel_byte differ only in the imported value they read (E0405; not a compiler defect) (done)
        - `P1.7.2.1` D-byte-reader waiting: trials/kv red on word vs int address; lane diff unlanded (scratch g146/w/e0405.diff) (done)
      - `P1.7.3` trials/csvq defines its own csv_parse and csv_write_row, colliding with the library's names (lib_csv, tmpguard_14 red) (active)
        - `P1.7.3.1` trials/csvlib exports csv_rows and csv_cell, colliding with the library's names (decision D-csvlib-names) (todo)
      - `P1.7.4` quill layout_page_test_paginate wrapper (tmpguard_10), the last E0408 left in the quill build (active)
        - `P1.7.4.1` quill case app_page_scroll at ui/app/core/run/loop/event/page/move.id:44 fails on gmktec (selection 16:0-16:0, expected 18:0-18:0); 55 more cases not run behind it (todo)
      - `P1.7.5` E0408 trivial wrappers still stop the gym, blocks and trials/jsontool builds (active)
        - `P1.7.5.3` trials/jsontool wrappers fixture_temporary_remove and fixture_first_buffer (done)
        - `P1.7.5.4` gym/TRIAL.md lines 486 and 488 still name the removed gym_live_begin (done)
        - `P1.7.5.5` jsontool fixture_temporary_file still calls fs_drop_exit, which docs/TESTS.md lines 104-118 say a case must not use (done)
        - `P1.7.5.1` gym font-metric cases depend on the system font (probe_font.id:7,8 and paint/text.id:53,54; decision D-font-cases) (todo)
        - `P1.7.5.2` blocks/model/readback.id is an empty file awaiting deletion approval (todo)
      - `P1.7.6` kernel_build: --calls lists asm functions; statusgen reports 10 kernel functions short of cases (todo)
      - `P1.7.13` run.sh names exits 1: NAMES.md does not match the library (done)
      - `P1.7.14` One changed case expectation re-ran all ~16,000 library cases, and the case cache differs by how the directory is spelled (done)
      - `P1.7.15` case_backend_key: no case where a non-.id file under a backend dir changes only the cases that read it, and a missing backend dir is silently skipped (todo)
      - `P1.7.16` Library lanes land code without running ./run.sh names, and no gate runs it (done)
      - `P1.7.17` backends_ipc, backends_link, backends_link_lib, backends_link_gfx fail: no such function float_parse [E0304] at idstd core/fmt/json/tree/numbers.id:26 (todo)
      - `P1.7.18` wasm_js_std: idstd_gcm_halve is ct but the build targets wasm [E0827] (todo)
      - `P1.7.19` cache_std.sh: a program that reaches two of the library three functions loads those two fails (done)
      - `P1.7.20` backends_display gl_read_pixels returns 0 0, and lib_csv fails to build trials/csvlib (todo)
      - `P1.7.21` cache_std.sh fixture ct_twice (s + s) is a one-operation function that E0408 rejects; no check reaches it today (done)
      - `P1.7.22` docs/STATUS.md was stale in the statusgen gate section (it was not what statusgen prints) (done)
      - `P1.7.23` docs/STATUS.md goes stale with every plan.json edit, so the statusgen gate section is red after any plan commit not followed by statusgen --write (done)
      - `P1.7.24` E0408-shaped fixtures masked by an earlier error turn red the day the earlier error stops firing (open)
      - `P1.7.25` Stage-0 bootstrap C is stale: STALE bootstrap/idparse.c is not what compiler/parse emits (done)
      - `P1.7.26` idlayout aborts with 'str span out of bounds' when -o points inside the project directory of a one-file program (todo)
      - `P1.7.27` The landing checklist does not run tools/mapgen.sh --check, so compiler/parse/MAP.md drifts (todo)
      - `P1.7.28` tests/cache.sh has a wall-clock upper bound that fails under load (done)
      - `P1.7.29` tests/cache_reach.sh takes over 60 s and cannot run in part (done)
      - `P1.7.31` sg_check in tools/statusgen/cli/emit.id has no case (todo)
      - `P1.7.32` A section that is red masks regressions behind it (todo)
      - `P1.7.30` bootstrap/idparse.c is stale again after the 2026-11-15 compiler fixes (done)
      - `P1.7.31` Other caches may record a failure caused by a memory limit: library precheck bad/ markers (bin/idc about 1888-1919), the case cache, unit objects (done)
      - `P1.7.32` tests/cache.sh fails `a build creates one front-end cache entry (had 0, now 2)` after edit builds leave stale helper binaries in the shared cache; one plain build clears it (done)
      - `P1.7.33` layout checker aborts on any file name shorter than 3 characters (`str span out of bounds: i=0 n=-1`) (done)
    - `P1.8` A budget below the front end's run time converges instead of restarting the front end every run (active)
      - `P1.8.1` A build killed mid-run keeps no passed cases for quill (3,981 cases) on gmktec (done)
      - `P1.8.2` Inside a build the 16 case shards take over 48 s where a manual 16-way replay of the same cases took 11.7 s (active)
      - `P1.8.3` A killed case run leaves idcase_* fixture directories behind in TMPDIR (done)
      - `P1.8.4` case_flush takes 3 to 6 s after the kill on quill (case_record over the whole pass list), so a hard limit close to the kill can still lose it (todo)
      - `P1.8.5` The flush is untested for INT, the IDC_DEADLINE/CASE_JOB path, and the llvm and wasm targets; the cache and budget test sections cannot run on gmktec (todo)
      - `P1.8.6` About 61 s of summed system time is left after the busy-wait fix; about 5,400 mmap/munmap pairs were seen in one slow case (active)
        - `P1.8.6.1` conform_free_2of4 red: free/94 and free/98 fail on mv: cannot stat cabi_inc.PID.c in cabi_include (bin/idc near line 4952); predates be40d519; undiagnosed (done)
        - `P1.8.6.2` Measure sys time and memory after the free-guard landing (todo)
      - `P1.8.8` The first whole-library run after a stage rebuild reports 13935 cases to run instead of 16033 (todo)
      - `P1.8.7` Unix-socket paths over 107 bytes fail with a bare ENAMETOOLONG (todo)
  - `P2` Front end on the compiler's own source in 5 s or less (active)
    - `P2.1` Indexed name lookup instead of linear string scans (language or runtime level, decision D-index) (todo)
    - `P2.2` Type-check key cache used by stage builds, so an edit rechecks only the functions it touches (todo)
    - `P2.3` Emission cost: profile the 40 MB harness output path (todo)
    - `P2.4` esc_xcimported scanned the whole node table once per export (about 1,017,248 nodes x 3,725 exports) (done)
    - `P2.5` check_dup_cases is quadratic over 29,968 cases (about 1.6 s of the front end) (done)
    - `P2.6` find_dup compared each function fingerprint with every earlier one (10,731 fingerprints on the compiler's own source) (done)
    - `P2.7` find_str linear scans: 29% of the 11.9 s front end (done)
    - `P2.8` Pairwise scans of the same quadratic shape: ul_find/ul_probe over cfpl and imd_probe over 10,731 entries (done)
    - `P2.9` Stage rebuild runs the front end with the stage-0 tool (todo)
    - `P2.10` Duplicate-name check: first_fn scans one name bucket (done)
    - `P2.11` check_rest: 8% of samples, 26 of 27 inside strcmp, inlined callee not identified (done)
    - `P2.12` emit_test_body: 6% of front-end samples in its own loop (done)
    - `P2.13` Naming question: the compiler makes hash buckets by calling idstd_ttf_outline_fill, a font-outline function (todo)
    - `P2.14` The stage tool's link takes 4.7 s of link-time optimisation for 0.2 s of front-end speed (done)
    - `P2.15` The memory-cap wrapper (ccrun) adds about 1 ms per 4096-byte input chunk: 7.7 s of the 12.0 s front-end phase on this machine (done)
    - `P2.16` No test covers a lexer or parser dying against the memory ceiling inside ccrun (done)
      - `P2.16.1` Does the front-end cache replay a memory-ceiling failure after the cap is raised? (done)
      - `P2.16.2` A front end killed under an inherited ulimit -v is cached without the limit in its key (done)
    - `P2.17` After a compiler edit the next build rebuilds the standard-library index: 4.6 s, of which about 3 s is 38,000 small shell steps (todo)
    - `P2.18` After a compiler edit the next build waits 5.3 s for a library precheck keyed on the lexer and parser binaries (todo)
    - `P2.19` After a one-function compiler edit the nested build still makes whole-harness passes: about 3 s for 89 cases out of 13,994 (todo)
    - `P2.20` The library index is refused in every tree: five empty files share a hash, so every build parses the whole library (active)
      - `P2.20.1` Decision D-empty-files: delete the five empty files, make the driver tolerate zero-byte files, or both (done)
      - `P2.20.6` Delete the five empty host/io/fs/stat field_*.id files (D-empty-files option e) (done)
      - `P2.20.7` Driver prints a notice when a build falls back to the whole library (follow-up of the five-file deletion) (done)
      - `P2.20.8` The library's prefix check is red: 966 names lack the idstd_ prefix since the kit rename (done)
      - `P2.20.2` What the reached-only path does not check that the whole-library path does (prechecks 5.4 s -> 0.37 s unexplained) (done)
      - `P2.20.3` Library fixtures' calls clauses on unreached functions change a program's emitted code (whole-library builds do not free fs_mktemp results) (todo)
      - `P2.20.4` A leaf function's node range counts unreached neighbours, so `flatten` depends on unrelated loaded code (done)
      - `P2.20.5` Leaf size counts test-case nodes, so a loop is versioned or not depending on how many cases a callee's neighbour has (done)
      - `P2.20.10` Delete nine blank .id files in the compiler tree (decision D-empty-rules a) (done)
      - `P2.20.9` Blank-file, empty-directory and comment-only rules (E0708, E0709, E0710) landed in tools/idlayout (decision D-empty-files) (done)
      - `P2.20.11` Delete the ten comment-only .id files (decision D-comment-files b) (done)
      - `P2.20.12` Clean the other projects of blank files, empty directories and comment-only files (decision D-blank-others a) (done)
    - `P2.22` Three tools do not build: ct, qmon, wlgen (active)
      - `P2.22.1` Element move fires on a local alias of a global list and nulls the global's slot (miscompile; kills wlgen wg_t_load) (done)
      - `P2.22.2` Element move: a store into the list inside a nested block is not seen, and two other proofs use the same bare declaration test (done)
      - `P2.22.3` Refused take-over shapes leak instead of freeing (conflicts with the memory-must-be-freed decision) (todo)
      - `P2.22.4` qmon happy connect path against a real QEMU is not tested (todo)
      - `P2.22.5` Removing greet from setup stays green; it needs a live-peer case (todo)
      - `P2.22.6` Socket names stay /tmp/qmon.<ticks> because fs_mktemp paths can exceed the 107-byte socket limit (todo)
      - `P2.22.7` qmon has no usage message: a no-argument run crashes with index out of bounds at arg/init.id argv[1] (done)
      - `P2.22.8` About 430 stale /tmp/qmon.* files from earlier failed runs wait for the user's say to delete (todo)
      - `P2.22.9` A cold qmon build is about 50 s, of which the cases are 12 s (todo)
    - `P2.21` A partial library-index rebuild can miss a duplicate-function error (E0402) (active)
      - `P2.21.1` Land the driver fix and the front-end cache-key hunk for the partial index rebuild (done)
      - `P2.21.2` A regression check in tests/cache_std.sh: partial index rebuild equals a full one, and the E0402 reproduction (done)
      - `P2.21.3` Recover the incremental saving: classify a bare function name the same way without the whole library in the run (compiler-side, needs a stage rebuild) (todo)
    - `P2.23` A build where nothing changed spends its time in list handling and case planning in the driver (active)
      - `P2.23.1` The case-plan awk loads the pass list with a sub() per line (index/substr rewrite) (done)
      - `P2.23.2` The same process-substitution mapfile pattern remains elsewhere in the driver (todo)
      - `P2.23.3` The prechecks wait (0.31 s) in a build where nothing changed is untraced (done)
      - `P2.23.4` case_record costs 0.36 s per wave: 0.14 s re-reading the 41 MB test program, 0.20 s merging the 200,000-line pass list (done)
      - `P2.23.5` Reuse within one build: the backend directory list and the library file hashes are computed twice (done)
      - `P2.23.6` Front end after a one-function compiler edit: 4.1 s in one single-threaded run of the parse binary (active)
      - `P2.23.7` Per-pass timing of the parse binary (todo)
      - `P2.23.8` Linear name lookup find_str: 15 million lookups at 28.6 slots each (todo)
      - `P2.23.9` ty_row_kind, ty_num and ty_fits scan the type-name list linearly for every literal (done)
        - `P2.23.9.1` The width list is still a second literal (done)
        - `P2.23.9.2` regression: extern struct spelling emptied by the padded tyc column (done)
      - `P2.23.10` Does the type-check skip cache (tkskip) skip anything on an edit build? (done)
      - `P2.23.11` Skipping literal fitting and C emit for cases that will not re-run changes what is checked and emitted (done)
        - `P2.23.11.1` case-skip change proven in scratch (g144/w/caseskip.diff): signature, import, failing-case and freestanding proofs pass; waits for landing (done)
      - `P2.23.12` The claim-emitting step costs 145 ms and the cause is unidentified (done)
      - `P2.23.13` Setup rows cost 126 ms in the parse run: where-text 49 ms and call-text 51 ms (done)
      - `P2.23.14` The occasional 20 s first edit build is the harness phase unit compile (6.85 s against about 1.3-1.5 s) (done)
      - `P2.23.15` tests/cache_files.sh printed 13 passed, 1 failed in one lane's scratch copy; the failing check is unidentified (done)
      - `P2.23.16` Where the 234 ms in fit_then goes (done)
      - `P2.23.17` Untested and unmeasured after the case_record change (P2.23.4): CASE_TRACK=1, failing-build path, case_record_reads re-read, cache_prune per wave (done)
      - `P2.23.18` Fresh phase table of a one-line edit build of compiler/parse (done)
      - `P2.23.19` A case's cache key contains the case's own index, so adding or removing one case re-runs every case numbered after it (active)
        - `P2.23.19.9` core_self and core_fix red before the case-key change as well (done)
        - `P2.23.19.11` A case argument `true` where an int is required is accepted with no type error (todo)
        - `P2.23.19.10` diagnostics_docs_0 red on the E0842 Correct example (C error -Wdeclaration-missing-parameter-type in harness.c) (done)
        - `P2.23.19.1` bootstrap/*.c is stale against compiler/ (self_host_build.sh stage0 check red) (done)
        - `P2.23.19.2` Is the absolute-path file order (sort_by_abs_path) needed once the stage rebuild is lazy, and how many seconds does the fix save (todo)
      - `P2.23.20` Case planning reads 40 MB of generated test program; it needs only three line kinds (done)
      - `P2.23.21` unit_split tests a case-setup line without a regex that has .* in the middle (done)
      - `P2.23.22` collected and split_program phases profiled: nothing kept (done)
      - `P2.23.23` Reach tool's own build ran every case unkeyed and could not resume under a budget (active)
      - `P2.23.24` Stale key tool rebuilt by main build and pre-check into one temporary name (done)
      - `P2.23.26` Move the unit-key computation (unit_decls: 34 lines of shell around one awk program, plus about 6 lines in unit_build) from shell into an id tool (todo)
      - `P2.23.27` A kill -9 of the driver leaves orphaned compilers from the overlapped program link; llvm and wasm targets and programs with native backends are not overlapped (todo)
      - `P2.23.28` Test cases run in waves sized by time from the last full run's measured rate (done)
      - `P2.23.29` Rate file for case waves: concurrent writers not tested, and waves of 0.2 s halved the stored rate (todo)
      - `P2.23.25` Library pre-check once re-ran all 16,033 library cases after a compiler edit (open)
      - `P2.23.30` g755: DCE use counts built in one linear pass (done)
    - `P2.24` Case validity: the test recorder, the stated given value, weak cases and the per-case time limit (active)
      - `P2.24.1` Test recorder landing is held: identity or value matching (decision D-recorder-either) (done)
      - `P2.24.2` take_text and the stated given value (done)
      - `P2.24.3` cx_take is a fourth function of the same shape as take_text (done)
      - `P2.24.4` Weak cases: tools/mutscore lint and real cases for the functions that have only weak ones (decision D-case-weak open) (done)
      - `P2.24.5` Per-case time limit (decision D-case-time c) (done)
      - `P2.24.6` Pending after the blank-file clean-up (P2.20.12): docs/STATUS.md not regenerated, nine cleaned projects' test suites not run (todo)
      - `P2.24.7` Library forced rerun under the recorder, three cases corrected (done)
      - `P2.24.8` tools/qmon cases under the recorder (done)
      - `P2.24.9` LLVM and wasm test harness under the recorder (done)
      - `P2.24.10` Recorder row fields freed (unverified) and crashed cases leaking (done)
      - `P2.24.11` LLVM and wasm paths of the setup-value emitter untested (done)
      - `P2.24.12` Four fixture waits shortened to 20 ms (done)
      - `P2.24.13` One fixture still waits 300 ms for nothing (done)
      - `P2.24.14` P-256 signature checks use a verify-only joint multiply (done)
      - `P2.24.15` Tie the joint multiply to p256_multiply_base plus p256_multiply (todo)
      - `P2.24.16` The driver's background-job path (case_job) does not print the slow-case report or the half-limit warnings (done)
      - `P2.24.17` The 2-second limit is untested on the LLVM and wasm test paths (done)
      - `P2.24.18` Three TLS cases state timeout 6 (done)
      - `P2.24.19` Shorten flight_check.id:15 to fit the default limit (todo)
      - `P2.24.20` tk_fit_case and emit_then_reader: a two-case fixture (done)
      - `P2.24.21` Time the break-each-function check (tools/mutscore) and bring a gate proposal with numbers to the Decisions pane (done)
      - `P2.24.22` Build the mutation gate in the shape the owner picks in D-mutation-gate; before that, check how mutscore counts breaks whose generated C does not compile (counted invalid, not killed) and time the library (todo)
      - `P2.24.23` Shorten three qmon waits and close the harness gaps (todo)
      - `P2.24.24` Test the budget-pause path and a failing background job for the slow-case report (done)
      - `P2.24.25` Correct the then-calls cases in quill, editor, c2id and idem/engine for the copying recorder (18 known failing lines, more may sit behind the unrun cases) (done)
      - `P2.24.26` Strengthen the corrected then-calls clauses that now state an empty list at the call (todo)
      - `P2.24.27` Shorten eight idem/engine mesh-loader cases that took over half the 2-second limit (todo)
      - `P2.24.28` Test-build optimisation: measure a one-function edit loop with function units at -O1 and case tables at -O0, then land or drop per decision D-harness-opt (todo)
      - `P2.24.29` Harness parent leaks 20 bytes from idtc_plan (called by main) (done)
      - `P2.24.30` idreach quadratic case-name search (done)
      - `P2.24.31` Library edit loop after the idreach fix: measure a one-function edit and name the next largest phase (target 15 s) (done)
      - `P2.24.40` Wide library edit takes 22 s: two case waves of about 4.5 s each and a 3.9 s harness build (done)
      - `P2.24.42` One wave of 4,846 library cases takes 6.5 s because a few 1 to 2 s cases set each shard's time (done)
      - `P2.24.43` Harness build takes 3.1 to 4.4 s after any library edit, and the large case unit sometimes rebuilds for a two-case change (active)
      - `P2.24.44` Mixed case tables: link the full tables when already compiled, cut otherwise (decision D-harness-whole, option c) (done)
      - `P2.24.45` The test driver refuses a temporary directory too long for socket paths, with a message naming the fix (decision D-tmp-fallback, option c) (done)
      - `P2.24.46` Break-the-function check: one break per changed function at commit, plus a resumable full sweep in the background (decision D-mutation-gate, option e) (todo)
      - `P2.24.47` The five target numbers measured for the compiler's own source (active)
      - `P2.24.48` Wide edit: the case run does 1,440 cases a second against 3,170 in a cold build (active)
      - `P2.24.49` Cold whole-library build: half the time is the compiler rebuilding and re-testing itself in an empty cache (active)
      - `P2.24.41` Front end takes 3.5 s after a one-function library edit against 0.27 s unchanged (done)
      - `P2.24.32` File-scope initialiser temporaries recompiled every program unit on any edit (done)
      - `P2.24.33` Harness case tables recompile on every function edit (cut by the skip mask) (todo)
      - `P2.24.34` Compiler-project edit loop measured: stage rebuild and second pass are the fixed costs (todo)
      - `P2.24.35` Unit grouping depended on how the project path was spelled (done)
      - `P2.24.36` Test-build link re-ran link-time optimisation every time (done)
      - `P2.24.37` Front end scanned the struct-name list for untyped nodes (done)
      - `P2.24.38` Edit-loop baseline at idc 889bb62a: one library edit still over 15 s (todo)
      - `P2.24.39` Cold library build fails 20 socket cases when TMPDIR is a long path (todo)
      - `P2.24.50` Parser lookup indexes: parser 2.93 s down to 2.24 s (finished in scratch, waiting to land) (done)
      - `P2.24.51` First-byte string compare id_scmp in the parser: parser to 1.86 s (decision D-string-compare a, approved by the user; waiting to land) (done)
      - `P2.24.52` Derived harness pieces in the front-end cache plus three driver changes (decision D-derived-cache a approved by the user; D-driver-lines c taken by the root session; waiting to land) (done)
      - `P2.24.53` Cache entry shrink 93.1 to 47.8 MB (decision D-cache-shrink a taken by the root session; waiting to land) (done)
      - `P2.24.54` id tool replacing the harness-split awk: tools/idsplit (decision D-tool-cycle a taken by the root session; blocked on the self-build cycle) (done)
      - `P2.24.55` Compile error naming the fix when a negative literal is passed to udiv, umod, ult or ushr (decision D-unsigned-literal c taken by the root session) (active)
      - `P2.24.56` Third parser index round (const_root): tried, no gain (done)
      - `P2.24.57` Runtime optimisation attribute: tried, no gain (done)
    - `P2.26` ccrun argument fix (done)
    - `P2.27` cache.sh memory-ceiling tests seed idboot/idunits (done)
  - `P3` A compiler edit invalidates only what it changes (active)
    - `P3.1` Case cache keyed on the emitted code a case reaches, not on the compiler binary (was X.4k) (active)
      - `P3.1.1` cache_reach.sh: constant edits are keyed globally (3 checks red) (done)
      - `P3.1.3` idreach constants: string and float constants measured and pinned (done)
      - `P3.1.4` idreach constants: llvm and wasm targets and static const cabi lines untested (todo)
      - `P3.1.5` idreach constants: a case that never reads a constant no longer re-runs when that constant's initialiser would abort (todo)
      - `P3.1.6` tests/cache_reach.sh clock checks failed on gmktec (done)
      - `P3.1.2` 26 file-reading font cases under idstd/kit/media/font/find/ rerun every build (done)
      - `P3.1.7` A line shift in one compiler file reruns 1,519 of 13,936 cached compiler cases (done)
      - `P3.1.8` idreach counts identifiers inside string literals as edges, so idtc_setup is reached by about 1,519 compiler cases (done)
      - `P3.1.9` Function prototypes are in the reach tool's global hash, so adding, removing or re-signaturing any function reruns every case (done)
      - `P3.1.10` Suspected cache-soundness gap: idreach names attribute-prefixed definitions `__attribute__`, so callers have no edge to them (done)
      - `P3.1.11` idreach attribute fix: what the P3.1.10 demonstration left untested (todo)
      - `P3.1.12` A bytes constant in conf.id is refused, while docs/SPEC.md section 4.1 describes a byte literal (todo)
    - `P3.2` Unit object key stops hashing all of idc.h (was X.4j) (todo)
      - `P3.2.1` Per-unit reach for the header: a unit's key includes only the header declarations it uses (todo)
    - `P3.3` conform keeps emitted C and IR so an unchanged program skips its build (was X.4i) (todo)
  - `P4` Every gate is a queue of steps: one invocation runs steps until the budget and prints what remains (parked)
    - `P4.1` conform areas (todo)
    - `P4.2` tests/run.sh sections (core_self, tests_feature, diagnostics, invalid, kernel) (todo)
    - `P4.3` Stage-0 regeneration (tools/regen_bootstrap.sh emit is 17.8 s) (todo)
    - `P4.4` Whole-idstd build and its 14k cases (todo)
    - `P4.5` statusgen and mutscore (todo)
  - `P2.25` Findings of 2026-11-16 not yet owned (active)
    - `P2.25.1` Driver swallows its own message when the tool build fails inside a redirected stage (todo)
    - `P2.25.2` Cases after an assembly-bodied function are not parsed, so such functions cannot carry cases (todo)
    - `P2.25.3` tests/cache_files.sh: five tests create an empty directory and fail on the empty-directory rule E0709 (done)
    - `P2.25.4` Mutation tool cannot build the runtime tree (todo)
    - `P2.25.5` docs/RELIANCES.md is stale (todo)
    - `P2.25.6` Game engine submodule holds Python and two committed binaries, against the no-Python rule (todo)
    - `P2.25.7` Scratch seed cache lacks ccrun, which makes three cache.sh tests fail in scratch only; .handoff/CURRENT.md stale since 2026-11-14 (todo)
    - `P2.25.8` E0709 fires on an empty data directory a program created in its project (todo)
    - `P2.25.9` Regex negated class matched the end-of-string sentinel (done)
    - `P2.25.10` Unbounded recursion dies with signal 11 instead of an id trap (todo)
    - `P2.25.11` idstd .check/regex does not build (todo)
    - `P2.25.12` Driver reports 'no .id files in this project' when --std is given a symlink to the library without a trailing slash (todo)
    - `P2.25.13` idstd ./run.sh text golden line drifted (comparison prints true, golden said 1) (done)
  - `P5` Remove and replace non-id dependencies (active)
    - `P5.1` Land the id versions of the C library functions (done)
    - `P5.2` Generic system-call function per target (todo)
    - `P5.3` Port the driver awk passes to id (active)
      - `P5.3.1` One id pass for reach scan, split and declarations in a single read of the harness (todo)
      - `P5.3.2` Remaining awk passes to port as idunits subcommands (todo)
    - `P5.4` Replace library host C wrappers group by group (todo)
    - `P5.5` Replace libc calls in the generated-C prelude with id functions (active)
    - `P5.6` Put the non-id inventory into docs/ (done)
  - `P6` LLVM back end as the main back end (active)
    - `P6.1` Survey what the LLVM target passes against the C target (done)
    - `P6.2` Close the gaps the survey finds (active)
      - `P6.2.1` Runtime functions from the id runtime on hosted LLVM (experiment) (done)
      - `P6.2.2` Hosted LLVM links the id runtime (active)
      - `P6.2.3` float_of_bits, bits32_of_float, float_of_bits32 inline on LLVM (done)
      - `P6.2.4` Shifts and checked add/sub/mul inline on hosted LLVM (done)
      - `P6.2.5` C and LLVM disagree on a 32-bit int shift chain (done)
      - `P6.2.6` Inline or id-runtime versions of the remaining prelude calls on hosted LLVM (todo)
      - `P6.2.7` LLVM library builds link (done)
      - `P6.2.8` LLVM case harness isolates cases like the C harness (done)
      - `P6.2.9` Per-library const init symbol (idc_const_init is global in a unit-joined library) (todo)
    - `P6.3` Time the LLVM path against the C path on the six numbers (todo)
    - `P6.4` path-order fix (done)
    - `P6.5` const clash check in id (idboot clash), -3 bin/idc lines, -58 ms per pass (done)
    - `P6.6` fixapply.awk ported to id (idboot fixapply); awk file now unused, deletion left to the owner (done)
    - `P6.7` resolve_export_list ported to id (idboot exports), bin/idc -37 lines; --exports all now byte order (done)
    - `P6.8` --fix report/selection ported to id (idboot fixrest/fixsel/fixpick), bin/idc -10; diff -U0 remains (no idstd line diff) (done)
    - `P6.9` idstd line diff (core/text), then port fix_report_edits off diff -U0 (done)
    - `P6.10` LLVM unit split and object cache (D-llvm-units) (done)
      - `P6.10.1` LLVM per-function value numbering (done)
      - `P6.10.2` llunits cut plus unit markers (done)
      - `P6.10.3` bin/idc wiring (done)
      - `P6.10.4` per-function LLVM block labels (done)
      - `P6.10.5` measure LLVM compiler build and leaf edit with units (done)
      - `P6.10.6` gate one unit-mode LLVM build (done)
      - `P6.10.7` unit mode declare internal fix (done)
      - `P6.10.8` llcases harness cached by content (done)
      - `P6.10.9` re-measure a real one-function body edit in both modes; explain LTO vs unit binary difference at byte 25 (done)
      - `P6.10.10` llcases links lllink's cached unit objects (done)
      - `P6.10.11` LLVM optimized link: ThinLTO over unit bitcode (done)
      - `P6.10.12` LTO-mode llcases from cached -O1 unit objects (done)
      - `P6.10.13` LLVM library builds compile per unit (done)
      - `P6.10.14` LLVM case harness pass cache (done)
      - `P6.10.15` LLVM case harness skip mask and pass list (done)
      - `P6.10.16` llcases per-case plan and record into $CASE_FILE.llvm (D-ll-case-skip lane B) (done)
      - `P6.10.17` llcases skips the harness link when every case is masked (done)
      - `P6.10.18` lllink reads the object list llbuild wrote (done)
      - `P6.10.19` llcases keys the harness by the unit object list (done)
      - `P6.10.20` llcases links a cached runtime object (done)
      - `P6.10.21` llcases reads the harness key lines once (done)
  - `P7` interview: voice job-interview game in id (active)
    - `P7.1` Cases for the 15 interview functions that still have none, then drop --allow-untested (todo)
  - `P8` Bounded forall property cases (5 lanes) (active)
    - `P8.1` L1 parse and record a forall, run nothing (todo)
    - `P8.2` L2 static checks E0526-E0534 and invalid tests (todo)
    - `P8.3` L3 harness for int domains (todo)
    - `P8.4` L4 list and string domains (todo)
    - `P8.5` L5 mutscore, statusgen, casework, TESTS.md (todo)
  - `P9` Callee substitution `stub` in cases (5 lanes) (active)
    - `P9.1` L1 keyword, parse, checks E0535-E0540 (todo)
    - `P9.2` L2 id-function substitution and per-case window (todo)
    - `P9.3` L3 native and builtin wrappers (todo)
    - `P9.4` L4 stub-echo and stub-all lint, docs (todo)
    - `P9.5` L5 adoption: 30 cases in the interview app (todo)
  - `P10` Interview game graphical mode (`--gui`, kit/ui) (active)
    - `P10.1` A: shell plus title, posting and prep screens with transitions and music (done)
    - `P10.2` B: interview and grade screens (done)
    - `P10.3` C: join A+B into one `--gui`, then land it (done)
    - `P10.4` D: music module; chiptune engine with 8 cues built on gmktec, mutation check went red, two cases write WAVs into /tmp and need moving to a fixture directory (done)
    - `P10.5` E: TLS with several trust anchors, in scratch with about 30 cases never run (todo)
    - `P10.6` pixel restyle (640x400 x2, bitmap font), palette pending D-pixel-palette (done)
    - `P10.7` cases for the 114 untested GUI functions (todo)
    - `P10.8` GUI voice mode (done)
    - `P10.9` clickable Voice/Typed toggle (done)
    - `P10.10` GUI scales with window size (resize shear fix) (done)
    - `P10.11` music on/off toggle (done)
    - `P10.12` one-frame shear while resizing (done)
    - `P10.13` Ready button returns to title in plain `iv --gui` (done)
    - `P10.14` id-native audio player to replace the pw-play command (todo)
    - `P10.15` autoplay idles on result screen instead of exiting (RC 124 under timeout) (todo)
    - `P10.16` game writes wavs/transcripts into the cwd (todo)
    - `P10.17` sound effects: click + error (done)
    - `P10.18` Voice/Typed toggle hit-test uses raw pointer coords (gv_mode_take), wrong in a resized window (done)
    - `P10.19` OFFLINE PRACTICE badge overlaps theme and mute buttons on the interview screen (todo)
  - `P11` Adoption loop (2026-11-23 11:47–12:47): Fable reviewer judges 8 real tasks; lanes fix top blockers; re-review (active)
    - `P11.1` HTTPS in idstd http client (done)
    - `P11.2` streaming line reader + missing-file status (done)
    - `P11.3` heap module (idstd core/data/heap) (done)
    - `P11.4` docs: PROJECT.md file I/O claim (done)
    - `P11.5` D-loop-block-limit / D-var-type-scope (E0201/E0303 rule questions) (todo)
    - `P11.6` concurrent I/O model (threads pure-only) (todo)
    - `P11.7` E0402 diagnostic names an idstd_ internal instead of a public fn (todo)
    - `P11.8` line reader leaks the old buffer when a line outgrows the chunk (store has no free) — conflicts with the memory-must-be-freed rule (todo)
    - `P11.9` strings made per loop iteration leak: hash_map_bump(..., string_before(line, ",")) grows 41→84 MB at 25→50 MB of input (round-2 reviewer, verified); memory-must-be-freed rule (done)
    - `P11.10` hash_map values int-only; need word-valued variant (todo)
    - `P11.11` no JSON object/array writer (todo)
    - `P11.12` cyclic_redundancy_check_32 takes int[] not bytes, bit-at-a-time; u32 reader returns signed int (todo)
    - `P11.13` NAMES.md regex section stale (re_compile; regex_exec return value undocumented) (done)
    - `P11.14` runtime trap 'store address 0 out of range' doesn't name the file or fix when fs_next_line runs on a failed reader (todo)
    - `P11.15` id-worker.md: idstd names gate, NAMES.md by Edit, expect-fail for deliberate failures (done)
    - `P11.16` idstd discoverability: README task index, json README, regex docs fixed (round-2 reviewer missed json_write_*) (done)
    - `P11.17` other idstd functions that return a param/literal leak the same way (string_after likely) — scan lane (done)
    - `P11.18` P-384 lane: 9 verify cases take 1.0–1.3 s (2 s limit); faster fixed-limb Montgomery like P-256 (todo)
    - `P11.19` remaining non-fresh idstd returns: gui_raw_* accumulator, string_field_at, 17 struct constructors, json_quote_control, aes_unmiddle (todo)
    - `P11.20` idc has no way to print which functions return non-fresh values; the scan needed scratch awk tools; add a flag (todo)
    - `P11.21` stale idc slot-lock holders: cleanup watchers `while kill -0 $PPID` re-parented to systemd keep slot fds forever; watchers must not inherit the slot fd and must exit when the original parent dies (todo)
    - `P11.22` round 3 Fable eval: CSV yes, log analyzer yes, HTTPS maybe (sandbox blocked live call), concurrent fetcher no; checked parse + word map landed 0bb09fca; https docs ef43013b (done)
    - `P11.23` http_fetch_many: bounded concurrent fetch (done)
    - `P11.24` E0206 refuses `return -1;` (negative literal not a literal) - compiler, waits on idc dirty tree (todo)
    - `P11.25` long-running http server memory soak (README says server grows) (todo)
    - `P11.26` concurrent HTTPS: TLS handshake/record reads must be resumable on partial input so http_fetch_many can poll https connections (todo)
    - `P11.27` http_fetch_many: nonblocking connect and incremental body read so one slow peer cannot hold a slot (todo)
    - `P11.28` compiler: fresh string stored into a list element is not freed with the list; nested fresh temporary passed to a builtin (len(f(x))) is not freed (todo)
    - `P11.29` interview build broken since idstd 1c8f4b88 (HTTPS): E0402 duplicates ai_b64_word/ai_pem_body vs idstd_tls_b64_word/pem_body; interview must use the library's — fix lane running (done)
    - `P11.30` runtime: reading a string export before its declaring function ran segfaults (a list export traps cleanly) (todo)
    - `P11.31` fetch_many returns bodies (round 4 blocker 2) (done)
    - `P11.31a` streaming CSV reader (round 4 task 1) (done)
    - `P11.31b` docs drift checker (round 4 blocker 7) (done)
    - `P11.32` round 4: struct wrappers (Map/Permutation) so int[] role mix-ups fail to compile (design, needs user) (todo)
    - `P11.33` round 4: script profile, --allow-untested default for small programs (design, needs user) (todo)
    - `P11.34` round 4: bytes-returning file read and bytes CRC32 overload (done)
    - `P11.35` round 5: log analyzer leak + regex fast path (done)
    - `P11.36` regex_exec appends to a reused caps list (remaining 40 MB in logtop); clear or document (todo)
    - `P11.37` compiler: a call returning an alias of a list element blocks deep free of the list; minimise a repro (todo)
    - `P11.38` round 5: hash_map_remove (done)
    - `P11.39` compiler: storing into a string[] parameter element does not free the old string (hash_map_remove leaks removed keys; MEMORY.md 424-437) (todo)
    - `P11.40` https overlap in fetch_many (D-https-concurrent option C) (done)
    - `P11.41` D-https-concurrent option F: resumable TLS state machine so https fully interleaves with http and TCP connect is nonblocking (user chose CF 2026-11-23) (todo)
    - `P11.42` secure reply alloc(24) never freed (http_call_secure and many_secure) (todo)
    - `P11.43` idc: the full gate prints no case count, so a pass can't show cases ran; print N cases run (todo)
    - `P11.44` idstd ./run.sh: font, xml, zstd suites fail at compile on HEAD be11332d (fixture collides with core/fmt/tls/label_info.id; idstd_xml_reader_fixture_steps and idstd_zstd_fixture_table_roles missing) (done)
    - `P11.45` round 5: bytes without int[] detour; README name check (done)
    - `P11.46` docs checker: marker convention for hypothetical/historical names (snd_open, gfx_rect, gfx_open...) so they can be named in prose (todo)
    - `P11.47` round 5: json_quote leak (half of server per-request leak) (done)
    - `P11.48` round 5: http request-parse leaks (done)
    - `P11.49` remaining ~17 strings/request in soak server are compiler-side: a list passed through a function-value call (idstd_http_answer to the handler) never has its elements freed, 10 strings and 2 lists per request against 0 when called directly; about 5 more leak in idstd_http_conn_request, not yet located (todo)
    - `P11.50` round 6: named handle accessors (done)
    - `P11.51` rule bug: csv_row_ok/csv_at_end use < and >= instead of == to dodge the differ-only-in-literals rule next to ttf_ok; uniqueness rule forces contortion (todo)
    - `P11.52` round 6: user I/O test fixtures (done)
    - `P11.53` round 6: http_call_retry (done)
    - `P11.54` idstd listener fixture serves only one connection; multi-request server fixture needed for client cases (todo)
    - `P11.55` round 6: server leak 24 -> 17 (done)
    - `P11.56` compiler: free elements of lists passed through func-value calls (todo)
    - `P11.57` round 6: binary bodies to files (done)
    - `P11.58` round 6: CSV stray quote strict (done)
    - `P11.59` round 6: server error bodies follow Accept (done)
    - `P11.60` dirty-tree guard: SubagentStart/Stop snapshot + block (~/.claude/hooks/dirtyguard.sh); old count-only Stop hook removed (done)
    - `P11.61` compiler memory fix: len(f(x)) temps, fresh ==/!= operands, literal strings copied into string[] on store (not when moved into a struct), reassigned string params owned (done)
    - `P11.62` pre-existing tests/run.sh failures at idc 7ddbfa22: sections 3, 4, 5, 25, 26, 27, 30, 32, 33, 34, 36, 37, 42, 75, 80, 81, 92, 96 (todo)
    - `P11.63` literal-only duplicate idstd_http_error_type vs fix_md_why: shared idstd string_choose (done)
    - `P11.64` compiler: a function returning one of its string params leaks a fresh argument (1 per call); repro /tmp/sc_t/w9, also string_choose_if_equal /tmp/sc_t/ce: 50 calls alloc 202 / freed 102 (todo)
    - `P11.65` tests/run.sh sections 3/4 discard emit-sources stderr; E0407 made them fail with no message; print the first stderr line on failure; idstd names check should run the compiler emit-sources duplicate scan (todo)
    - `P11.66` round 7: CSV reader constant memory (done)
    - `P11.67` compiler: a local string pushed onto a list under an if, or used (e.g. string_find) before the push, is not freed when the list is dropped (1 per call); repros $SP/ws/csvmem/p16 (if-push), p18 (use-then-push); clean controls p9 p12 p20; worked around in idstd csv field.id (todo)
    - `P11.68` round 7: one error per malformed case clause (done)
  - `P12` Language decisions 2026-11-23 (active)
    - `P12.1` TLS: confirm which signature algorithms real chains use (active)
    - `P12.2` TLS: build RSA (and whatever confirm shows) signature verification so `https://` in `http_call_url` verifies real sites (done)
    - `P12.3` E0201 stays 3 for loops; NEW error: a while loop whose last statement is a counter step must be a `for` (todo)
    - `P12.4` E0303 cascade: message names the other declaration's file:line, suggests a rename, suppresses follow-on E0604 (active)
    - `P12.5` Interview: dark/light theme toggle (done)
    - `P12.6` NEW comment rule: only comment allowed is a function header of at most 3 width-limited `//` lines, a blank line above, one blank line before the function; anything else is an error (todo)
    - `P12.7` interview --gui-shot 5 aborts 'read of an uninitialised export' (pre-existing on HEAD) (todo)
    - `P12.8` mute icon click lost its cases when gv_mute_hit became gv_box_hit (theme box only tested) (todo)
    - `P12.9` test directives (// EXPECT:, // FLAGS: in idc/tests) — decision D-test-directives open (todo)
    - `P12.10` parked idea: file-level `rejects E0651 "msg"` syntax for compile-fail tests (memory parked-compile-fail-syntax.md) (todo)
    - `P12.11` sidecar migration: move `// EXPECT:` / `// FLAGS:` in idc/tests into name.expect files read by the 3 harnesses (todo)
    - `P12.12` E0651 limited exemption: no error when counter read after loop (user decision 2026-11-23); lane in scratch, lands with forfix after idc dirty tree is committed by its owner (done)
    - `P12.13` diagnostics: E0201 why lists counted statements (a for counts 2), E0304 suggests nearest names, E0205 numbers arguments from 1 (done)
    - `P12.14` round 7: strings pushed under if / after use are freed (done)
    - `P12.15` D-action-accounting: for = 1 action, loop-scoped counter (done)
    - `P12.16` --fix re-chaining under the for = 1 action rule (todo)
    - `P12.17` round 7: runtime traps name file:line (done)
    - `P12.18` tmpguard_11 red: E0402 duplicate quill_lane_first (quillcheck/run/word/diff/cmp.id:17) vs idstd idstd_string_lines_diff_head (core/text/str/diff.id:29) (done)
    - `P12.19` round 8: socket table grows; socket-pair and temp-dir fixtures public (done)
    - `P12.20` round 8: NAMES.md return-value meanings for 165 I/O functions (done)
    - `P12.21` round 8: list-literal argument leak fixed (done)
    - `P12.22` round 8: literal argument elements freed (done)
    - `P12.23` round 8: concurrent https in fetch_many (done)
    - `P12.24` round 9: small gaps stdio_read_line, string_parse_decimal, path_directory, fs_copy (done)
    - `P12.25` round 9: multi-client WebSocket server http_serve_ws_many and ws_broadcast (done)
    - `P12.26` round 9: streaming gzip (gz_decompress_bytes, gz_decompress_file), incremental sha256, inflate stops printing (done)
    - `P12.27` streaming gunzip ~1.09x the int[] path (0.48 vs 0.44 s on 30 MB); sha256 streaming is faster (0.27 vs 0.46 s) (todo)
    - `P12.28` round 9 doc drift: idstd README prefixes, SPEC §4 character_code_at sentence (done)
    - `P12.29` round 9 HTTPS: one deadline for the whole request; dribbling server times out at 1001 ms with status -7; TLS validation documented (done)
    - `P12.30` HTTPS bounds not yet enforced: DNS getaddrinfo unbounded (new C, D-nb-connect), connect per-address, sends fixed 30 s, HelloRetryRequest ~2x wait (todo)
    - `P12.31` date_parse_iso and date_parse_iso_milliseconds: ISO-8601 with Z/+-HH:MM offsets to Unix time (done)
    - `P12.32` TLS negative-certificate suite: wrong name, expired, not yet valid, self-signed, unknown CA, non-CA intermediate and tampered signature are all rejected; a valid chain gives 200 (done)
    - `P12.33` http_call_url folds every certificate refusal into -6; expose the TLS reason (expired vs wrong name) to callers (todo)
    - `P12.34` image_scale and image_fit (bilinear); png_decode inflates to bytes (done)
    - `P12.35` unused idstd_png_fixture_output (kit/media/image/png/fixture_scan.id) after the bytes path; no case pins inflate's CRC-off switch (todo)
    - `P12.36` idstd_http_many_fixture_hung_secure had 0 cases: a cold build failed E0501 (many_secure_fix.id:4), so gmktec could not run the suite (done)
    - `P12.37` p384_verify full verifies cost 0.7 s each and hit the 2 s case limit under load: 11 of 16 vectors move to .tests/p384, 5 stay as cases (done)
    - `P12.38` round 11 money ledger: string_parse_decimal_word (64-bit), string_strip_grouping, word_divide_half_even (done)
    - `P12.39` round 11 Unicode text: utf8_fold (simple) and utf8_fold_full, Unicode 17.0.0 table generated by .tests/tool/foldgen (done)
    - `P12.40` round 11 reverse proxy: http_call_bytes, http_request_bytes, http_respond_bytes carry NUL-safe bytes bodies (done)
    - `P12.41` docs: Rules you will hit first table in docs/README.md and README.md pointer (done)
    - `P12.42` p384: idstd_p384_probe full-verify vectors move to .tests/p384/probe.txt; a cheap 1-byte-key case replaces one in place (done)
    - `P12.43` Move the remaining slow p384 cases inline at about 0.7 s each under the case runner: chain_beyond.id cases 26 and 47, verify_top.id 2 full verifies. Probe helper cases only prove cheap inputs do not trap. (todo)
    - `P12.44` kv: kv_put and kv_compact fsync the file, then the directory after the rename (crash-safe KV) (done)
    - `P12.45` A new store file does not sync its directory; a store directly under / fails kv_compact (fs_directory_of returns empty) (todo)
    - `P12.46` kv_put_many / fast path, waiting on D-kv-sync-cost (todo)
    - `P12.47` string_lines_diff: Myers O(ND) replaces the LCS table (round 12 diff tool) (done)
    - `P12.48` linear-space Myers for string_lines_diff (the trace is O(D^2) memory) (todo)
    - `P12.49` git mv diff_table/diff_cell/diff_walk/diff_hunk/diff_move to names matching the Myers code (todo)
    - `P12.50` docs: names are program-wide and shared with idstd (round 13) (done)
    - `P12.51` docs: idstd task-index rows, csv_write_row CRLF, fs_size pointer, empty prefixes dropped, diff.id tie-break comment corrected (round 13) (done)
    - `P12.52` idstd: bigint_ public arbitrary-precision integers (round 13 big-number calculator) (done)
    - `P12.53` bigint: 8-bit limbs and bitwise divmod, so modpow is O(bits * limbs * product bits) (todo)
    - `P12.54` bigint_format(1000!) has no repo case (todo)
    - `P12.55` idstd: http_serve_ws_many tells the handler kind 0 on open and kind 8 on close (round 14 chat) (done)
    - `P12.56` ws many: no close event for connections open when the loop ends; blind relays of kind 0/8 send bogus frames (todo)
    - `P12.57` idstd: png_decode reads 16-bit gray/RGB/gray-alpha/RGBA, png_failure() reason codes (round 14 thumbnailer) (done)
    - `P12.58` idstd: base32_encode/decode, hmac_sha1, totp_code (round 14 TOTP) (done)
    - `P12.59` names docs check: a new prefix can make unrelated backticked prose (to_float under totp_) fail; abbreviation match is a letter subsequence (.tests/tool/names/src/docs/abbrev.id) (todo)
    - `P12.60` png: 16-bit palette and Adam7 interlace still refused (todo)
    - `P12.61` ws many: the shipped relay fixture (host/io/net/ws/many/relay.id) relays kinds 0/8 blindly, and the serve/loop/table cases never check what other clients heard (done)
    - `P12.62` bench: run builds again (fs_read_text, idstd fs_is_directory); results refreshed 2026-11-24 (done)
    - `P12.63` id-c perf regression since 2026-10-07: nbody 1.03→1.86x, expr 1.00→2.27x gcc. Generated C stores id_site/id_usite strings before every statement, boxes floats through id_list_get/set with null, bounds and mut checks, and re-evaluates id_list_len/id_idiv in loop conditions. Which cost dominates is being measured. (active)
    - `P12.64` fs_next_line_lossy: NUL bytes become ? and are counted in reader cell 6 instead of trapping (round 15 log analyzer) (done)
    - `P12.65` NUL trap text (compiler runtime, idc/runtime/mem/store/arena/nul.id) should name fs_next_line_lossy; the lossy count is read as r[6] because a one-line accessor is refused (todo)
    - `P12.66` idem scn_dirof local path_directory clashed with idstd function (E0308); renamed to scn_dirof_text (done)
    - `P12.68` core/ no longer calls host/: json_tree_float, gz_decompress_file, sha256_hash_file moved to host/; inflate sink takes a function value (done)
    - `P12.67` idc gate baseline 66775656: 43 FAILs. gui_3of4 fixed; lib_csv rename stashed (hang under investigation); kernel_boot silent; qmon timeouts; doc Status lines; statusgen; reserved-name drift; p35 fixture (todo)
    - `P12.69` float_fixed(x, places) and float_parse_checked(text, ok): fixed-decimal text and a parse that reports failure (round 16 REPL/CSV) (done)
    - `P12.70` path_entries, integer_text_radix, fs_open modes and fs_stat cells documented (round 16 tar/shell tasks) (done)
    - `P12.71` fs_open refuses "wb" (EINVAL) in C (host/io/fs/fs_posix.c:45 fs_mode_ok); accepting a trailing b needs the user's yes (C change) (todo)

## Known debt

The `debt` list of each item in `.claude/plan.json`.

None recorded.
