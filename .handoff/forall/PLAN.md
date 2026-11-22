Status: designed, not started. Date: 2026-11-21.
Decisions so far: D-forall-cases = additive, never a core case; D-forall-predicate = EXPR:(LITERAL), function under test required; F1-F9 pending.
Overlap: the forall plan (E0526-E0534) and the stub plan (E0530-E0535) claim overlapping provisional error codes; renumber before either lands.

# Bounded `forall`: implementation plan

**Labels:** [V] means I checked it in the source copy or the docs, [I] means I inferred it.

## 0. What the source already gives
- **Case parse:** [V] `take_cases` (`front/parse/decl/func/cases/collect.id`) loops while the next token is `(`, `given`, `stdin` or `timeout`.
- **Case tables:** [V] each case is a `case` node plus entries in `casenode`, `casefn`, `casestart` and `caseend`. `count_cases` (`shape/cases/more/flag/count.id`) counts `casefn` hits.
- **Consumers:** [V] 72 files read `casenode` or `casefn`, including a separate LLVM harness in `back/tgt/ll/test/`.
- **Harness:** [V] one `idtc_case_K` C function per case, run in its own process, with rows in `idtc_where/fn/fidx/case[]` (`test/judge/more/row.id`).
- **Cache key:** [V] `dg_case_hash` hashes the function's component plus every token in `[casestart, caseend)`. An ident naming a function mixes that function in (`keys/case/tok.id`).
- **Lexer:** [V] `0..400` already lexes as `int . . int`, because a float needs a digit after the dot (`numscan.id`), so no lexer change is needed for ranges.
- **Keywords:** [V] `forall` appears in no `.id` file. `in` is used as a variable name 21 times, so `in` (and `len`) must stay contextual idents, not keywords.
- **Error codes:** [V] E0501–E0525 are taken, so the new codes start at E0526, each with a `## E05xx` section in `docs/ERRORS.md`.
- **Expression emitter:** [I] it depends on scope tables (`type_of` resolves a var with `name_type`), so emitting an arbitrary id expression inside the harness is not free.

## 1. Grammar for v1 (predicate form (i))
```
FORALL := 'forall' '(' BIND {',' BIND} ')' ['timeout' N] 'then' PRED ':' '(' LIT ')'
BIND   := 'int'    NAME 'in' INT '..' INT                     (inclusive; INT may be negative)
        | 'int[]'  NAME 'in' INT '..' INT 'len' INT '..' INT  (element range, then length range)
        | 'string' NAME 'in' STR 'len' INT '..' INT           (STR is the alphabet; lane 4)
PRED   := CALL | CALL OP LIT | '(' CALL OP LIT ')'
CALL   := FUT '(' ARG {',' ARG} ')'      ARG := bound NAME | literal
OP     := + - * / % & | ^ << >> == != < <= > >=   (int or float result only; no string +)
```
- **Placement:** a forall line can go anywhere in a function's case run. `FUT` is the function the line sits under. Your sketch, `forall (int k in 0..400) then (job_round5(k) % 5):(0)`, parses as written.
- **Multiple variables:** they are nested in the order written, first variable outermost. The domain size is the product of the per-variable counts. A list's count is `sum(|elements|^L)` over L in the length range.
- **Enumeration order:** ascending, and lists and strings go shortest first, then lexicographic. The first failure found is therefore the smallest counterexample, with no shrinking needed.
- **Excluded in v1** (all E0534): `given`, `stdin`, `traps`, `prints`, `calls`, `[time:…]`, and a forall inside a `given F { … }` block. One `then` per forall.
- **Iteration cap: 1024 tuples** [I].
  - A forall runs in one process under the 2 s case limit, and the harness warns when a case passes in more than half its limit [V].
  - At about 1 ms per call (a heavy string-handling function), 1024 calls take about 1 s, right at that warning line. A typical function at 1–10 µs takes at most 10 ms.
  - 1024 still covers `0..1000`, a 32×32 pair grid, and `int[] in 0..3 len 0..4` (341 tuples).
  - `timeout N` raises the time limit but never the cap.
