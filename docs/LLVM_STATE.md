# LLVM back end vs C back end: state by measurement

> **Snapshot of 2026-11-16 at idc 33a51e9b or earlier; counts are not kept current: query the tree.**

Compiler copy: N=$S/g307/idc (S = the scratchpad). Library: $S/g245/idstd. Docs export: $S/g286/um/docs.
Machine load during measurements (uptime): 1.3 at start, 5-12 during the compiler builds (other agents running). All timings are single runs.

Tools on PATH (all LLVM/clang 21.1.8, from /nix/store): clang (clang-wrapper), llc, opt, lld, ld.lld, llvm-as. gcc 15.2.0 is also on PATH. Nothing missing.

## 1. How the driver selects and runs the LLVM target

Flags (bin/idc line 102, usage): `--target c|llvm|wasm`, `--freestanding`, `--runtime`, `--emit-llvm FILE`, `-O 0|1|2|3|s`.
- line 239-242: `--target` accepts c, llvm, wasm.
- line 247: `--freestanding` => `FREESTANDING=1; TARGET=llvm`. Line 249: `--runtime` => `RUNTIME=1; FREESTANDING=1; TARGET=llvm`. Line 255: `--emit-llvm` => `TARGET=llvm`.
- line 2301: `if [ "$TARGET" = llvm ]; then PARSE_ARGS+=(--target llvm --opt "$IR_OPT")` : idparse (self-hosted, id) lowers AST -> SSA IR -> LLVM IR text.
- line 5348-5353: `llvm-as "$LL_OUT" -o /dev/null` checks the IR (skipped if llvm-as absent).
- Which tool makes the object: **clang**, not llc. `LLVM_CC=clang` (line 5426; falls back to `$CC` if no clang). Hosted link, line 5438-5444:
  `cmd=("$LLVM_CC" "-O$CLEVEL" [-flto -Wl,-plugin-opt=-inline-threshold=400] -Wno-override-module)`, then `"$RT_IN" "$LL_OUT"` (or `-c "$LL_OUT"` with no main), `LINK_OBJS`, `-o OUT`, `LINK_FLAGS`. Freestanding (line 5393-5396): `clang -c -O$CLEVEL -ffreestanding -fno-builtin -mno-red-zone ... -target $TRIPLE out.ll`. llc and opt are never invoked by the driver (grep: no `llc`/`opt` call).

### C still on the LLVM path (every place)
1. **The C runtime prelude is compiled on every hosted LLVM build.** Quoted, lines 5420-5424:
   `capped "$IDLEX" < /dev/null > "$RT_LEX_OUT" && capped_from "$RT_LEX_OUT" "$IDPARSE" --target crt > "$RT_C"` then `$RT_C` (runtime.c) goes to clang as a second input (`"$RT_IN" "$LL_OUT"`); under -flto the runtime is compiled once to bitcode and cached (`rt-lto-...`, line 5436-5442). The code's own comment (line 5341): "This is the one place the LLVM target still touches C." docs/LLVM.md "Not done yet": "The runtime is still C."
2. **Native backends are C files compiled with clang.** `backends_for_program` (line ~5418) builds each reached backend's `c_*_sources` (line 3659: `bcc=clang; btag="|llvm"` when `BE_LLVM_LTO`). The backend.id `llvm_` keys docs/BACKENDS.md describes are not read: "The LLVM target is not served yet (it declares natives and links no backend)" in the doc; the driver reuses the `c_` keys.
3. **Inline test cases run through the C harness.** `HARNESS_C="$WORK/harness.c"` (line 2341); the case/harness machinery (units, `idtc` keys, `IDREACH`) does not branch on TARGET. Evidence: the LLVM std build printed `harness: 11.67s compiling units` style lines in the C run and the LLVM run reached the `cases` phase from the same cache. Cases are therefore proven against the C compile of the program, not the LLVM one.
4. **Prechecks of backends run the C target** whatever `--target` says (docs/BACKENDS.md line 391).
5. **extern struct layout checks (`cabi`)** compile a C file with `$CC -std=c11 -fsyntax-only` (line 5361-5376) against the backend's C header.
6. **Driver tools** (ccrun, idlayout, idreach, idlex, idparse) are themselves built by the C path (bootstrap C) ; the LLVM target does not rebuild them.
7. **`--lib`**: documented as C-only (line 5735: "--lib builds through the C target; drop --target"), but see probe 5: the guard is placed after the LLVM branch exits, so it is not reached.
8. The `--target wasm` path is "the C target's C recompiled for wasm32-wasi" (docs/BACKENDS.md line 19), so wasm cannot move off C by this work.
9. Fallback `-flto` retry and `$CC` fallback if clang is missing (line 5427).

