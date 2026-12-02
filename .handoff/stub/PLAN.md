Status: designed, not started. Date: 2026-11-21.
Decisions so far: D-callee-substitution = scope; forks 1–6: recommended accepted 2026-11-21 (an exhausted sequence fails; leftover values fail; literals only; active during the call under test only; volatile cache key unchanged in v1; keyword `stub`).
Overlap: codes renumbered 2026-11-21: forall E0526–E0534, stub E0535–E0540.

# Plan: callee substitution in test cases

Every function in the interview game that reads the clock, entropy, the network or a tty can get two real cases. The plan reuses the hook that `then calls` already uses, so a normal build's C does not change at all.

Labels: **[V]** means I verified it in the read-only source copy. **[I]** means it is inferred. Paths are relative to `S=/tmp/claude-1000/-home-preland-git-id-development/4c2176b3-5c76-4554-ab6c-d2a0d2ae58c3/scratchpad/src/id_development`; `P=$S/idc/compiler/parse`.

## What exists today
- **The `then calls` hook is in the callee, not the call site.** `emit_entry` (`P/back/tgt/c/emit/prog/code/func/def/body/entry.id`) emits `idtc_rec_NAME(params)` at function entry. It is gated on `(import harn)[0]` and `is_rec_target` (`P/back/tgt/c/emit/prog/test/unit/more/rec/scan/target.id`). The case turns `idtc_rec_on` on and off around the call (`conf.id:201-202`). **[V]**
- **Builtins and natives can only be redirected with a C macro.**
  - `ticks` and `getkey` are runtime C functions, `id_ticks` and `id_getkey`.
  - A `native` is a forward prototype `id_NAME` whose body lives in the backend (`emit_def_nl` skips it).
  - Two precedents for redirecting such calls exist: `fwd_adopts` shadows native calls with `#define id_X(...)`, and the harness prelude does `#undef id_len` and redefines it (`unit/more/prelude/head.id`). **[V]**
- **Each case is one forked process from one harness binary** (`unit/more/text/proc.id`). Per-case stub state is therefore isolated with no extra work. **[V]**
- **The case cache key already covers a new clause.** The key is the case's tokens plus the component of every identifier that names a function (`P/mid/form/unique/dump/digest/keys/case/tok.id`). A stub clause's values and its callee's body enter the key automatically. **[V]**
- **The LLVM harness runs only cases with "no given and no thens"** (`P/back/tgt/ll/test/pick.id`). Wasm needs nothing: the harness is host C ("LLVM and wasm share the C harness", TESTS.md:566; HACKING.md:63). **[V]**
- **E0517 and E0518 refuse a `then calls` on a builtin or a native**, with E0518 described as "naming a function with no id body". E0501–E0525 are taken, and E0526 and up appear nowhere in the source, docs or tests. **[V]**
- **The 15 functions.** `flow_save` already has two cases, both failure paths that use `environment_put`. The untested function the list missed is `ai_send`. **[V]**

## 1. Semantics
- **What can be stubbed** **[I]**:
  - any id function of the build, the library's included;
  - any `native` (`clock_nanoseconds`, `term_mode_keep`, `sock_resolve`…);
  - from a fixed builtin allow-list only: `ticks`, `getkey`, `sleep_ms`. All other builtins are refused, as the W3 fixed-list decision did.
- **Values.** Values are literals only, held to the callee's return type like an expected value. A struct literal `T(…)` and a list are allowed. A void callee takes `:()`, which means "skip the body".
  - One clause gives a fixed value for every call.
  - Several clauses for the same name form a sequence, consumed one per call in the order written.
- **Scope.** A stub is active only while the call under test runs, the same window as `calls` recording. `given` setups and `then` checks see the real function.
- **Interaction with `then calls`.** Recording runs before the substitution returns. So `stub ai_spawn:("x") … then calls ai_spawn:(ARGS)` both pins the result and checks the arguments.
- **Unused stub** (case failures at run time, not compile errors):
  - A stub that is never called fails the case: `stub 'ticks' was never called`.
  - A sequence that runs out fails at the extra call: `stub 'ticks' ran out after 2 values`.
  - Values left over fail: `stub 'ticks' had 3 values; 2 were used`.

  A fixed value is never "left over".
- **Natives gain a call assertion.** Because a stub must be used, it proves a call to a native was made, which `calls` cannot do (E0518).