- **Error codes:**
  - **E0526:** the domain exceeds the cap, e.g. `this forall enumerates 4401 values (int k in 0..4400), more than the 1024 a forall may run; narrow a range or write the values that matter as cases`.
  - **E0527:** an empty or reversed range, or a negative length.
  - **E0528:** a binder type that isn't `int`, `int[]` or `string`, or that doesn't match the FUT parameter it is passed to.
  - **E0529:** the predicate doesn't call the function under test.
  - **E0530:** a predicate outside the `PRED` grammar, which includes a void FUT.
  - **E0531:** a name the forall doesn't bind, a binder that is never used, or a binder that shadows a function or export.
  - **E0532:** a vacuous predicate.
  - **E0533:** a domain that is just a case.
  - **E0534:** a clause a forall can't have.
  - **E0502:** a duplicate forall reuses the existing code.

## 2. The three new lints, as compile errors (fork F2)
- **Mentions the function under test (E0529):** checked structurally. The CALL head must be FUT, and every binder must reach FUT's arguments (E0531).
- **Constant or echo predicate is vacuous (E0532):**
  - Constant: `OP LIT` makes the result independent of the call (`*0`, `&0`, `%1`, `%-1`, `|-1`, `<<64`), or FUT's return clause is a literal. That is the same test as mutscore's `constant` shape [V], ported into the compiler [I].
  - Echo: can't be expressed in v1, because the right-hand side is a literal and never a binder. The doc should say so.
- **Too small (E0533):** every binder needs at least 2 values (otherwise write the single value as a literal), and the whole domain needs at least 4 (otherwise write the cases out).

## 3. Counterexample output [I], printed with the existing literal printers (`idtc_show_double` and the rest)
```
job.id:4: forall failed at k=3 (tuple 4 of 401): job_round5(3) then (job_round5(3) % 5) = 3, expected 0
job.id:4: as a case: (3):(3)      // job_round5(3) returns 3 now; fix the function or this value
```
- **Bare `then f(k):(LIT)`:** the pasteable line is `(3):(LIT)`, which is exact.
- **Trap:** the pasteable line is `(0):() then traps:("division by zero")`.
- **Timeout:** the report names the last tuple started, read from a shared progress word [I].
- Pasting the observed value can't hide the bug: the forall stays red, and the pasted case goes red once the function is fixed.

## 4. Cache key and harness
- **Storage:** separate tables (`forallnode`, `forallfn`, `forallstart`, `forallend`) instead of case nodes (fork F6). Then the two-case floor, the core-case ranking, duplicate scanning and the LLVM harness never see a forall, so none of the 72 consumer files changes.
- **One process per forall:** forall j becomes harness row `IDTC_N + j`. It gets the owner's `idtc_fidx`, so it runs callee-first, and a failure marks the owner failed and its callers `not run` (fork F7).
- **Inside the process:** nested C `for` loops, a typed `idtc_got` built the way `emit_ret_call` builds it, the operator applied in C, and on the first mismatch it prints and returns 3. It writes zero counts, since no claims are allowed.
- **Reach-based cache:** the key is `dg_case_hash` over `[forallstart, forallend)` plus FUT's component, so editing a bound, the operator or the literal reruns it. A binder named like a function only over-invalidates. Every domain token is a literal, so no constant reach is needed.
- **`then`:** the predicate *is* the forall's `then`. No other `then` forms are allowed in v1.
- **`given`: recommend no** (fork F4).
  - One process means a setup would run once and state would leak across tuples.
  - Re-running it per tuple multiplies the cost.
  - forall is meant for pure functions.
  - So: a static E0534 when FUT reads an export it doesn't declare, reusing the reach walk in `shape/cases/given/read/reach` [I]. Even without that check, the runtime trap `read of an uninitialised export` [V] fails loudly.
