# Non-id dependency inventory

> **Snapshot of 2026-11-16 at idc 33a51e9b or earlier; counts are not kept current: query the tree.**

Read-only survey, 2026-11-16, of clean exports of the committed trees. No source changed.

- U = umbrella export (`g286/um`), C = compiler (`g286/um/idc`), L = library (`g286/idstd`), W = `g286/w` (all scratch data and the awk scripts that produced these numbers are in W).
- The umbrella's `editor/`, `kernel/`, `vscode/`, `c2id/` and `idem/` exist in the export as EMPTY directories (they are submodules per `.gitmodules`). They are NOT covered. In particular `kernel/boot/*.S` (documented in `docs/RELIANCES.md` §6 as 234 lines of assembly), `vscode/extension.js` (259 lines) and `idem/tools/blend_mesh.py` are not counted here, and no Python file exists in any tree that was inspected (0 `.py`, 0 python shebangs).
- Counting rules: lines are `awk` record counts per file (`FNR` at EOF). "GENERATED" means the word "generated" appears in the first five lines of the file. That is a heuristic: it flags `bootstrap/*.c`, `interop/idl.c`, `tools/jsbind/shim.c`, `themeweb/dist/*`, and also a few files that merely mention the word (`idstd/host/io/fs/stdio_wasi.c`, `idstd/host/os/sig/be/sig.h`, `idstd/host/os/env/env.mjs`); the two lib C files are likely false positives. "other" in the tables is test fixtures and data (`.expected`, `.env`, `.exit`, `.stderr`, `.xml`, `.json`, `.tsv`, ...), not code.
- Drift note: `docs/RELIANCES.md` (264 lines) is an earlier survey of the same question. It states the C prelude is 433 lines and calls 13 libc functions; measured today the embedded C text is about 3,596 lines and mentions 65 distinct libc names (section 2 and 3). It also still refers to `idc/idc.py` and to `idc/tools/*.py`, which no longer exist. Treat its numbers as stale.

## 1. Files by language per tree

Cell format: files / lines. `docs` = `.md`/`.txt`, shown for completeness. Trees: `idc` = compiler (everything under `um/idc`), `lib` = idstd, `um:NAME` = one umbrella top-level entry.

Command: `find um idstd -type f -not -path '*/.git/*' -print0 | xargs -0 awk <per-file line count, "generated" in first 5 lines, first line>` into `w/files.tsv` (10,738 files), then `awk -f w/agg.awk` (extension, shebang of extensionless files) and `awk -f w/md1.awk`.

| tree | id hand files / lines | id GEN files / lines | C/h hand files / lines | C/h GEN files / lines | shell files / lines | awk files / lines | python files / lines | js/ts/css hand files / lines | js/ts/css GEN files / lines | nix files / lines | rust files / lines | data/fixtures files / lines | md/txt files / lines |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| idc | 4254 / 115308 | 19 / 652 | 82 / 831 | 5 / 54760 | 40 / 19692 | 4 / 537 | - | 4 / 1081 | - | - | - | 1011 / 6941 | 21 / 113721 |
| lib | 2579 / 82219 | 13 / 492 | 44 / 9283 | 2 / 155 | 1 / 492 | 1 / 136 | - | 5 / 970 | 1 / 53 | - | - | 47 / 1864 | 30 / 12391 |
| um:.claude | - | - | - | - | - | - | - | - | - | - | - | 2 / 1419 | 5 / 727 |
| um:.envrc | - | - | - | - | - | - | - | - | - | - | - | 1 / 5 | - |
| um:.gitignore | - | - | - | - | - | - | - | - | - | - | - | 1 / 44 | - |
| um:.gitmodules | - | - | - | - | - | - | - | - | - | - | - | 1 / 18 | - |
| um:README.md | - | - | - | - | - | - | - | - | - | - | - | - | 1 / 358 |
| um:bench | 105 / 2449 | - | 13 / 883 | - | - | - | - | - | - | - | 12 / 730 | 1 / 504 | 1 / 112 |
| um:blocks | 255 / 9523 | 12 / 433 | - | - | - | - | - | - | - | - | - | 54 / 774 | 6 / 472 |
| um:callgraph | 50 / 1281 | - | - | - | - | - | - | - | - | - | - | 10 / 112 | 11 / 87 |
| um:demos | 325 / 8174 | 2 / 56 | - | - | - | - | - | - | - | - | - | 2 / 1288 | 7 / 663 |
| um:docs | - | - | - | - | - | - | - | - | - | - | - | - | 25 / 19020 |
| um:flake.lock | - | - | - | - | - | - | - | - | - | 1 / 24 | - | - | - |
| um:flake.nix | - | - | - | - | - | - | - | - | - | 1 / 96 | - | - | - |
| um:gym | 299 / 10980 | - | - | - | - | - | - | - | - | - | - | 14 / 262 | 23 / 2724 |
| um:iconcheck | 5 / 135 | - | - | - | - | - | - | - | - | - | - | - | - |
| um:idmcp | 62 / 2336 | - | - | - | - | - | - | - | - | - | - | - | 1 / 143 |
| um:idtheme | 17 / 564 | - | - | - | - | - | - | - | - | - | - | - | - |
| um:launcher | 83 / 2985 | - | - | - | - | - | - | - | - | - | - | - | - |
| um:obsolete | - | - | - | - | - | - | - | - | - | - | - | - | 5 / 2801 |
| um:quill | 611 / 19249 | - | - | - | - | - | - | - | - | - | - | - | 1 / 231 |
| um:quillcheck | 74 / 2636 | - | - | - | - | - | - | - | - | - | - | - | - |
| um:quillcorpus | - | - | - | - | - | - | - | - | - | - | - | 26 / 1589 | 1 / 3 |
| um:themecheck | 21 / 762 | 1 / 47 | - | - | - | - | - | - | - | - | - | 12 / 233 | - |
| um:themeweb | - | - | - | - | - | - | - | 8 / 542 | 3 / 1020 | - | - | 3 / 573 | - |
| um:trials | 381 / 11004 | - | 4 / 367 | - | - | - | - | - | - | - | - | - | 1 / 30 |
| um:uicheck | 7 / 183 | - | - | - | - | - | - | - | - | - | - | 1 / 13 | - |
| **total** | **9128 / 269788** | **47 / 1680** | **143 / 11364** | **7 / 54915** | **41 / 20184** | **5 / 673** | **0 / 0** | **17 / 2593** | **4 / 1073** | **2 / 120** | **12 / 730** | **1186 / 15639** | **139 / 153483** |

