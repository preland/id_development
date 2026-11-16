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
| `blocks` | 269 | 616 | 1824 | 0 | 0 |
| `c2id` | 1106 | 2699 | 5712 | 297 | 0 |
| `callgraph` | 50 | 103 | 235 | 0 | 0 |
| `daw` | 1105 | 2655 | 7399 | 52 | 0 |
| `demos` | 329 | 699 | 1597 | 0 | 0 |
| `editor` | 152 | 379 | 863 | 0 | 0 |
| `gym` | 299 | 613 | 2380 | 0 | 0 |
| `iconcheck` | 5 | 10 | 25 | 0 | 0 |
| `idem` | 1101 | 2524 | 5314 | 0 | 0 |
| `idmcp` | 62 | 140 | 550 | 0 | 0 |
| `idtheme` | 17 | 43 | 105 | 0 | 0 |
| `kernel` | 107 | 233 | 495 | 10 | 0 |
| `launcher` | 83 | 185 | 622 | 0 | 0 |
| `quill` | 612 | 1437 | 3981 | 0 | 0 |
| `quillcheck` | 74 | 184 | 548 | 0 | 0 |
| `themecheck` | 22 | 57 | 145 | 0 | 0 |
| `trials` | 381 | 891 | 2728 | 0 | 0 |
| `uicheck` | 7 | 18 | 38 | 0 | 0 |
| `videos` | 272 | 571 | 1475 | 0 | 0 |
| `idc/compiler` | 1868 | 4730 | 12349 | 3 | 0 |
| `idc/driver` | 7 | 17 | 34 | 0 | 0 |
| `idc/runtime` | 83 | 173 | 376 | 0 | 0 |
| `idc/tools` | 705 | 1716 | 4717 | 0 | 0 |
| `idstd/core/data` | 193 | 480 | 1430 | 0 | 0 |
| `idstd/core/fmt` | 458 | 1099 | 3854 | 0 | 0 |
| `idstd/core/learn` | 12 | 27 | 175 | 0 | 0 |
| `idstd/core/math` | 24 | 58 | 166 | 0 | 0 |
| `idstd/core/text` | 94 | 226 | 807 | 0 | 0 |
| `idstd/host/dev` | 147 | 280 | 615 | 0 | 0 |
| `idstd/host/io` | 270 | 483 | 1468 | 0 | 0 |
| `idstd/host/num` | 20 | 16 | 91 | 0 | 0 |
| `idstd/host/os` | 123 | 174 | 451 | 0 | 0 |
| `idstd/kit/app` | 11 | 29 | 74 | 0 | 0 |
| `idstd/kit/media` | 567 | 1459 | 4004 | 2 | 0 |
| `idstd/kit/ui` | 382 | 923 | 2876 | 0 | 0 |
| **all** | 11114 | 26161 | 69967 | 364 | 0 |
| of which idstd | 2301 | 5254 | 16011 | 2 | 0 |

*short of two* counts the functions with fewer than two test cases that the compiler does not exempt: only a native, or in `idc/runtime` a function named after a runtime helper, is exempt (a freestanding function that reaches an `asm` body is short like any other until the asm function has a host overload), and `kernel` and `idc/runtime` are asked of the compiler with the flags `idc/tools/kbuild` builds them with. Functions are found by their headers (`idc/tools/lib/fnhead`) and their cases by `mutscore lint`, not by the compiler's own parse. `idc/tests` is not counted: it holds the inputs of the compiler's own tests, some of which break the rules on purpose. `statusgen --untested [TREE]` lists the functions that are short.

## Cases per function