## 2. Syntax and error codes
- **Form:** `stub NAME:(VALUE)`. It goes after every `given` and before `stdin`, `timeout` and the argument tuple. `stub` becomes a keyword in `P/lex/chars/classify/ident_kw.id`.
  - I found one tree file using `stub` as a name **[V]**; it must be renamed.
  - `stub NAME:` with `:` right after the name cannot be confused with the case tuple **[I]**.
- **Codes are E0535–E0540**, after the `forall` lane's E0526–E0534.

| code | rule |
| --- | --- |
| E0535 | the name is not a function, native or allowed builtin of the build (the message lists the allowed builtins) |
| E0536 | the stub names the function under test |
| E0537 | a value does not fit the return type, or the wrong number of values (a void callee needs `()`) |
| E0538 | the function under test does not reach NAME (static reach, as `then (import X)` uses), so the stub is vacuous before it ever runs |
| E0539 | a stub in a `traps` case on a callee that is reached only after the trap point; drop this if it is too fiddly |
| E0540 | a stub clause inside a `given NAME { … }` block header; allow it per case first |

- **One possible case per function.** These are not verified as passing; helper behaviour is inferred where noted.

| function | case |
| --- | --- |
| `job_seed` | `stub system_random_below:(3) stub system_random_below:(5) ():(98252)` and `stub system_random_below:(0) stub system_random_below:(32748) ():(32748)` |
| `flow_stamp` | `stub clock_nanoseconds:(1700000000999999999) (0):(1700000000)` and `stub clock_nanoseconds:(5000000000) (0):(5)` |
| `flow_save`, success path | `given environment_put("ID_INTERVIEW_DIR","/d") stub clock_nanoseconds:(1700000000000000000) stub fs_write_text:(40) ("P","L","R"):("/d/interview-1700000000.txt") then calls fs_write_text:("/d/interview-1700000000.txt", "JOB POSTING\nP\n\nTRANSCRIPT\nL\nREPORT\nR\n")` (what `flow_directory_path` returns is [I]) |
| `flow_frame` | `stub ticks:(1000) (66000, -1):(65) then prints:("\rPreparation time left: 01:05   (Enter or s starts now)   ")` and `stub ticks:(1000) (66000, 65):(65) then prints:("")` |
| `flow_wait` | `stub ticks:(5000) (4000):(1)`, `stub ticks:(3000) stub sleep_ms:() (4000):(0)`, and the wrap case `stub ticks:(-2147483000) (2147483000):(1)` |
| `flow_poll` | `stub flow_key_read:(115) (0):(1)` and `stub flow_key_read:(-1) stub ticks:(9000) (8000):(2)` (the key codes `flow_key_skips` accepts are [I]) |
| `flow_key_read` | `stub term_is_foreground:(1) stub term_key:(13) ():(13)` and `stub term_is_foreground:(0) ():(-1)` |
| `flow_keys_start` | `stub term_is_foreground:(1) stub term_mode_keep:(0) ():(0)` (the stub being used proves the native was called) and `stub term_is_foreground:(0) ():(0)` |
| `flow_keys_back` | `stub term_is_foreground:(1) stub term_mode_back:(0) ():()` and `stub term_is_foreground:(0) ():()` |
| `ai_post` | `stub fs_mktemp:("/t/b") stub fs_mktemp:("/t/h") stub fs_write_text:(1) stub ai_spawn:("{}") stub fs_remove:(0) ("B","K"):("{}") then calls ai_spawn:(…argv text…)` and a second case with `ai_spawn:("ERROR: curl …")` |
| `ai_send` | `given environment_put("ID_INTERVIEW_NATIVE_TLS","1") stub ai_tls_post:("T") ("p","k"):("T") then calls ai_tls_post:("p","k")`, and the curl branch with `stub ai_post:("C")` |
| `ai_tls_go` | `stub clock_nanoseconds:(1793713174000000000) stub ai_tls_pick:(-106) ("h",443,"/p",["1.2.3.4"],[[1]],[]):("ERROR: tls server certificate issuer differs from the trust anchor (1 trust anchors from /p)") then calls ai_tls_pick:([],"1.2.3.4",443,"h",[[1]],1793713174,[])` and `stub clock_nanoseconds:(0) ("h",443,"/p",[],[],[]):("ERROR: tls host name did not resolve (0 trust anchors from /p)")` |
| `ai_tls_post` | `stub sock_resolve:(["1.2.3.4"]) stub ai_pem_file:([[1]]) stub ai_tls_go:("R") ("x","k"):("R") then calls ai_tls_go:("api.anthropic.com",443,…)` (it also needs `ai_anchor_path`'s literal, [I]) |
| `ai_tls_read` | `stub clock_nanoseconds:(0) stub clock_nanoseconds:(1000000) stub tls_receive:([1,2]) stub tls_receive:([]) (TlsC(…)):([1,2])` (a `TlsC` literal is [I]) |
| `ai_tls_talk` | `stub tls_send:(…) stub ai_tls_read:([72]) stub tls_close:(…) (TlsC(…),[1]):([72]) then calls ai_tls_read:(TlsC(…))` |
| `ai_tls_once` | `stub tls_connect_secure:(TlsC(…status -106…)) (…):(-106)`, and status 0 with `stub ai_tls_talk:([79,75])`, checking that the cells gain `"OK"` |

## 3. Mechanism in the C backend
- **Parse.** The parser gets a `stub` branch beside `given` in `front/parse/decl/func/cases/case/given/`. It pushes a `casestub` node (ns1 = name, nl1 = values), modelled on `then_push_kind`. **[I]**
- **Check.** A new directory `mid/names/limits/shape/cases/given/stub/` holds the checks: the name, a builtin allow-list in `conf.id`, the type fit (reuse `valfit.id`) and reach (reuse `read/reach/`).
- **id functions.** After `emit_rec_call`, `emit_entry` adds `if (idtc_sb_NAME_on) return idtc_sb_NAME_next();`, gated on harn and `is_stub_target`. A void function gets `{ idtc_sb_NAME_next(); return; }`.
- **Natives and builtins.** After the prototypes come two pieces:
  - a wrapper, `static T idtc_sbw_NAME(params){ if(on) return next(); return (id_NAME)(params); }`;
  - a macro after it, `#define id_NAME(...) idtc_sbw_NAME(__VA_ARGS__)`.

  The parentheses around `(id_NAME)` stop the macro from expanding inside the wrapper. Arguments are still evaluated, which keeps the semantics the same.
- **Per case.** `idtc_case_K` builds the values with the existing literal builder and sets `on = 1` next to `c_cap_calls_pre`. It sets `on = 0` at post, then checks the used and left-over counts and returns 3. `next()` fails with `_exit(3)` and a message when the values run out.
- **Normal builds.** They are untouched. Prove it by comparing `--emit-c` byte for byte, as the `calls` feature did.
- **LLVM.** `pick.id` must also skip a case with a `casestub` node. Otherwise the LLVM harness would run that case unstubbed and get a wrong result. That is about 3 lines, but required. Wasm costs nothing.
- **Cache.** The tokens and the components of the named functions are hashed already, and a changed value reruns the case.
  - Gap: a case that stubs `ticks` still reaches the volatile row through the function under test, so it is keyed as volatile.
  - The `dg_target`/`asm.id` comments say such a case is never cached, while TESTS.md:1109 says it is cached with a weekly expiry. **[V]** that the two disagree; the implementer must find out which is true.

## 4. Abuse risk and lint rules
- **Stubbing the function under test** is E0536. Stubbing a function only a `given` or `then` uses is caught by E0538.
- **Stubbing everything** would make the case vacuous. Two new `mutscore lint` shapes, both forbidden in the two core cases (`core-cases-rule`):
  - **`stub-echo`**: the expected value or a `then` value equals a stub's literal, and the function under test returns that callee's result unchanged. This is how a stubbed `ai_send` case would pass on its own value.
  - **`stub-all`**: every call the function under test makes directly is stubbed, and its body has no branch or arithmetic of its own.
- **Mutation score.** It already judges stubbed cases fairly: a mutant inside the function under test is still killed.
- **Lane briefs** must say a stub value must flow through the function's own logic before it is compared, as was done for `constant-then-vacuous`.

## 5. Lanes, in landing order
Every lane that touches `compiler/parse` runs `tools/regen_bootstrap.sh` through its stages step (about 45 s) before it reports done. Each lane must stay within the 15-second edit loop.

| lane | scope | files and directories | proof | size | stage 0 and regen |
| --- | --- | --- | --- | --- | --- |
| L1 | keyword, parse, checks E0535–E0538 | `lex/chars/classify/ident_kw.id`, `front/parse/decl/func/cases/case/given/`, `mid/names/limits/shape/cases/given/stub/`, `conf.id` allow-list, `idc/tests/invalid/stub_*.id` | `idc/tests/run.sh invalid` | about 300 lines, 10 files | regen in the same commit; rename the `stub` identifier first; the compiler's own source may not use `stub` yet |
| L2 | id-function substitution, per-case window, run-time failures, LLVM skip | `back/tgt/c/emit/prog/code/func/def/body/entry.id`, a new `back/tgt/c/emit/prog/test/unit/more/sub/`, `case/around/then/more/capture/pre/` and `post/`, `back/tgt/ll/test/pick.id` | `tests_feature.sh` cases plus the `--emit-c` byte compare | about 350 lines | regen |
| L3 | native and builtin wrappers | `back/tgt/c/emit/prog/head/decl/fwd.id` (beside `fwd_adopts`), `unit/more/prelude/head.id` | `tests_feature.sh` cases stubbing `clock_nanoseconds`, `ticks` and `sleep_ms`; `idc/tests/cache.sh` (a value change reruns the case) | about 200 lines | regen |
| L4 | `stub-echo` and `stub-all` lint, docs | `idc/tools/mutscore`, docs | `mutscore lint` on fixtures | about 150 lines | none for compiler/parse |
| L5 | adoption: 30 cases in the interview app | the app tree | an app build without `--allow-untested` | cases only | the app does not need stage 0; idstd may use `stub` only after a later commit that moves stage 0 (`idstd-needs-stage0`) |

## 6. Design forks for you
1. **What follows the last value of a sequence.** (a) a case failure; (b) the last value repeats; (c) the real callee runs. I recommend **(a)**, because it stays deterministic and catches loops that never end.
2. **Left-over values.** Failing on them is my recommendation, though it overlaps with `calls :[N]`. The alternative is to allow them.
3. **Whether a stub may be a function value** (`stub ticks:fake_ticks`). I recommend **no**: it brings back test doubles that trip E0402, E0407 and E0408, and constant-returning stubs.
4. **The window.** Call under test only (recommended), or setups and checks too.
5. **Cache for a stubbed volatile builtin.** (a) keep the volatile key as it is; (b) clear the mark when every volatile builtin the case reaches is stubbed. I recommend **(a)** for the first version.
6. **The keyword.** `stub` (recommended), `with`, which collides with about 1,683 files, or `given NAME = …`, which already means a stated setup value (E0524).

## 7. Doc changes
- **`docs/TESTS.md`:**
  - a new section after "`then calls`";
  - the line 270 builtin list;
  - the line 813 keyword list;
  - a note in the cache paragraph at 1103–1115;
  - "What the case format cannot express".
- **`docs/ERRORS.md`:** entries for E0535–E0540, in the existing `## E05xx` style.
- **`docs/TESTS.md` lint table** (around line 1033): the two new shapes.
- **`docs/LLVM.md` or `LLCASES.md`:** stubbed cases are skipped.
- **The `given-fixture-composition` memory note:** a stub is not a fixture.

### Critical files for implementation
- /tmp/claude-1000/-home-preland-git-id-development/4c2176b3-5c76-4554-ab6c-d2a0d2ae58c3/scratchpad/src/id_development/idc/compiler/parse/back/tgt/c/emit/prog/code/func/def/body/entry.id
- /tmp/claude-1000/-home-preland-git-id-development/4c2176b3-5c76-4554-ab6c-d2a0d2ae58c3/scratchpad/src/id_development/idc/compiler/parse/back/tgt/c/emit/prog/test/unit/more/rec/scan/target.id
- /tmp/claude-1000/-home-preland-git-id-development/4c2176b3-5c76-4554-ab6c-d2a0d2ae58c3/scratchpad/src/id_development/idc/compiler/parse/back/tgt/c/emit/prog/head/decl/fwd.id
- /tmp/claude-1000/-home-preland-git-id-development/4c2176b3-5c76-4554-ab6c-d2a0d2ae58c3/scratchpad/src/id_development/idc/compiler/parse/front/parse/decl/func/cases/case/then/more/dispatch.id
- /tmp/claude-1000/-home-preland-git-id-development/4c2176b3-5c76-4554-ab6c-d2a0d2ae58c3/scratchpad/src/id_development/idc/compiler/parse/back/tgt/ll/test/pick.id