### 1a. Totals across all trees (from `w/sum.tsv`)

| language | files | lines | note |
|---|---:|---:|---|
| id, hand-written | 9,128 | 269,788 | includes `.id` test and fixture programs |
| id, generated header | 47 | 1,680 | |
| **hand-written non-id, total** | **241** | **35,664** | 11.7 % of the id line count |
| C / headers, hand | 143 | 11,364 | idstd/host 44 files 9,283; idc tests 81 files 718; idc interop 1 file 113; bench/ref 13 files 883; trials 4 files 367 |
| shell (bash), hand | 41 | 20,184 | idc/tests 25 files 12,619; bin/idc 5,831 + bin/id 13; idc/tools 13 files 1,229; idstd/run.sh 492 |
| JavaScript / TypeScript / CSS, hand | 17 | 2,593 | `.mjs` glue: idstd 5 files 970, idc 4 files 1,081; themeweb 8 files 542 |
| awk, hand | 5 | 673 | idc/tools 4 files 537; idstd/.tests/prefix_check.awk 136 |
| Rust, hand | 12 | 730 | bench/ref/rust only |
| Nix, hand | 2 | 120 | flake.nix 96, flake.lock 24 |
| Python | 0 | 0 | none in any inspected tree |
| C, GENERATED | 7 | 54,915 | bootstrap/idlex.c 2,434 + bootstrap/idparse.c 51,888; interop/idl.c 336 + idl_pre.h 52; jsbind/shim.c 50; 2 small lib files 155 (heuristic, see top) |
| JS/TS/CSS, GENERATED | 4 | 1,073 | themeweb/dist, idstd 1 file |
| C text embedded inside id strings | (in id lines) | ~3,596 | section 2b: not a separate file, so also counted in the id row |

### 1b. Compiler (`um/idc`) by subdirectory (same commands, grouped by second path component)

| dir | id hand | id GEN | C/h hand | C/h GEN | bash | awk | .mjs |
|---|---:|---:|---:|---:|---:|---:|---:|
| bin | - | - | - | - | 2 files / 5,844 | - | - |
| bootstrap | - | - | - | 2 / 54,322 | - | - | - |
| compiler | 2,080 / 74,733 | 10 / 344 | - | - | - | - | - |
| driver | 7 / 196 | - | - | - | - | - | - |
| interop | - | - | 1 / 113 | 2 / 388 | - | - | - |
| runtime (freestanding id runtime) | 83 / 2,287 | - | - | - | - | - | - |
| tests | 1,377 / 13,369 | - | 81 / 718 | - | 25 / 12,619 | - | 3 / 340 |
| tools | 707 / 24,723 | 9 / 308 | - | 1 / 50 | 13 / 1,229 | 4 / 537 | 1 / 741 |

Command: `awk` over `w/files.tsv` grouping on the third path component (ad hoc, output read directly, not saved as a table).

## 2. Hand-written C: every place C text lives

### 2a. `.c` / `.h` files

Per-file lines come from `w/nonid.txt` (`find`-ed list with line counts). "Provides" for files I did not open is inferred from the file name and the functions it calls (section 3); those are marked (inferred). Necessity is a JUDGEMENT, not a measurement. Classes: **N** = needed until id can express it; **T** = could be id code today; **U** = unknown.