| tree | 0 cases | 1 | 2 | 3-4 | 5+ |
|---|---:|---:|---:|---:|---:|
| `bench` | 0 | 0 | 201 | 13 | 0 |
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
| `kernel` | 10 | 0 | 193 | 25 | 5 |
| `launcher` | 0 | 0 | 83 | 62 | 40 |
| `quill` | 0 | 0 | 859 | 467 | 111 |
| `quillcheck` | 0 | 0 | 76 | 92 | 16 |
| `themecheck` | 0 | 0 | 41 | 12 | 4 |
| `trials` | 0 | 0 | 458 | 317 | 116 |
| `uicheck` | 0 | 0 | 16 | 2 | 0 |
| `videos` | 0 | 0 | 377 | 165 | 29 |
| `idc/compiler` | 0 | 3 | 2905 | 1611 | 211 |
| `idc/driver` | 0 | 0 | 17 | 0 | 0 |
| `idc/runtime` | 0 | 0 | 153 | 18 | 2 |
| `idc/tools` | 0 | 0 | 1056 | 530 | 130 |
| `idstd/core/data` | 0 | 0 | 268 | 154 | 58 |
| `idstd/core/fmt` | 0 | 0 | 515 | 368 | 216 |
| `idstd/core/learn` | 0 | 0 | 1 | 8 | 18 |
| `idstd/core/math` | 0 | 0 | 33 | 19 | 6 |
| `idstd/core/text` | 0 | 0 | 118 | 38 | 70 |
| `idstd/host/dev` | 0 | 0 | 244 | 33 | 3 |
| `idstd/host/io` | 0 | 0 | 268 | 148 | 67 |
| `idstd/host/num` | 0 | 0 | 1 | 4 | 11 |
| `idstd/host/os` | 0 | 0 | 108 | 58 | 8 |
| `idstd/kit/app` | 0 | 0 | 22 | 5 | 2 |
| `idstd/kit/media` | 0 | 2 | 979 | 351 | 127 |
| `idstd/kit/ui` | 0 | 0 | 517 | 278 | 128 |
| **all** | 359 | 5 | 16817 | 7014 | 1966 |
| of which idstd | 0 | 2 | 3074 | 1464 | 714 |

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
| `idem` | 23 | 15 | 6 | 9 | 70 | 25 | 1024 | 0 |
| `idmcp` | 0 | 2 | 1 | 2 | 15 | 0 | 0 | 0 |
| `idtheme` | 0 | 4 | 2 | 0 | 1 | 0 | 0 | 0 |
| `kernel` | 5 | 8 | 5 | 17 | 3 | 2 | 29 | 0 |
| `launcher` | 0 | 1 | 1 | 0 | 39 | 0 | 0 | 0 |
| `quill` | 16 | 11 | 6 | 1 | 76 | 0 | 3 | 0 |
| `quillcheck` | 4 | 9 | 5 | 1 | 27 | 0 | 0 | 0 |
| `themecheck` | 1 | 4 | 3 | 0 | 6 | 0 | 2 | 0 |
| `trials` | 3 | 8 | 5 | 3 | 91 | 0 | 3 | 0 |
| `uicheck` | 0 | 2 | 1 | 3 | 1 | 0 | 0 | 0 |
| `videos` | 0 | 2 | 1 | 0 | 75 | 0 | 0 | 0 |
| `idc/compiler` | 67 | 14 | 8 | 164 | 141 | 7 | 695 | 717 |
| `idc/driver` | 1 | 2 | 1 | 11 | 0 | 0 | 0 | 0 |
| `idc/runtime` | 5 | 5 | 3 | 3 | 4 | 1 | 0 | 0 |
| `idc/tools` | 22 | 7 | 4 | 24 | 160 | 3 | 16 | 0 |
| `idstd/core/data` | 0 | 2 | 2 | 0 | 42 | 0 | 0 | 0 |
| `idstd/core/fmt` | 0 | 3 | 1 | 0 | 48 | 20 | 6 | 0 |
| `idstd/core/learn` | 0 | 0 | 0 | 0 | 1 | 0 | 0 | 0 |
| `idstd/core/math` | 0 | 1 | 1 | 0 | 3 | 0 | 0 | 0 |
| `idstd/core/text` | 0 | 2 | 1 | 0 | 5 | 0 | 3 | 0 |
| `idstd/host/dev` | 0 | 3 | 2 | 0 | 4 | 0 | 0 | 0 |
| `idstd/host/io` | 0 | 4 | 2 | 0 | 4 | 0 | 4 | 0 |
| `idstd/host/num` | 0 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| `idstd/host/os` | 0 | 2 | 1 | 0 | 0 | 0 | 0 | 0 |
| `idstd/kit/app` | 0 | 2 | 2 | 0 | 0 | 0 | 0 | 0 |
| `idstd/kit/media` | 0 | 3 | 2 | 0 | 38 | 0 | 94 | 0 |
| `idstd/kit/ui` | 0 | 3 | 2 | 0 | 3 | 0 | 22 | 0 |
| **all** | 169 | 15 | 3 | 3604 | 3117 | 114 | 3078 | 717 |
| of which idstd | 0 | 4 | 2 | 0 | 148 | 20 | 129 | 0 |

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
      - `P1.7.13` run.sh names exits 1: NAMES.md does not match the library (todo)
      - `P1.7.14` One changed case expectation re-ran all ~16,000 library cases, and the case cache differs by how the directory is spelled (done)
      - `P1.7.15` case_backend_key: no case where a non-.id file under a backend dir changes only the cases that read it, and a missing backend dir is silently skipped (todo)
      - `P1.7.16` Library lanes land code without running ./run.sh names, and no gate runs it (todo)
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
      - `P1.7.33` layout checker aborts on any file name shorter than 3 characters (`str span out of bounds: i=0 n=-1`) (todo)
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
    - `P2.14` The stage tool's link takes 4.7 s of link-time optimisation for 0.2 s of front-end speed (todo)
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
      - `P2.20.8` The library's run.sh names section is red: variables colors_* and buffer_source_code are missing from NAMES.md section 2 (todo)
      - `P2.20.2` What the reached-only path does not check that the whole-library path does (prechecks 5.4 s -> 0.37 s unexplained) (done)
      - `P2.20.3` Library fixtures' calls clauses on unreached functions change a program's emitted code (whole-library builds do not free fs_mktemp results) (todo)
      - `P2.20.4` A leaf function's node range counts unreached neighbours, so `flatten` depends on unrelated loaded code (done)
      - `P2.20.5` Leaf size counts test-case nodes, so a loop is versioned or not depending on how many cases a callee's neighbour has (done)
      - `P2.20.10` Delete nine blank .id files in the compiler tree (decision D-empty-rules a) (done)
      - `P2.20.9` Blank-file, empty-directory and comment-only rules (E0708, E0709, E0710) written and proven in scratch; landing waits on D-comment-files (todo)
      - `P2.20.11` Delete the ten comment-only .id files (decision D-comment-files b) (done)
    - `P2.22` Three tools do not build: ct, qmon, wlgen (active)
      - `P2.22.1` Element move fires on a local alias of a global list and nulls the global's slot (miscompile; kills wlgen wg_t_load) (done)
      - `P2.22.2` Element move: a store into the list inside a nested block is not seen, and two other proofs use the same bare declaration test (done)
      - `P2.22.3` Refused take-over shapes leak instead of freeing (conflicts with the memory-must-be-freed decision) (todo)
      - `P2.22.4` qmon happy connect path against a real QEMU is not tested (todo)
      - `P2.22.5` Removing greet from setup stays green; it needs a live-peer case (todo)
      - `P2.22.6` Socket names stay /tmp/qmon.<ticks> because fs_mktemp paths can exceed the 107-byte socket limit (todo)
      - `P2.22.7` qmon has no usage message: a no-argument run crashes with index out of bounds at arg/init.id argv[1] (todo)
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
      - `P2.23.5` Reuse within one build: the backend directory list and the library file hashes are computed twice (todo)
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
      - `P2.23.17` Untested and unmeasured after the case_record change (P2.23.4): CASE_TRACK=1, failing-build path, case_record_reads re-read, cache_prune per wave (todo)
      - `P2.23.18` Fresh phase table of a one-line edit build of compiler/parse (done)
      - `P2.23.19` A case's cache key contains the case's own index, so adding or removing one case re-runs every case numbered after it (active)
        - `P2.23.19.9` core_self and core_fix red before the case-key change as well (done)
        - `P2.23.19.11` A case argument `true` where an int is required is accepted with no type error (todo)
        - `P2.23.19.10` diagnostics_docs_0 red on the E0842 Correct example (C error -Wdeclaration-missing-parameter-type in harness.c) (todo)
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

## Known debt

The `debt` list of each item in `.claude/plan.json`.

None recorded.