- **`--emit-c`:** must stay byte-identical, as for `calls` [V].
- **LLVM:** foralls run only in the C harness [I] (fork F9).

## 5. Lanes, in order
Every lane:
- runs `idc/tools/mapgen.sh`, because `run.sh` fails when `MAP.md` is stale [V];
- initialises its new exported tables on every fixture path, not only in `main` (memory note `parse-lanes-run-regen`);
- uses no idstd env or text helpers;
- lands one commit with `idc/tools/regen_bootstrap.sh` run step by step (`stages`, `lex`, `emit`, `compare`), then `--check`.

The compiler and idstd may use `forall` only in a commit after stage 0 contains L3 (memory notes `idstd-needs-stage0` and HACKING "bootstrap rule" [V]).

| Lane | What it does | Touches | Proof | Size [I] |
|---|---|---|---|---|
| **L1** | Parse and record a forall, run nothing. `forall` becomes a keyword. Syntax errors only, through the existing parse diagnostics. Draft the TESTS.md section, marked "parsed, not yet run". | `lex/chars/classify/ident_kw.id`; `collect.id`'s loop condition; new `front/parse/decl/func/cases/forall/` | A tests_feature.sh check: a function with 1 case plus a forall still gets E0501, and with 2 cases plus a forall the build stays green with an unchanged `IDC_CASE_STATS` count. `--emit-c` diffs identical with and without the line, under `IDC_BUDGET=10 timeout 14 idc/bin/idc FIXTURE`. | ~150 lines plus cases |
| **L2** | Static checks E0526–E0534, plus E0502 for a duplicate forall. One ERRORS.md section per code. One `idc/tests/invalid/forall_*.id` per code, using `// EXPECT: … [E05xx]` [V]. | new `mid/names/limits/shape/cases/forall/` | `idc/tests/invalid.sh` | ~300 |
| **L3** | Harness for int domains: rows, the loop emitter, keys, counterexample printing. Check how the driver lines keys up with rows [I]. | new `back/tgt/c/emit/prog/test/forall/`; `judge/more/row.id` and `IDTC_N`; `keys/case/word.id` and `hash.id` (generalise to a start/end pair) | tests_feature.sh: the sketch passes; a mutant (`% 5` changed to `% 4`) prints a counterexample. `idc/tests/cache.sh`: editing a bound reruns 1 forall, an unrelated edit reruns 0. | ~400, the largest |
| **L4** | List and string domains: an odometer that builds an id list each tuple, and strings from the alphabet string. | `forall/` domain files | tests_feature.sh list and string examples, plus a cap case | ~200 |
| **L5** | Tooling, then adoption. mutscore lint emits a `forall` row that is never ranked as a core case. statusgen and casework stop counting forall lines as cases [I: not checked]. Finish TESTS.md. The first real foralls go in a separate commit after this lane. | `idc/tools/mutscore/src/job/out/lint/`, `idc/tools/statusgen`, `idc/tools/casework.sh` | `mutscore lint` on a fixture; the run.sh mutscore section | ~150 |

## 6. Risks to the 15-second loop
- **Regen takes about 45 s per lane.** It is resumable by step, and each step is under a minute [V]. Mitigation: edit-loop builds use `IDC_BUDGET=10 timeout 14` (exit 75 means re-run the same command), and the regen happens only at landing.
- **Parse is already 8–12 s on `compiler/parse`, mostly linear strcmp name lookups** [V, memory note `fifteen-second-rule`]. Mitigation: do the FUT and binder lookups through the existing hash maps (`dg_fk`/`dg_fv`, `hash_map_get`), never a linear scan, and keep the `forall` test in the `take_cases` loop to one keyword comparison.
- **Harness time:** the cap keeps one forall under about 1 s, and the cache skips it unless FUT's component changed. A forall on a hot compiler function reruns on every edit of it, so advise keeping foralls off frequently edited parse functions. The `IDC_CASE_STATS` slow-case list will show them.
- **mutscore:** each mutant rebuild of FUT reruns its forall, adding at most 1 s, well under the 57 s hang threshold.