| path (under `idstd/host/` unless stated) | lines (.c + .h) | provides | judgement |
|---|---:|---|---|
| `io/fs/` (fs_posix.c 702, fs_fd.c 287, fs_tree.c 297, fs.h 324, fs_internal.h 38, stdio_wasi.c 66) | 1,714 | file I/O, directory listing/tree walk, stdio on WASI | N for the Linux/macOS/Windows libc ABI; `docs/RELIANCES.md` §5 estimates `fs_posix.c` could become `asm` syscalls on Linux (about 6 syscalls). Missing: a syscall layer per OS, and no stable syscall ABI exists on macOS/Windows |
| `io/net/sock/` (sock_linux.c 379, sock_more_linux.c 553, sock.h 229) | 1,161 | sockets, name lookup (`getaddrinfo`), poll | N: `getaddrinfo` pulls in resolver and libc; raw `socket`/`bind`/`connect` could be syscalls (judgement) |
| `io/ev/` (ev_linux.c 291, ev.h 69) | 360 | epoll event loop (inferred) | N: syscall layer missing; U whether `epoll_*` as 3 syscalls is enough |
| `io/term/be/` | 102 | termios raw mode (inferred) | N: `ioctl` with a struct layout; id has no structs/pointers, so only through `peek`/`poke` on a flat buffer (T in principle) |
| `dev/win/gfx/` (gfx_linux.c 861, gfx.h 212) | 1,073 | X11 window and framebuffer (`XOpenDisplay`, `XPutImage`, ...) | N: X11 client library ABI; the alternative is speaking the X wire protocol over a socket from id |
| `dev/win/gl/` (gl_linux.c 533, gl.h 225) | 758 | OpenGL / GLX context (`glX*`, `gl*`, `dlopen`) | N: GPU driver ABI; no id equivalent |
| `dev/win/wl/` (wl_linux.c 677, wl.h 110, wl_none.c 31) | 818 | Wayland window (inferred) | N: as X11 |
| `dev/audio/` (aud.c 456, aud.h 49) | 505 | audio output (inferred) | N: driver/library ABI (not opened; unverified) |
| `dev/plugin/clap/` | 295 | CLAP audio plugin host (inferred) | N: needs `dlopen` of C plugins |
| `os/proc/be/` (proc_linux.c 579, proc.h 217) | 796 | spawn a process, capture output and status (`fork`, `execvp`, `pipe`, `dup2`, `waitpid`) | N: syscall layer (`fork`/`execve`) missing |
| `os/info/` (os_ident.c 381, os_res.c 188, os.h 101) | 670 | OS identity and resource queries (`uname`, `getrlimit`, `getrusage`) | N: syscalls; U which fields are non-trivial |
| `os/sig/be/` | 280 | signals (`sigaction`, `kill`, `raise`) | N: syscall layer; handlers need a C-callable function pointer |
| `os/thread/be/` (thr_linux.c 177, thr.h 42, thr_serial.c 28) | 247 | threads on `pthread` / serial fallback | N: threads need `clone`+futex or pthread; `docs/THREADS.md` exists (not read) |
| `os/clock/` (clk_posix.c 138, clk.h 58) | 196 | monotonic/wall clock | N: one `clock_gettime`; T on Linux via `asm` (judgement) |
| `num/` (flt_posix.c 109, flt.h 77) | 186 | libm wrappers (`sin`, `cos`, `pow`, `exp`, `log`, ...) | T: pure float math can be written in id (accuracy and speed to be measured); U whether it is bit-identical to libm |
| `os/env/` (env_posix.c 82, env.h 54) | 136 | `getenv`/`setenv` | N: needs the process environment block (argv/envp) from startup code |
| `os/ent/` (ent_posix.c 103, ent.h 32) | 135 | entropy (`getrandom`/`getentropy`) | N: one syscall; T with `asm` on Linux |
| **idstd/host C/h total** | **9,283** | | |
| `.mjs` companions in idstd/host | 970 | the same backends for the wasm/JS host: fs.mjs 636, flt.mjs 108, os.mjs 106, clk.mjs 85, ent.mjs 35, env.mjs 53 (sum 1,023 = 970 hand + 53 for env.mjs, which the heuristic flags GENERATED) | N: a JS host is the platform on wasm |
| `idc/bootstrap/idlex.c` (2,434), `idparse.c` (51,888) | 54,322 GENERATED | stage 0 of the self-hosting compiler: the compiler's own C output checked in | N: needed so a machine with only `cc` can build the compiler; regenerated by `tools/regen_bootstrap.sh`. Not hand-written |
| `idc/interop/idl.c` (336), `idl_pre.h` (52) | 388 GENERATED | C interop table/layout output | U |
| `idc/interop/idtc_teardown.c` | 113 | test-harness teardown (inferred from name) | U |
| `idc/tests/**/*.c` (42), `*.h` (39) | 718 | C fixtures that interop and cabi tests call/compile | N while interop with C is a feature that must be tested |
| `idc/tools/jsbind/shim.c` | 50 GENERATED | wasm JS glue shim | U |
| `um/bench/ref/c/*.c` (13 files) | 883 | C reference programs for benchmarks (and 12 Rust files, 730 lines, in `bench/ref/rust`) | not a dependency of the language; needed only while the benchmarks compare with C |
| `um/trials/gz/zl/`, `um/trials/sqlq/sq/` | 367 | zlib and sqlite shims for trials | U |

Commands: `find ... -name '*.c' -o -name '*.h' | xargs awk` (`w/nonid.txt`, 149 rows); the per-module sums above were added by hand from that list. The rows add to 9,432; the machine count is 9,283 hand + 155 heuristic-GENERATED (`stdio_wasi.c` 66, `sig.h` 89) = 9,438, so the rows agree with it to within 6 lines of hand-addition slack. The "total" row quotes the 9,283 machine figure and so omits those two flagged files.

### 2b. C embedded as string text inside `.id` sources

Command: `grep -raE '#include|static inline|malloc\(' --include=*.id um idstd -c` (`w/cinid.txt`: 6 files with matches), plus long-line scan of `compiler/parse/conf.id` (`w/conf_long.txt`) and unescaping the long strings into `w/embedded.c` (3,596 lines).

| where (all `um/idc/compiler/parse/conf.id`) | C lines | what it provides | judgement |
|---|---:|---|---|
| `c_crt_text` (line 133) | 1,589 | the C runtime with external linkage (used by `back/drive/target/select.id` for the LLVM target and by `--runtime`) | N for the C and LLVM-hosted target; see below |
| `c_prelude_text` (line 134) | 1,615 | the same runtime with `static` linkage, printed at the top of every generated C file (`tgt/c/emit/prog/head/program.id:20`, `.../test/unit/more/prelude/head.id:19`) | same as above; it is a near-duplicate of `c_crt_text` by construction (two copies to maintain) |
| `c_clo_ops` (148) + `c_clo_cmp` (149) | 29 + 19 | closure make/compare helpers | T: `runtime/mem/clo/*.id` (make, copy, read) is the id twin |
| `c_tc_judge` (157) + `c_tc_one` (158) + `c_tc_proc` (159) | 148 + 76 + 113 | the test-case runner embedded in generated test binaries: judge, one case, process isolation (`setjmp`/`longjmp`, `fork`, `pipe`, `dup2`, `waitpid` per section 3) | N: needs process isolation and non-local exit that id lacks (judgement) |
| `c_cnt_pre` (155), `lg_head` in `tools/libgen/conf.id:33` (a header template) | not measured (< 1,000 characters each) | counting-harness preface; generated-header template | U |

