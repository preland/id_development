# Build budget: a build that pauses and continues

> **Status: describes what is built.** `IDC_BUDGET` is read by `bin/idc`; a
> build that reaches its budget exits 75 and the same command continues it.

`IDC_BUDGET=N bin/idc ...` gives one command N seconds. When they are gone the
build pauses: it prints one line saying what is done and what is next, and
exits 75. The same command run again continues from there. Exit 0 and exit 1
mean what they always have.

    IDC_BUDGET=10 bin/idc demos/hello -o /tmp/hello    # exit 75: run it again
    IDC_BUDGET=10 bin/idc demos/hello -o /tmp/hello    # ... until 0 or 1

Without `IDC_BUDGET` nothing here applies and a build runs to its end.

## The 15-second rule

Use `IDC_BUDGET=10` to keep every command under 15 seconds. The budget is when
the build stops starting work, not when it exits: a step already running (a
link is the longest, about 4 s for the compiler) is allowed to finish, and
recording what passed takes about a second.

The first run on a cold cache can overshoot the budget (13 to 14 s was seen
with a budget of 4 or 10): the bootstrap's C compile, like a link, cannot be
interrupted. When two stage builds run in parallel, a pause may print one line
per nested build rather than one line.

## What survives a pause

| Step | How it survives |
| --- | --- |
| Front end (lex and parse) | Runs as a job of its own under `.idc-cache/fe/.job-KEY`. The next run attaches to it. |
| Unit compiles | A compile in flight at the pause finishes on its own and puts its object in the unit cache. |
| Linked test runner | Kept by content with the list of cases it was built to run, and reused while the cases to run only shrink. |
| Test cases | Run as a job of their own under `.idc-cache/cases/.job-KEY`, at low priority. Each pass is written the moment it happens and recorded at every pause. |
| Compiler stages, tools, library pre-check | They are builds too; they share the one deadline and pass their 75 up. |

The jobs keep working between commands, so the wall time of a paused build is
close to that of an unpaused one. They end by themselves; nothing has to be
cleaned up. A job whose processes died (the machine stopped) is cleared on the
next run, keeping the passes it had, and the run after that starts what is left.

## What a pause never does

- It never reports success. A paused build has not passed; only exit 0 has.
- It never hides a failure. A failing case ends the build with exit 1 and its
  message, as without a budget. Under a budget the failure is reported from the
  shards directly, without the single-process rerun, so cases that call the
  failed function may be listed as failed or passed where the rerun would say
  "not run".

## Measured (12 cores, 2026-11-12)

| Edit | Commands | Wall time |
| --- | --- | --- |
| Compiler source, same output | 3 | 25 s |
| Compiler source, different output (reruns the library's 16,016 cases) | 10 | 1 min 48 s |

Before the budget existed the second row could not finish in 15-second
commands at all: each attempt was killed with nothing kept.

A build killed by SIGTERM or SIGINT (a `timeout`) while its cases run keeps the
cases that had already passed in the wave in flight; the next run skips them.
SIGKILL keeps nothing of that wave.