## 7. Design forks for you to decide
- **F1, predicate surface.**
  - (a) the restricted `CALL [OP LIT]` above; harness-only, no expression emitter needed. **Recommended.**
  - (b) any id expression over the binders, compiled into a synthesized harness-only function; more general, but it touches scope tables, fingerprints, limits and the duplicate rule.
- **F2, how the new checks are enforced.**
  - (a) compile errors; id has no warnings [V]. **Recommended.**
  - (b) mutscore lint shapes only.
- **F3, the cap.**
  - (a) 1024. **Recommended.**
  - (b) 4096, leaning on `timeout`.
  - (c) a per-tree `conf.id` constant.
- **F4, `given`.**
  - (a) no. **Recommended.**
  - (b) a setup re-run before every tuple.
- **F5, range syntax.**
  - (a) `lo..hi`, inclusive. **Recommended.**
  - (b) half-open.
  - (c) `lo to hi`.
- **F6, storage.**
  - (a) separate tables. **Recommended.**
  - (b) case nodes with a flag, which means 72 consumer files to audit.
- **F7, does a forall failure stop callers' cases?**
  - (a) yes. **Recommended.**
  - (b) no.
- **F8, minimum domain size.**
  - (a) each binder at least 2 values and the whole domain at least 4. **Recommended.**
  - (b) the whole domain at least 2.
- **F9, LLVM harness.**
  - (a) C harness only, with a note. **Recommended.**
  - (b) also teach `back/tgt/ll/test`.

Possible future extension, not planned: relational forms between two calls, such as `twice(f, xs):(xs)`, would widen `PRED` and the right-hand side; they need a new decision.

## 8. Changes to TESTS.md
- **"The form":** add the forall line to the grammar block. State that it never counts toward the two-case floor or toward the core cases.
- **New section, "Properties over a small domain: `forall`":** grammar, enumeration order, the cap and why, the error table E0526–E0534, counterexample output, why there is no `given`, and that echo can't be expressed.
- **"How it runs":** one process per forall, the cache key over its tokens, callee-first ordering.
- **mutscore lint table:** the `forall` row.
- **"What this does not do":** exhaustive over the declared domain only; it proves nothing outside it.
- **Elsewhere:** E0501's ERRORS.md section says a forall doesn't count, and SPEC.md gets the grammar.

### Critical files for implementation
- /tmp/claude-1000/-home-preland-git-id-development/4c2176b3-5c76-4554-ab6c-d2a0d2ae58c3/scratchpad/src/id_development/idc/compiler/parse/front/parse/decl/func/cases/collect.id
- /tmp/claude-1000/-home-preland-git-id-development/4c2176b3-5c76-4554-ab6c-d2a0d2ae58c3/scratchpad/src/id_development/idc/compiler/parse/back/tgt/c/emit/prog/test/judge/more/row.id
- /tmp/claude-1000/-home-preland-git-id-development/4c2176b3-5c76-4554-ab6c-d2a0d2ae58c3/scratchpad/src/id_development/idc/compiler/parse/mid/form/unique/dump/digest/keys/case/hash.id
- /tmp/claude-1000/-home-preland-git-id-development/4c2176b3-5c76-4554-ab6c-d2a0d2ae58c3/scratchpad/src/id_development/idc/compiler/lex/chars/classify/ident_kw.id
- /tmp/claude-1000/-home-preland-git-id-development/4c2176b3-5c76-4554-ab6c-d2a0d2ae58c3/scratchpad/src/id_development/idc/tools/mutscore/src/job/out/lint/pick/kind.id