What the prelude/runtime text provides, inferred from the identifiers it calls and one heading I read (allocation pool): the allocator (a pool of size-class free lists carved from malloc'd chunks), growable lists, the flat store with bounds checks, string building and number formatting, defined division/shift/overflow arithmetic, terminal and file I/O, threads (`pthread_*` with a per-thread pool), `termios` raw mode, the clock, environment and argv. I did not read the whole 3,200 lines.

Judgement on the prelude as a whole:

- **T (could be id code today)**: allocator, lists, strings, checked/defined arithmetic, closures. The freestanding runtime under `um/idc/runtime/` (83 files, 2,287 lines of id) already implements these and the kernel runs on it: `strcmp` in `runtime/lang/str/cmp.id`, `list_push`/`list_get`/`list_grow` in `runtime/lang/list/`, `mem_alloc`/`mem_free`/arena in `runtime/mem/store/`, `concat`, `str_of_int`, `to_int`, `peek8..64`/`poke8..64` in `runtime/mem/raw/`, `mul_checked` etc. in `runtime/lang/num/`. Wiring the hosted targets to link it instead of the C text is the missing step (`docs/RELIANCES.md` §3 says the same).
- **N (needed until id can express it)**: the hosted syscall layer (`read`, `write`, `exit`, `mmap`, `clock_gettime`, `ioctl` for termios, `getenv`/argv), threads, `setjmp`/`longjmp`. `asm` functions per platform triple exist (`docs/ASM.md`; `runtime/io/serial.id` already issues a `syscall` instruction), so Linux is possible; macOS and Windows have no stable syscall ABI and keep libc. Pointers and inline assembly are not missing; non-local control flow, a thread primitive and a per-OS syscall table are.
- Separately: the C backend EMITS C, so the C text that prints C is the target itself and cannot go while the C target exists. That is id code: `compiler/parse/back/tgt/c` is 13,809 lines of id (the C emitter), `back/tgt/ll` 2,358 lines (LLVM IR text emitter), all of `back` 26,755.

### 2c. C inside the driver and scripts

Commands: `grep -nE '#include|int main|_Static_assert|static inline' um/idc/bin/idc`; `grep -cE '<<-? *.?[A-Za-z_]+'` over tests/tools/run.sh.

| where | what |
|---|---|
| `bin/idc` | no here-documents (only here-strings). It contains awk programs that process C text: line 4250 (a 103-line awk, the longest in the driver) splits the generated C into per-unit `.c` files, writes `#include "idc.h"` into each and rewrites `static` to `static inline`; lines 5005-5019 insert C-header `#include` lines and rewrite `static` functions. Line 702 greps the emitted C for `int main(`. |
| `tests/backends.sh` (5 lines), `tests/lib.sh` (6), `tests/opt.sh` (4), `tests/tests_feature.sh` (3) | small inline C fixtures or `printf` of C in test scripts (18 matching lines). About 395 heredoc openers exist in `tests/` and `tools/` scripts (tests_feature.sh 187, run.sh 26, self_host_build.sh 30, backends.sh 24, stdlib.sh 23, cache*.sh 45); most hold id programs, not C. Not classified one by one. |
| `idstd/run.sh` | no C found by the grep above. |

Judgement: the awk that rewrites C text (idc lines 4250-5019, about 140 lines) exists only because the C target's unit splitting and header insertion were done in shell; it could be id code (T) once the driver is id. U for the fixtures.

## 3. C library and system library reliance of generated programs

Method: `w/calls.awk` finds every identifier followed by `(` and keeps those in `w/std.txt` (about 380 libc/libm/pthread/X11/GL/ALSA/Wayland names I wrote down). Three input sets: (A) the unescaped embedded runtime/prelude/test-harness text `w/embedded.c` (3,596 lines); (C) all `.id` files of the C and LLVM emitters under `compiler/parse/back/tgt/{c,ll}` (an upper bound for the emitter column: it also catches words inside id strings that print C, such as the 176 `fprintf(` sites that emit harness code, and ordinary prose); (B) idstd/host `.c`/`.h` (hand-written). Merged with `w/merge.awk` into `w/calls_merged.tsv`. Names not on my list are not counted (so counts are lower bounds). The "id replacement" column is my reading of `runtime/` function names, not a test. `yes` = a function with the same job exists in id and the kernel runs on it; `partial` = covers part of the semantics.

Totals: **206 distinct names** found in the three sets; **73** appear in the prelude/runtime text or the emitters (the C that every generated program carries); of those 73, **8 have a full id replacement** (`strcmp`, `strlen`, `memcpy`, `malloc`, `calloc`, `realloc`, `free`, `atoi`; counted by `awk` over `calls_merged.tsv`; `strdup` also has an id twin but appears only in host C) and **9 a partial one** (`memmove`, `memset`, `memcmp`, `snprintf` for ints only, `write`, `fputs`, `fprintf`, `fflush`, `exit` through the serial/kernel runtime). The remaining 56 have none: pthread_* (10 names, all in the prelude), file I/O (`fopen`, `fread`, `fwrite`, `fclose`, `fseek`, ...), `getenv`/`setenv`/`unsetenv`, `clock_gettime`/`nanosleep`, `setjmp`/`longjmp`, `fork`/`pipe`/`dup2`/`waitpid`/`kill`, `tcgetattr`/`tcsetattr`, `strtod`, `strstr`, `memchr`, `va_*`. Sites: embedded text 511, emitters 488 (upper bound), idstd/host 768. The 133 further names used only by the idstd host backends (X11/GL/Wayland/ALSA, sockets, signals, math) have no id replacement except where marked.

Generated programs also link `-lm` and, for the X11 target, `-lX11` (`bin/idc` lines with `-lm` x2 and `"-lX11"` x1), and use `pkg-config` (10 mentions in `bin/idc`) for `native` library flags.

### 3a. Names in the prelude/runtime text and emitters (73)

| libc/libm/pthread/X11/GL name | sites in embedded runtime/prelude text (conf.id) | sites in id emitters (tgt/c, tgt/ll text) | sites in idstd/host hand C | id replacement today |
|---|---:|---:|---:|---|
| access | 0 | 1 | 2 | no |
| atexit | 4 | 0 | 1 | no |
| atoi | 1 | 0 | 2 | yes: runtime to_int |
| bind | 0 | 7 | 7 | no |
| calloc | 3 | 0 | 7 | yes: mem_alloc + store_zero |
| chdir | 1 | 0 | 2 | no |
| clock_gettime | 3 | 0 | 2 | no |
| close | 6 | 1 | 60 | no |
| dup | 0 | 1 | 4 | no |
| dup2 | 2 | 2 | 8 | no |
| exit | 51 | 15 | 0 | partial: runtime fail.id (kernel halt) |
| fclose | 5 | 2 | 1 | no |
| fflush | 7 | 5 | 12 | partial: runtime flush |
| fileno | 1 | 1 | 3 | no |
| fopen | 4 | 0 | 1 | no |
| fork | 1 | 0 | 2 | no |
| fprintf | 87 | 176 | 8 | partial: runtime print/eprint (kernel serial only) |
| fputc | 1 | 20 | 1 | no |
| fputs | 9 | 167 | 0 | partial: runtime io/out.id (kernel serial only) |
| fread | 2 | 2 | 6 | no |
| free | 18 | 12 | 36 | yes: runtime mem_free / pool_give |
| fseek | 0 | 2 | 0 | no |
| ftell | 0 | 2 | 0 | no |
| fwrite | 2 | 0 | 6 | no |
| getc | 2 | 0 | 0 | no |
| getenv | 23 | 2 | 15 | no |
| getrlimit | 1 | 0 | 1 | no |
| kill | 1 | 1 | 4 | no |
| log2 | 1 | 0 | 1 | no |
| longjmp | 2 | 0 | 0 | no |
| malloc | 14 | 2 | 14 | yes: runtime mem_alloc / mem/store arena |
| memchr | 8 | 0 | 0 | no |
| memcmp | 3 | 2 | 1 | partial: strcmp_at (strings) |
| memcpy | 50 | 5 | 41 | yes: runtime copy_bytes (mem/raw) |
| memmove | 2 | 0 | 2 | partial: copy_bytes (overlap not checked) |
| memset | 28 | 4 | 31 | partial: store_zero (zero fill only) |
| nanosleep | 2 | 0 | 3 | no |
| pipe | 2 | 0 | 4 | no |
| pthread_cond_broadcast | 4 | 0 | 0 | no |
| pthread_cond_init | 4 | 0 | 0 | no |
| pthread_cond_signal | 4 | 0 | 0 | no |
| pthread_cond_wait | 4 | 0 | 0 | no |
| pthread_create | 4 | 0 | 1 | no |
| pthread_join | 4 | 0 | 1 | no |
| pthread_mutex_init | 2 | 0 | 1 | no |
| pthread_mutex_lock | 22 | 0 | 1 | no |
| pthread_mutex_unlock | 34 | 0 | 1 | no |
| pthread_self | 4 | 0 | 0 | no |
| puts | 2 | 0 | 0 | no |
| read | 5 | 1 | 9 | no |
| realloc | 4 | 4 | 6 | yes: runtime list_grow / mem store |
| rewind | 1 | 0 | 0 | no |
| setenv | 2 | 0 | 2 | no |
| setjmp | 2 | 4 | 1 | no |
| setrlimit | 1 | 0 | 3 | no |
| snprintf | 13 | 4 | 23 | partial: str_of_int (ints only; floats not) |
| strcmp | 5 | 28 | 21 | yes: runtime/lang/str/cmp.id |
| strerror | 1 | 0 | 4 | no |
| strlen | 8 | 6 | 29 | yes: runtime len() |
| strstr | 3 | 0 | 2 | no |
| strtod | 0 | 4 | 2 | no |
| syscall | 0 | 1 | 1 | no |
| tcgetattr | 2 | 0 | 2 | no |
| tcsetattr | 4 | 0 | 3 | no |
| time | 0 | 1 | 0 | no |
| unsetenv | 2 | 0 | 0 | no |
| va_arg | 4 | 0 | 0 | no |
| va_end | 6 | 0 | 0 | no |
| va_start | 6 | 0 | 0 | no |
| vfprintf | 2 | 0 | 0 | no |
| vsnprintf | 2 | 0 | 0 | no |
| waitpid | 1 | 0 | 5 | no |
| write | 2 | 3 | 9 | partial: runtime io/serial.id (kernel serial only) |

### 3b. Names used only by the idstd/host hand C (133)

| name (idstd/host hand C only; absent from prelude and emitters) | sites | id replacement today |
|---|---:|---|
| accept | 1 | no |
| acos | 1 | no |
| asin | 1 | no |
| atan | 1 | no |
| atan2 | 1 | no |
| cbrt | 1 | no |
| ceil | 1 | no |
| chmod | 1 | no |
| chown | 1 | no |
| clock_getres | 1 | no |
| closedir | 2 | no |
| connect | 6 | no |
| cos | 4 | no |
| cosh | 1 | no |
| dlclose | 6 | no |
| dlopen | 3 | no |
| dlsym | 3 | no |
| epoll_create1 | 1 | no |
| epoll_ctl | 1 | no |
| epoll_wait | 1 | no |
| execvp | 3 | no |
| _exit | 8 | no |
| exp | 1 | no |
| fabs | 1 | no |
| fcntl | 24 | no |
| fdatasync | 1 | no |
| fdopen | 2 | no |
| ferror | 8 | no |
| fgetc | 3 | no |
| floor | 1 | no |
| fmod | 1 | no |
| freeaddrinfo | 14 | no |
| fstat | 2 | no |
| fsync | 2 | no |
| ftruncate | 2 | no |
| getaddrinfo | 7 | no |
| getcwd | 2 | no |
| getentropy | 2 | no |
| getgid | 1 | no |
| gethostname | 2 | no |
| getpid | 2 | no |
| getppid | 1 | no |
| getrandom | 2 | no |
| getrusage | 2 | no |
| getsockopt | 3 | no |
| getuid | 1 | no |
| glBegin | 2 | no |
| glClear | 1 | no |
| glClearColor | 1 | no |
| glEnd | 2 | no |
| glVertex3f | 2 | no |
| glViewport | 2 | no |
| glXChooseVisual | 2 | no |
| glXCreateContext | 2 | no |
| glXMakeCurrent | 2 | no |
| glXSwapBuffers | 1 | no |
| hypot | 1 | no |
| isatty | 1 | no |
| isinf | 2 | no |
| isnan | 2 | no |
| link | 1 | no |
| listen | 4 | no |
| log | 2 | no |
| log10 | 1 | no |
| lseek | 1 | no |
| lstat | 3 | no |
| mkdir | 3 | no |
| mmap | 1 | no |
| munmap | 2 | no |
| open | 6 | no |
| opendir | 2 | no |
| poll | 14 | no |
| pow | 1 | no |
| pread | 1 | no |
| pthread_mutex_destroy | 1 | no |
| pwrite | 1 | no |
| qsort | 2 | no |
| raise | 2 | no |
| readdir | 2 | no |
| readlink | 1 | no |
| realpath | 1 | no |
| recv | 3 | no |
| recvfrom | 1 | no |
| rename | 1 | no |
| rmdir | 1 | no |
| round | 2 | no |
| sched_yield | 1 | no |
| send | 3 | no |
| sendto | 2 | no |
| setlocale | 1 | no |
| setsockopt | 6 | no |
| shutdown | 2 | no |
| sigaction | 2 | no |
| sigaddset | 2 | no |
| sigemptyset | 4 | no |
| signal | 5 | no |
| sigprocmask | 3 | no |
| sin | 4 | no |
| sinh | 1 | no |
| socket | 15 | no |
| sprintf | 1 | no |
| sqrt | 1 | no |
| stat | 6 | no |
| strchr | 4 | no |
| strcpy | 4 | no |
| strdup | 2 | yes: runtime str_dup |
| strncmp | 6 | no |
| strncpy | 1 | no |
| strrchr | 1 | no |
| symlink | 1 | no |
| system | 1 | no |
| tan | 2 | no |
| tanh | 1 | no |
| trunc | 1 | no |
| truncate | 1 | no |
| uname | 2 | no |
| unlink | 1 | no |
| XCloseDisplay | 5 | no |
| XCreateColormap | 1 | no |
| XCreateGC | 1 | no |
| XCreateImage | 2 | no |
| XCreateSimpleWindow | 1 | no |
| XCreateWindow | 1 | no |
| XFlush | 8 | no |
| XInternAtom | 11 | no |
| XMapWindow | 2 | no |
| XNextEvent | 2 | no |
| XOpenDisplay | 2 | no |
| XPending | 5 | no |
| XPutImage | 2 | no |
| XSelectInput | 1 | no |
| XStoreName | 2 | no |
| XSync | 1 | no |

## 4. External tools called at build or test time

Method: `w/tools.awk` counts, per script, words from a list of about 130 tool names at command position (start of line, after `|`, `;`, `&&`, `$(`, `then`, `do`, `xargs`, `timeout N`), skipping comment lines and quoted strings. It is approximate: it counts inside heredoc bodies and awk programs too, so `import` (id source in heredocs), `file`, `expr`, `cc` and `ls` hits inside `.awk` files are false positives or program-text words. Basic coreutils (echo, printf, cat, cut, tr, head, tail, wc, ls, cp, mv, mkdir, rm, dirname, basename, mktemp, touch, chmod, ln, seq, date, sleep, rmdir, uniq, stat, env, test, expr, file) are omitted from the table below for space but are in `w/tools_per_file.txt`. Command: `find um/idc/bin um/idc/tools um/idc/tests idstd/run.sh idstd/.tests/prefix_check.awk um/flake.nix ... -exec awk -f w/tools.awk {} \;` (47 files; the umbrella has no scripts of its own beyond `flake.nix`).

**`bin/idc`**: 5,831 lines of bash (`wc -l`; 1,626 comment lines by `grep -cE '^[ \t]*#'`, 234 blank lines, 147 shell functions), plus `bin/id` 13 lines (a launcher). Awk: **63 awk invocations** found by `w/awkcount.awk` (2 use `-f tools/fixapply.awk`), about **479 lines of awk program text** in them (approximate: a program is counted from its line to the closing quote), the longest being 103 lines at line 4250. 45 `sed` uses and 66 `grep` uses by line match. External programs it calls directly: `$CC` (default `cc`; `--cc` overrides; used for `-dM -E` LTO detection, compiling `bootstrap/*.c` with `-std=c11 -O2` at line 1248, and linking), `clang` (27 mentions), `llc`/`opt` (LLVM target), `wasm-ld` (2), `wasmtime` (1), `objcopy` (5), `strip` (1), `pkg-config` (10), `ar`, `nm`, `ld`, `awk`, `sed`, `grep`, `sort`, `sha256sum` (47 lines, used for cache keys), `xargs` (11), `find` (22), `diff`, `realpath`, `nproc`, `cp`/`mv`/`rm`/`mkdir` (hundreds), `stat`, `file`. Across `tests/*.sh`, `tools/*.sh` and `idstd/run.sh` another 42 awk invocations in 38 files.

| script | external commands (call sites; basic coreutils omitted) |
|---|---|
| um/idc/bin/idc | ld=1 diff=2 xargs=11 nproc=3 ar=1 cc=3 opt=2 bash=1 sort=7 realpath=5 sha256sum=47 grep=57 sed=39 awk=59 find=22 sh=4 nm=8  |
| um/idc/bin/id |  |
| um/idc/tools/idview.sh | find=1  |
| um/idc/tools/idtest.sh | sed=1  |
| um/idc/tools/devshell.sh | clang=1 wasmtime=1 lld=1 nix=2  |
| um/idc/tools/mkfont.sh | grep=1 awk=1  |
| um/idc/tools/fixapply.awk |  |
| um/idc/tools/casework.sh | diff=1 cmp=1 sort=3 grep=13 sed=3 awk=4  |
| um/idc/tools/callorder.awk |  |
| um/idc/tools/chainfind.sh | awk=4  |
| um/idc/tools/mapgen.sh | diff=1 xargs=1 awk=1 find=1  |
| um/idc/tools/calltree.sh | awk=10  |
| um/idc/tools/mkkeymap.sh | grep=1 awk=1  |
| um/idc/tools/funcscan.awk | cc=2  |
| um/idc/tools/dupscan.sh | awk=1 sed=1  |
| um/idc/tools/regen_bootstrap.sh | md5sum=2 xargs=1 cmp=1 sort=1 find=1  |
| um/idc/tools/lastaction.awk | cc=4  |
| um/idc/tools/headless.sh | Xvfb=1  |
| um/idc/tools/idxpack.sh | awk=2  |
| um/idc/tests/cache_files.sh | sed=2  |
| um/idc/tests/cache_reach.sh | grep=2 awk=4 sed=16  |
| um/idc/tests/cache_std.sh | xargs=2 cmp=4 sort=2 grep=7 find=5  |
| um/idc/tests/tests_feature.sh | cmp=1 cc=1 sort=2 timeout=3 grep=59 sed=28 make=1  |
| um/idc/tests/editor_doc.sh | unzip=1 grep=2  |
| um/idc/tests/wasm.sh | node=1 sort=2 grep=1  |
| um/idc/tests/kernel.sh | diff=1 clang=1 timeout=1 grep=18 qemu-system-x86_64=1  |
| um/idc/tests/editor_zip.sh | cmp=3 cc=1 unzip=4 node=2 go=1  |
| um/idc/tests/calltree.sh | diff=5 grep=1 awk=2 sed=1  |
| um/idc/tests/backends.sh | cc=3 go=2 timeout=3 sha256sum=1 grep=56 sed=3 find=3  |
| um/idc/tests/stdlib.sh | sort=2 timeout=1 grep=50 sed=5 find=1  |
| um/idc/tests/cache.sh | diff=5 cmp=1 grep=6 sed=12 find=4 tcc=2  |
| um/idc/tests/editor.sh |  |
| um/idc/tests/runtime_invalid.sh | grep=1 sed=1  |
| um/idc/tests/fix.sh | diff=3 cmp=3 grep=3  |
| um/idc/tests/lib.sh | ar=1 cc=5 sort=3 grep=21 sed=4 awk=2 nm=3  |
| um/idc/tests/invalid.sh | grep=1 sed=4  |
| um/idc/tests/conform.sh | clang=1 wasmtime=2 grep=5  |
| um/idc/tests/wasm_js.sh | node=2 sort=2 grep=22  |
| um/idc/tests/opt.sh | cc=1 grep=4 nm=2  |
| um/idc/tests/self_host_build.sh | grep=34 sed=1  |
| um/idc/tests/run.sh | diff=4 clang=1 wasmtime=5 cc=4 opt=3 grep=16 awk=3 sed=2  |
| um/idc/tests/idstd_real.sh | grep=1 sed=1  |
| um/idc/tests/editor_render.sh | cmp=1 node=1 grep=2 fc-match=1  |
| um/idc/tests/diagnostics.sh | sort=2 grep=27 awk=1 sed=2  |
| idstd/run.sh | diff=2 node=1 cc=1 timeout=1 grep=3 awk=6 sed=40 find=2  |
| idstd/.tests/prefix_check.awk |  |
| um/flake.nix | clang=1 wasmtime=1 lld=1 xdotool=1 gcc=1  |

Notable per-test external programs (from the table): `node` (tests/wasm.sh, wasm_js.sh, editor_zip.sh, editor_render.sh, idstd/run.sh), `qemu-system-x86_64` and `clang` (tests/kernel.sh), `wasmtime` and `clang` (tests/conform.sh, tests/run.sh, tools/devshell.sh), `unzip` (editor_doc.sh, editor_zip.sh), `go` (editor_zip.sh, backends.sh; possibly a word inside program text, unverified), `tcc` (tests/cache.sh), `Xvfb` (tools/headless.sh), `fc-match` (editor_render.sh), `make` (tests_feature.sh), `nix` (tools/devshell.sh), `xdotool` (flake.nix), `ar`/`nm` (tests/lib.sh, opt.sh). Not seen in any script: `git`, `jq`, `perf`, `python`, `curl`, `ssh`, `ninja`, `cmake`.

## 5. Other languages in the umbrella

| what | files / lines | for |
|---|---|---|
| Python | 0 / 0 | nothing in the inspected trees (`idem/tools/blend_mesh.py` would be in the empty `idem` submodule: not covered) |
| JavaScript / TypeScript / TSX / CSS (themeweb) | hand 8 / 542; generated 3 / 1,020 (`dist/idt.css` 715, `dist/idt-classes.ts` 247) | design-system web renderer and screenshot comparison for the idml React UI (`run.mjs`, `cmp.mjs`, `img.mjs`, `entry-render.tsx`, plus `idml-design-system-classes.patch` 270 lines, a patch file) |
| `.mjs` in compiler and library | idc 4 / 1,081 (`tools/jsbind/glue.mjs` 741, tests 340); lib 5 hand / 970 + 1 flagged 53 | wasm-to-JS host glue (`fs.mjs` 636 etc.) and the node checkers for the wasm tests |
| Nix | `flake.nix` 96, `flake.lock` 24 | dev shell with cc, clang, lld, wasmtime, xdotool (not a language dependency) |
| Rust | 12 / 730 (`bench/ref/rust`) | benchmark reference programs |
| VS Code extension | 0 files here (`vscode` submodule empty); `RELIANCES.md` says 259 lines of JS | not counted |
| React UI (idml) | no React/JS source in this export except themeweb; the `.idml` files are id markup (8 files / 386 lines in idstd, 7 / 173 in themecheck) | |

## 6. Summary

### Ten largest non-id dependencies by hand-written lines

| # | dependency | lines | note |
|--:|---|---:|---|
| 1 | `idc/tests/*.sh` (25 files) | 12,619 | test glue; `RELIANCES.md` says the suites can use idstd `proc`/`fs` |
| 2 | `idstd/host/**/*.c,*.h` (44 files) | 9,283 | native backends: fs, sockets, X11, GL, Wayland, audio, processes, threads, clock, math |
| 3 | `idc/bin/idc` | 5,831 | the driver; includes about 479 lines of awk and 1,626 of comments |
| 4 | C text in `compiler/parse/conf.id` strings | ~3,596 | prelude + crt (near-duplicates) + test runner; counted inside the id lines |
| 5 | `.mjs` / JS glue (idc 1,081, lib 970) | 2,051 | wasm host glue and node checkers |
| 6 | `idc/tools/*.sh` (13 files) | 1,229 | thin wrappers; 4 awk files add 537 |
| 7 | `bench/ref` C (883) + Rust (730) | 1,613 | comparison baselines |
| 8 | C test fixtures `idc/tests` | 718 | interop fixtures |
| 9 | awk files (idc/tools 537, lib 136) | 673 | `callorder`, `fixapply`, `funcscan`, `lastaction`, `prefix_check` |
| 10 | themeweb hand JS/TS | 542 | web UI comparison |

Not in the top ten but largest overall: **generated** `bootstrap/idparse.c` + `idlex.c`, 54,322 lines of C checked in.

### Suggested order of removal (JUDGEMENT)

1. Test and tool shell (about 13,850 lines): mechanical, replaceable with id programs on idstd `proc`/`fs`/`env`; `tools/buildrun` and `tools/kbuild` already did this for some. Risk: low.
2. The embedded C closure helpers and the test runner (`c_clo_*`, `c_tc_*`, 485 lines): closures have an id twin; the runner needs `setjmp`/process isolation, which id does not have, so do closures first.
3. Hosted prelude (allocator, lists, strings, arithmetic, about 2,500 of the 3,200 lines): link `idc/runtime/` instead; blocked only by wiring and by per-platform syscall `asm` for I/O. Keep libc on macOS/Windows.
4. Awk text-processing in `bin/idc` (479 lines): move into the id driver (`idc/driver/` exists, 196 lines) together with step 5.
5. `bin/idc` itself (5,831 lines): last, needs `flock`/env access without idstd and a bootstrap story (`RELIANCES.md` §2).
6. `idstd/host` portable pieces: `num/flt` (libm), `clk`, `ent`, `fs_posix` as Linux `asm` syscalls; then env/proc/sig/thread/sock.
7. Cannot be replaced yet, and why: X11, GL, Wayland, audio, CLAP (driver/library ABIs, `dlopen`, struct layouts; id has no structs or pointers); threads (no thread primitive); `setjmp`/`longjmp`; the C backend's own C text (it is the target); `bootstrap/*.c` (stage 0 needs a C compiler by design); JS glue for wasm (the JS host is the platform).

### What this inventory does NOT cover

The empty submodules (`editor`, `kernel` including `boot/*.S`, `vscode`, `c2id`, `idem`); `.git`, `.claude/` internals beyond line counts; binary assets (fonts, PNG, ODT, audio); `docs/*.md`; the 395 heredoc bodies were not classified one by one; the full text of the 3,200-line C prelude was not read; the libc list is my own (about 380 names), so names outside it are not counted; "id replacement" judgements come from function names in `runtime/`, not from running anything. No command was run that executes the compiler or tests.