## 2. Feature coverage

Suites that run the LLVM target (grep `llvm`): tests/conform.sh (14 hits; runs every case on c, llvm and, here, wasm: IDC_WASI_CLANG was set in the env), tests/run.sh (11; the "alt targets" section line 924-988 and an --emit-llvm line 729), tests/tests_feature.sh (11; `for tgt in c llvm` loops at lines 1592, 2192, 3542, `--freestanding --emit-llvm` line 2466), tests/self_host_build.sh (22), tests/opt.sh (8), tests/backends.sh (11), tests/kernel.sh (7).

Run (all with TMPDIR=/tmp IDC_MEM_LIMIT=0 IDC_CACHE_DIR=$W/c; shards cut at 60 s were rerun identically and resumed):
| command | cases | result (three targets c,llvm,wasm) |
| --- | --- | --- |
| conform.sh int float | 44 | 133 passed, 0 failed, 0 gaps |
| conform.sh bytes cabi chan | 29 | 74 passed, 0 failed, 17 gaps (the gap lines I read were `wasm chan/...` "channels are refused on wasm"; I did not print all 17) |
| conform.sh closure const ct eprint flow fn leak | 43 | 136 passed, 0 failed, 2 gaps |
| conform.sh list | 39 | 145 passed, 0 failed |
| conform.sh order store str | 55 | 172 passed, 0 failed |
| conform.sh struct trap freegap | 45 | 135 passed, **3 failed** |
| conform.sh free:1/6 | 33 | 106 passed, 0 failed (a 1/6 sample of free's 199 entries) |
| opt.sh | 14 | 14 passed, 0 failed ("--target llvm -O2 agrees with the C target: same output, same trap, same status") |

Failing: `struct/03-cases-and-exports` on **c, llvm and wasm alike**: `conform/struct/03-cases-and-exports/ops/b.id:6: test failed: twice(Point(5, 5)) calls bump(Point(5, 7)) did not match any of the 2 recorded call(s) to 'bump'`. It fails on C too, so it is not an LLVM gap (a case/recorder failure in this tree). No LLVM-only failure in any area run. `llvm` appears in no GAP line I read.

Not run: free shards 2-6 of 6 (166 cases), tests/run.sh sections, tests_feature.sh, self_host_build.sh, backends.sh, kernel.sh (each over or near the 60 s cap or not selected).

### docs/LLVM.md "Not done yet" list and probes (6 probes, under $W/p/)
Stated unsupported / not done: (a) performance behind C, (b) no constant folding, (c) `asm` not lowered, (d) runtime still C, (e) native backends C-target only, plus (f) freestanding: peek8s/16s/32s, peek*u, bits_of_float, float_of_bits... are hosted helpers that leave an undefined `id_...` symbol; (g) `--lib` is C only.
1. **asm (c)**: $W/p/asm, `asm "x86_64-unknown-linux-gnu" dbl(word a) {...}`, `idc --target llvm`. **Now works**: the binary prints `42`, same as C. The doc is stale on this point.
2. **freestanding hosted helper (f)**: $W/p/fs, `bits_of_float(x)`, `--freestanding`; `nm`: `                 U id_bits_of_float` and `0000000000000000 T id_f`. **Still fails** (undefined symbol at link, no compile-time diagnostic).
3. **--emit-c with LLVM**: `idc: --emit-c writes C, but this build targets LLVM (--target llvm, --emit-llvm or --freestanding); use --emit-llvm FILE`. Refused by design.
4. **hello with cases + closure-free program, --target llvm**: builds, prints `42`.
5. **--lib --target llvm** ($W/p/hello): no diagnostic, produced a 21 KB executable `lib.so`. The driver line 5735 says it should refuse; the LLVM branch (line 5344) exits before it. I did not check whether the file exports wrappers (judgement: it does not). **Silent wrong build**, a failure of the documented contract.
6. **cross triple**: `--target llvm --triple aarch64-unknown-linux-gnu` and the same on C both stop: `idc: this build has 4 test cases, which run on this machine ('x86_64-unknown-linux-gnu'), but it is for 'aarch64-unknown-linux-gnu'`. Same for both targets; I did not retry with cases removed, so LLVM cross codegen is untested.
(b) constant folding: not probed (an optimisation, not a rejection). (d)(e) covered in section 1. `-O2`: the IR of hello has 3 functions and 9 call tokens; docs say -O1 and -O2 are the same IR; no inliner in the IR pipeline (not re-measured).

## 3. Builds

Env: TMPDIR=/tmp IDC_MEM_LIMIT=0 IDSTD_HOME=$L IDC_TIMES=1, separate cache dirs.

(a) Standard library: `idc --std $L --allow-untested $L [--target llvm] -o x.o`.
- C, cold cache (first run, also built ccrun/idlayout): rc=0, **50.5 s** wall, 5m07 user. Load at start 1.65.
- LLVM, first run with the case cache already warm from the C run: rc=0, **10.4 s**; phases: frontend +2.8 s, prechecks +3.4 s, cases +3.85 s, the remaining ~6.5 s is the `clang -c` of the IR. Output x.o 3.1 MB (C: 7.6 MB, a different object kind). First error: none.
- C warm (everything cached): 1.2 s.
- LLVM with its own fresh cache: **cut at the 60 s limit** (EXIT=124), then resumed identically: 12.4 s. So a cold LLVM library build is >60 s plus 12 s, against 50 s cold for C; the two cold runs are not like for like (the C run also built the driver tools; the LLVM run had the cache dir fresh but tools built). Single runs, loads 4.7 to 11.

(b) The compiler itself: entry `idc/compiler/parse` (`bin/idc idc/compiler/parse --std $L --allow-untested [--target llvm]`; docs/HACKING.md line 7, 115). Fresh cache dir each.
- First attempt with `IDC_NO_STD=1`: fails, 997 errors of the form `.../back/drive/run/check/dce/export/live/fixture/setup.id:34: error: no such function 'string_join' [E0304]` (the compiler needs the library; this was my invocation error, not an LLVM fault; the C build would fail the same way).
- LLVM: rc=0, **51.0 s** wall (user 2m59, load 11.3 at start), output parse_ll 2.16 MB. Phase "cases" at +34.2 s; the last ~17 s is the clang link.
- C: rc=0, **34.9 s** wall (user 2m43, load 11.3 to 12.0). Phase "linked" at +34.9 s (C overlaps the link with the cases).
- Label: single runs on a loaded machine; the LLVM build is about 1.5x C on this one measurement. The LLVM-built compiler was not run (docs/LLVM.md claims a byte-identical fixpoint; I did not re-verify).

## 4. Ranked gaps (size is judgement)

1. **C runtime still compiled and linked on every LLVM build** (`--target crt` prelude via clang, driver line 5420-5444; docs "runtime is still C"). Blocks "remove C as an intermediate layer". Size: large (judgement): the runtime must be rewritten in id; freestanding runtime exists in idc/runtime/lang (not examined).
2. **Test cases and backend prechecks run on the C harness** (HARNESS_C, line 2341; BACKENDS.md 391). The LLVM code is never what the cases ran against. Size: large; a harness that links the LLVM object needs the runtime in id first.
3. **Native backends are C sources** compiled with clang; no `llvm_` backend.id keys (BACKENDS.md 241-245). The std library has many natives (fs, sock, gfx, wl, audio...). Size: very large, a per-backend rewrite or a sanctioned C-via-clang route.
4. **Hosted helpers undefined in freestanding LLVM** (probe 2: `U id_bits_of_float`), and `--lib --target llvm` silently builds something (probe 5). Size: medium / small.
5. **Speed and build time**: PERFORMANCE.md puts id-llvm behind id-c (column in bench/results, not opened); no inliner/GVN/licm in the IR pipeline; the compiler self-build is 1.5x C wall time in one run and a cold std build exceeds 60 s. Size: large for parity (judgement).
6. wasm target is the C path recompiled (not an LLVM wasm backend). Size: medium.
7. Doc drift: LLVM.md says `asm` is not lowered, probe 1 shows it works. Size: trivial; flagged.

## 5. Not checked
- 166 of the 199 `free/` conformance cases; tests/run.sh, tests_feature.sh, self_host_build.sh, backends.sh, kernel.sh, wasm.sh.
- Whether the LLVM-built compiler reproduces C-built output (fixpoint), or the list of the 17 gaps in full.
- The bench results (id-llvm vs id-c ratios), STATUS.md entries beyond grep (P1.8.5, P2.23.27, P3.1.4 mention llvm untested in flush, link overlap, idreach constants).
- Whether the `--lib --target llvm` output exports anything; LLVM cross-compile with no cases; the `--backend` path; threads under LLVM beyond conform chan.
- A true cold-vs-cold LLVM library time (cut at 60 s).
