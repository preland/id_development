# Error codes

> **Status: describes current practice.** Every code below is emitted by the
> tree, and `idc/tests/diagnostics.sh` fails when a code has no section here,
> when a section's examples do not behave as written, or when a section's code
> is not emitted. Retired codes are listed at the end and are never reused.

Every diagnostic that has moved to the diagnostic record (`docs/DIAGNOSTICS.md`)
carries a stable code in square brackets, after its severity in the human form and
at the end of its first line in the plain one:

```
error[E0501]: function 'add' has 0 test case(s); --require-tests needs at least 2 (see docs/TESTS.md)
  --> add.id:1:1
  in add
```

That is the human form, the default on a terminal; `in add` is the function the diagnostic is in.
`--diagnostics=plain`, the default when stderr is piped, keeps
the one-line head `FILE:LINE: error: MESSAGE [CODE]`:

```
add.id:1: error: function 'add' has 0 test case(s); --require-tests needs at least 2 (see docs/TESTS.md) [E0501]
```

`idc --explain E0501` prints the section of this file headed `## E0501`: what
the error means, why the rule exists, and a program that breaks it beside one
that does not. The same text is what a person or an agent reads when a
diagnostic's one-line `why` is not enough.

How the examples are used: `tests/diagnostics.sh` builds every `id` block under
an `Incorrect:` label and requires its code in the output, and builds every one
under `Correct:` and requires success. A block written ```` ```id ```` is built
with `--allow-untested` (the two-case rule is not what it is about);
```` ```id tests ```` is built with every rule, test cases included; ```` ```text ````
is for what a single file cannot show (a directory tree, a `conf.id`) and is not
built. A code is only ever added to the compiler together with its section here.

Codes are grouped by what broke: `E01xx` syntax, `E02xx` the size limits, `E03xx`
names and scope, `E04xx` uniqueness, `E05xx` test cases, `E06xx` types, `E07xx`
the project tree, `E08xx` pure functions.

## E0101 expected one token, found another

The parser needed a particular token to finish what it was reading and met a
different one. The token it names is almost never where the mistake is: a
missing `;`, `)` or `}` is noticed one token late, so look at the line before.

A syntax error is followed by diagnostics that are only its echo: the parser skips
tokens to recover, and the later stages read what is left (`int x 5;` also gives
`unexpected token ';'` and `undefined variable ';'`). They are not hidden. Each
says `= note: follows from the error at FILE:LINE above` (`"follows"` in the JSON),
and fixing the error above it removes them.

Incorrect:

```id
main(int argc, string[] argv) {
  int x 5;
} return int 0;
```

Correct:

```id
main(int argc, string[] argv) {
  int x = 5;
} return int x;
```

## E0102 unexpected token

An operator stands where an expression or a statement has to start. `id` has
line comments only, so a `/* ... */` block comment is reported here too: it
cannot end a comment before the end of a line, and so can never hide code.

Incorrect:

```id
main(int argc, string[] argv) {
  int x = ;
} return int x;
```

Correct:

```id
main(int argc, string[] argv) {
  int x = 1;
} return int x;
```

Two more spellings are reported here with their own message. A `.` that starts
an expression (`.5`, `.e5`) is not a float literal, which needs a digit before
the point. A `#!` anywhere but the first line of a file is not a comment: only
line 1 may be a shebang, so that `./script.id` can run; move the line to the top
or turn it into a `//` comment.

## E0103 a float literal with an exponent that has no digits

A float's exponent is `e` or `E`, an optional `+` or `-`, and at least one digit.
`1e` and `1e+` name no number. They are not read as `1` followed by a variable
called `e`, which would report an undefined variable for a mistake in a number.

Incorrect:

```id
main(int argc, string[] argv) {
  float x = 1e;
} return int 0;
```

Correct:

```id
main(int argc, string[] argv) {
  float x = 1e5;
  print("" + x);
} return int 0;
```

## E0104 a float literal too large to represent

A `float` is an IEEE-754 binary64 and its largest finite value is about
`1.7976931348623157e308`. A literal that rounds to infinity cannot be written:
`1e999`, or any value at or above `2^1024 - 2^970`, the exact point where
round-to-nearest-even leaves the largest finite value. A literal too small to
represent rounds to zero, as it does in C, and is accepted.

Incorrect:

```id
main(int argc, string[] argv) {
  float x = 1e999;
} return int 0;
```

Correct:

```id
main(int argc, string[] argv) {
  float x = 1.7976931348623157e308;
  print("" + x);
} return int 0;
```

## E0105 an opening bracket is never closed

A `(` or `[` needs its `)` or `]`. The parser does not supply a missing one at
the end of the statement: the diagnostic is at the token where the closing bracket
was expected, and its `related:` line names the line the unclosed bracket opened
on. With several brackets open on one line the fix is the one the parser reports,
the outermost bracket that is still open, so the missing closer goes last, just
before the `;`, `{` or `:` named in `at`.

The same check covers a function's parameter list, a call's arguments, an array
literal, an index, an `if` or `while` condition, a case's `(args):(expected)`
tuples, and an expression in a `conf.id` constant.

Incorrect:

```id
main(int argc, string[] argv) {
  int x = (1 + (2 * 3);
} return int x;
```

Correct:

```id
main(int argc, string[] argv) {
  int x = (1 + (2 * 3));
} return int x;
```

## E0106 a closing bracket nothing opened

A `)` or `]` where an operand belongs closes nothing: the brackets on the statement
do not balance. Either the bracket is one too many, so delete it, or an opening
bracket is missing earlier in the statement.

Incorrect:

```id
main(int argc, string[] argv) {
  int x = (1 + 2));
} return int x;
```

Correct:

```id
main(int argc, string[] argv) {
  int x = (1 + 2);
} return int x;
```

## E0107 an integer literal that does not fit 64 bits

A `word` is 64 bits, so the largest integer literal is `18446744073709551615`,
which is also `0xffffffffffffffff`. A literal with one more bit used to wrap
around without a message and store a different number than the one written, so
it is refused where it is written. The same limit holds for a hex literal of
more than 16 significant digits and a binary literal of more than 64. Leading
zeros do not count.

Incorrect:

```id
main(int argc, string[] argv) {
  word huge = 18446744073709551616;
  print(huge);
} return int 0;
```

Correct:

```id
main(int argc, string[] argv) {
  word huge = 18446744073709551615;
  print(huge);
} return int 0;
```

## E0108 a string escape \x without two hex digits

In a string literal `\xHH` is the one byte whose value is the two hex digits
`HH`: `"\x1b"` is ESC and `"\x41"` is `A`. It is exactly two digits on every
target, so `"\x01aaaa"` is a `\x01` followed by four ordinary `a` characters;
C's own rule reads as many digits as follow, and the compiler writes the literal
so that rule never applies. A `\x` with fewer than two hex digits after it names
no byte, and is refused where it is written. `\x00` is the NUL byte and is
refused for the reason `\0` is (docs/SPEC.md, section 4).

Incorrect:

```id
main(int argc, string[] argv) {
  string s = "a\x4";
  print(s);
} return int 0;
```

Correct:

```id
main(int argc, string[] argv) {
  string s = "a\x04";
  print(s);
} return int 0;
```

## E0109 a break outside a loop

`break` leaves the innermost enclosing `while`. With no `while` around it there
is nothing to leave, so the parser refuses it at the keyword. Delete the `break`,
or move it into the body of the loop it should leave.

Incorrect:

```id
main(int argc, string[] argv) {
  break;
} return int 0;
```

Correct:

```id
main(int argc, string[] argv) {
  int i = 0;
  while(i < 3) {
    i = i + 1;
    break;
  }
} return int i;
```

## E0110 a break whose innermost loop is a loop

A `loop` has no exit: it ends only when a never function it calls ends the
process. A `break` whose innermost enclosing loop is the `loop` would give it
one, so the parser refuses it at the keyword. A `break` inside a `while` that is
itself inside the `loop` still leaves that `while`, and is allowed. Write the
loop as a `while` if it should stop.

Incorrect:

```id
spin() {
  loop {
    print("once");
    break;
  }
} never;
```

Correct:

```id
spin(int[] laps) {
  loop {
    while(laps[0] < 5) {
      laps[0] = laps[0] + 1;
      break;
    }
    print("lap " + laps[0]);
  }
} never;
```

## E0111 a never function can reach its end

A function written `} never;` has no return value and no implied ending, so its
last statement must be one control cannot pass: a `loop`, or a call to another
never function. End the body with one of those, or write `} return void;` if
the function should come back.

Incorrect:

```id
stop() {
  print("done");
} never;
```

Correct:

```id
stop() {
  print("done");
  loop {
    print("idle");
  }
} never;
```

## E0112 statements after a loop or a never call can never run

A `loop` has no exit and a never function does not come back, so whatever
follows one in the same block can never run. A `loop`, and a call to a never
function, must be the last statement of its block. Delete the statements after
it or move them before it; if they must run, the loop should be a `while` with a
condition that ends it.

Incorrect:

```id
main(int argc, string[] argv) {
  if(argc > 0) {
    loop {
      print("tick");
    }
    print("after");
  }
} return int 0;
```

Correct:

```id
main(int argc, string[] argv) {
  if(argc > 0) {
    print("after");
    loop {
      print("tick");
    }
  }
} return int 0;
```

## E0113 a function that cannot reach its end is not declared never

A function whose last top-level statement is a `loop` or a call to a never
function never reaches its return clause, and a caller reading `} return ...;`
would expect the call to come back. End it with `} never;` in place of the
return clause. This holds for `main` as well: a `main` that ends in a `loop` or
a never call is written `} never;`, and the entry wrapper on each target
supplies the exit status it never returns.

Incorrect:

```id
hold() {
  loop {
    print("idle");
  }
} return void;
```

Correct:

```id
hold() {
  loop {
    print("idle");
  }
} never;
```

## E0114 a never function has a return

A never function never goes back to its caller, so an early `return` in it
would end a call that is declared never to end. Delete the `return`, or end the
function with `} return void;` if it should come back.

Incorrect:

```id
serve(int n) {
  if(n < 0) {
    return;
  }
  loop {
    print("tick");
  }
} never;
```

Correct:

```id
serve(int n) {
  if(n < 0) {
    fail("serve needs a non-negative n");
  }
  loop {
    print("tick");
  }
} never;
```

## E0201 a block performs more than three actions

A block holds at most three actions: each statement, `if`, `else` and `while`
counts as one, and `return` is free. A function that needs more continues into
a `chain`, which restates the parameters and starts a new block, or splits
into two functions. The limit keeps every block short enough to read at a
glance and to test. The `why` line lists every statement of the offending
block with its cost and marks the one that crossed the limit. A `for` is one
action in the block that holds it: its counter declaration and its step cost
nothing, and its body is a block of its own, counted without the step.

Incorrect:

```id
main(int argc, string[] argv) {
  int a = 1;
  int b = 2;
  int c = 3;
  int d = 4;
} return int d;
```

Correct:

```id
main(int argc, string[] argv) {
  int a = 1;
  int b = 2;
  int c = 3;
} chain (int argc, string[] argv) {
  int d = a + b + c;
} return int d;
```

## E0202 code is nested more than two levels deep

An `if` or `while` inside another is level two; a third inside those is
rejected. Move the innermost block into its own function: it gets its own two
levels of nesting and its own test cases.

Incorrect:

```id
main(int argc, string[] argv) {
  int i = 0;
  while(i < 2) {
    if(i == 1) {
      while(i < 3) {
        i = i + 1;
      }
    }
    i = i + 1;
  }
} return int i;
```

Correct:

```id
settle(int i) {
  while(i < 3) {
    i = i + 1;
  }
} return int i;

main(int argc, string[] argv) {
  int i = 0;
  while(i < 2) {
    if(i == 1) {
      i = settle(i);
    }
    i = i + 1;
  }
} return int i;
```

## E0203 too many functions in one file

A file holds at most three functions, so the tree and not the file carries the
structure. A function and its `chain` segments count as one. Move the extra
functions into a new file in the same directory, named for what they do.

Incorrect:

```id
one(int x) {
  int y = x * 2 + 1;
} return int y;

two(int x) {
  int y = x / 2 + 1;
} return int y;

three(int x) {
  int y = x % 3 + 1;
} return int y;

main(int argc, string[] argv) {
  int a = one(argc);
} return int a;
```

Correct:

```id
one(int x) {
  int y = x * 2 + 1;
} return int y;

two(int x) {
  int y = x / 2 + 1;
} return int y;

main(int argc, string[] argv) {
  int a = one(argc);
} return int a;
```

## E0204 a chain follows a segment that had room

A `chain` may only follow a segment of exactly 3 actions, not fewer. A segment
that still had room should have kept writing: there is one way to continue a
function, not two. The fix is to move the chain's first statement up into the
short segment until it has 3 actions. If that statement is an `if`/`else` (2
actions) and only one slot is free, pad the segment with `blank`, which is
accepted only in that case. A `for` counts as one action (E0201), so a segment
that ends in a `for` is shorter than its source lines suggest.

Incorrect:

```id
main(int argc, string[] argv) {
  int a = 1;
  int b = 2;
} chain (int argc, string[] argv) {
  int c = a + b;
} return int c;
```

Correct:

```id
main(int argc, string[] argv) {
  int a = 1;
  int b = 2;
  int c = a + b;
} return int c;
```

## E0205 a call nested two levels deep in an argument

An argument may hold one level of call: `f(g(x))` is fine, `f(g(h(x)))` is not
(docs/SPEC.md, section 7.1). Each line then shows one step of what is computed,
and a reader never has to unpick a chain of calls to see what runs first. The
argument position in the message counts from 1. Name
the inner call's result on its own line and pass the name.

Incorrect:

```id
inc(int n) {
  int m = n * 2 + 1;
} return int m;

main(int argc, string[] argv) {
  int r = inc(inc(inc(1)));
} return int r;
```

Correct:

```id
inc(int n) {
  int m = n * 2 + 1;
} return int m;

main(int argc, string[] argv) {
  int a = inc(1);
  int b = inc(a);
  int r = inc(b);
} return int r;
```

## E0206 a return clause that is not a name or a literal

A return clause is a name or a literal: `} return int total;` or `} return int 0;`.
An expression or a call there hides the last thing the function computes after the
closing brace, where nobody looks for work. The message says what the clause is,
an expression, a call or a list literal. Compute the value in the body, give it a
name, and return the name.

Incorrect:

```id
main(int argc, string[] argv) {
  int a = argc;
} return int a + 1;
```

Correct:

```id
main(int argc, string[] argv) {
  int a = argc + 1;
} return int a;
```

## E0301 undefined variable

The name is not declared anywhere in the program. A variable exists from its
declaration to the end of the block that declares it; a parameter is a variable
of its function. Check the spelling first: a typo is the usual cause.

Incorrect:

```id
main(int argc, string[] argv) {
  print(total);
} return int 0;
```

Correct:

```id
main(int argc, string[] argv) {
  int total = 3;
  print(total);
} return int 0;
```

## E0302 variable declared twice in one function

A name means one variable inside a function. Declaring it again would make every
later use ambiguous; assign to the first instead.

Incorrect:

```id
main(int argc, string[] argv) {
  int n = 1;
  int n = 2;
} return int n;
```

Correct:

```id
main(int argc, string[] argv) {
  int n = 1;
  n = 2;
} return int n;
```

## E0303 one name, two types

A name keeps one type across the whole program, so one name always means one
kind of value wherever a reader meets it. Two functions may each have a local
called `total`, but only if both are `int`.

The whole program is one scope: its own tree and every tree it imports. The
standard library is in it too. A name the library also declares has the
library's type, so a variable of yours named like one of the library's and
typed differently is reported at your declaration, with the library's as the
related location. The library's declaration cannot change with your program;
rename yours. A build that loads only the functions it reaches reports the same
pair as one that loads the whole library, because the library's index records
every variable it declares and its type.

```text
app.id:3: error: variable 'n' is declared string here but int in the standard library [E0303]
  at: n
  why: a name must keep one type across the whole program, the standard library included, so that one name always means one kind of value wherever it appears
  help: rename this variable so that it differs from the library's; the library's declaration is the one that cannot change
  related: idstd/core/num.id:12: note: the standard library's declaration, which is int
```

Incorrect:

```id
first(int a) {
  int total = a * 2 + 1;
} return int total;

second(int a) {
  string total = "a" + a + "!";
} return string total;

main(int argc, string[] argv) {
  int x = first(argc);
  string y = second(argc);
} return int 0;
```

Correct:

```id
first(int a) {
  int total = a * 2 + 1;
} return int total;

second(int a) {
  string text = "a" + a + "!";
} return string text;

main(int argc, string[] argv) {
  int x = first(argc);
  string y = second(argc);
} return int 0;
```

## E0304 no such function

A call names a function the program defines, a builtin, or a function of the
standard library; nothing by this name is any of them. A typo is the usual cause.
A standard-library function is only found when idstd is (`--std DIR`, or
`$IDSTD_HOME`); `idstd/NAMES.md` lists what it has. The help line opens with up to
three nearest names (edit distance, shared prefix, shared words), drawn from the
program, the builtins and the library, before the full builtin list.

Incorrect:

```id
main(int argc, string[] argv) {
  int n = lenn("abc");
} return int n;
```

Correct:

```id
main(int argc, string[] argv) {
  int n = len("abc");
} return int n;
```

## E0305 a variable belongs to another function

A variable is private to the function that declares it. To share one, the
declaring function exports it (`export TYPE NAME = ...;`) and the reader says so
with `(import NAME)`; or the value is passed as an argument.

Incorrect:

```id
setup() {
  int level = 3;
} return void;

main(int argc, string[] argv) {
  setup();
  print(level);
} return int 0;
```

Correct:

```id
setup() {
  export int level = 3;
} return void;

main(int argc, string[] argv) {
  setup();
  int l = (import level);
  print(l);
} return int 0;
```

## E0306 calling a variable

A call runs a function by its name. A variable holds a value, and only a variable
of a function type (`func(...) return T`) can be called.

Incorrect:

```id
main(int argc, string[] argv) {
  int thing = 1;
  int r = thing();
} return int r;
```

Correct:

```id
main(int argc, string[] argv) {
  int thing = 1;
  int r = thing + 1;
} return int r;
```

## E0307 variable used outside its scope

A variable exists from its declaration to the end of the block that declares it.
A use before the declaration, or after the block has closed, is rejected where
it is written.

The counter a `for` declares in its header is the same kind of variable: it
exists only inside the loop, so reading it after the loop is rejected with the
fix named. Write the loop as a `while` with the counter declared before it when
the value is needed afterwards.

Incorrect:

```id
main(int argc, string[] argv) {
  int total = 0;
  for (int i = 0; i < 3; i = i + 1) {
    total = total + i;
  }
  total = total + i;
} return int total;
```

Incorrect:

```id
main(int argc, string[] argv) {
  print(n);
  int n = 1;
} return int 0;
```

Correct:

```id
main(int argc, string[] argv) {
  int n = 1;
  print(n);
} return int 0;
```

## E0308 a variable named like a function

A function and a variable cannot share a name, because a call and a read of the
name would look alike. Rename the variable.

Incorrect:

```id
size(int x) {
  int y = x * 2 + 1;
} return int y;

main(int argc, string[] argv) {
  int size = 3;
} return int size;
```

Correct:

```id
size(int x) {
  int y = x * 2 + 1;
} return int y;

main(int argc, string[] argv) {
  int width = 3;
} return int width;
```

## E0309 a local named like an exported global

An exported global is visible to the whole program through `import`, so a local of
the same name would hide it from the reader. Read the global with `(import NAME)`
or give the local another name.

Incorrect:

```id
setup() {
  export int level = 3;
} return void;

main(int argc, string[] argv) {
  int level = 1;
} return int level;
```

Correct:

```id
setup() {
  export int level = 3;
} return void;

main(int argc, string[] argv) {
  int depth = 1;
} return int depth;
```

## E0310 a parameter with a generated name

A parameter named for how it was made, not for what it holds, carries that
spelling into every caller that reads it. The spellings are `_v` or
`_v<digits>` (what `--fix` names a call it hoists into a local) and the
`ret_i`, `ret_s`, `ret_li` family of return locals. Rename the parameter to what
it holds, in the signature and at every use in the body. A local with such a
name is not reported: it never leaves its function.

Incorrect:

```id
helper(int asset_at_v) {
  int total = asset_at_v * 2 + 1;
} return int total;

main(int argc, string[] argv) {
  int n = helper(argc);
} return int 0;
```

Correct:

```id
helper(int asset) {
  int total = asset * 2 + 1;
} return int total;

main(int argc, string[] argv) {
  int n = helper(argc);
} return int 0;
```

## E0311 a name with a piece that is not a word

A name is read by people who did not write it. `fb_w` means one thing to its author
and nothing to anyone else; `framebuffer_width` means what it says. Every
identifier the program declares (a function, a parameter, a local, an export, a
conf.id constant, a struct and its fields) is split on `_`, and each piece must be
a word: in `idc/data/words/english.txt` (an English dictionary, one lowercase word
of three or more letters per line: SCOWL size 70), in `idc/data/words/short.txt`
(the one- and two-letter words that are real English: `an`, `by`, `to`), or in
`idc/data/words/allowed.txt` (valid names that are not English: brands and coding
terms such as `utf8`, `json`, `wayland`, `ttf`; a line starting with `#` is a
comment). Every word of allowed.txt sits in a group (the lines up to the next
blank line) that has a `# source: DOCUMENT` line, and the word scan stops with
the line number of any word that does not (`tools/idunits/words/source.id`). Since
2026-12-06 a word may be added only when an ISO/IEC, ITU-T or IEEE standard or an
IETF RFC defines it as the name of an algorithm, protocol or format (its title or
the thing it names, not a passing use or a glossary entry); NIST, ANSI, W3C, ECMA
and consortium papers and drafts do not count. The word is the standard's name
lowercased with hyphens, spaces, dots and slashes removed and digits kept
(`x509`, `sha3`), and a parameter variant such as `sha512` counts only when the
standard names that exact variant. The group header `# source: legacy,
pre-2026-12-06, awaiting review` marks the words listed before the rule that have
no such standard yet; it is closed to new words. `idc/data/words/denied.txt` lists programming abbreviations the
dictionary happens to contain (`str`, `pos`, `len`, `idx`, `tmp`, `ptr`, `msg`,
`min`, `max`, ...): it removes a word from english.txt, so such a piece fails
unless short.txt or allowed.txt names it. The lookup ignores case. A piece with a
digit in it, a one-letter piece and an empty piece (a leading, trailing or
doubled `_`) are never words unless allowed.txt lists them; the one exception is
`x`, `y` and `z`, which are words as one piece of a longer name (`delta_x`,
`point_y`) and not as a whole name. The conf.id constants are checked like every
other export.

File and directory names are checked too, with the same split on `_` and the same
word lists: every source file name (without `.id`) and every directory on the path
from the project root to it. The standard library is not part of the project and
is not checked. A path is also rejected for a filler piece, one listed in
`idc/data/words/filler.txt` (`more`, `rest`, `tail`, `misc`, `extra`, `other`):
these are words, but a directory called `more/` says only that its files were left
over, not what they are. Filler fails for paths only; an identifier may use one.
There is one diagnostic per offending path component, not per file, so a directory
holding many files is reported once. It says whether the name is a file or a
directory, which pieces failed, and the fix: rename it, or add a real term to
allowed.txt; for filler, name what the files in it have in common instead.

The check runs only under `idc PATH --word-scan` (use it with `--check`); an
ordinary build does not read either file. It judges each distinct name once and
ends with one line of totals. The fix is to spell out each piece it names, or, if
the piece is a real term the dictionary does not know, to add it to allowed.txt.

Incorrect:

```text
idc app.id --check --word-scan
fb_w(int fb_h) {
  int fb_a = fb_h * 2;
} return int fb_a;
```

Correct:

```text
idc app.id --check --word-scan
framebuffer_width(int framebuffer_height) {
  int framebuffer_area = framebuffer_height * 2;
} return int framebuffer_area;
```

## E0312 a keyword used as a name

A keyword is a whole word that begins a type, a statement or a clause: `int`,
`float`, `string`, `word`, `void`, `if`, `else`, `while`, `return`, `break`,
`export`, `import`, `chain`, `pure`, `loop`, `never` and the rest. A local, a parameter or a
function spelled as one cannot be told from the syntax it shares the word with,
and before this check it went on to the C backend, where `int int;` is the first
place anyone found out. The keywords that begin a test case (`given`, `then`,
`prints`, `eprints`, `calls`, `stdin`, `timeout`), `func` and `struct` say so in
their own messages.

A keyword as one `_` piece of a longer name is a different word and stays
legal: `int_total` and `while_open` are ordinary names.

`loop` became a keyword with the `loop { }` statement, so a function that was
named `loop` is refused at its declaration and at every call; name it for what
it repeats, as the demos did when theirs became `run_frames`.

Incorrect:

```id
main(int argc, string[] argv) {
  int int = 3;
  print(int);
} return int 0;
```

Correct:

```id
main(int argc, string[] argv) {
  int int_total = 3;
  print(int_total);
} return int 0;
```

## E0313 a bare = used as equality

In a statement `x = y;` stores, and in an expression two operands are compared
with `==`. The grammar used to accept a single `=` between two operands as a
comparison, so `if(a = 1)` compiled as equality although it reads as a store to
anyone who knows C or the statement form. The parser now refuses it and hands the
operator on as `==`, so the rest of the tree is built as meant and nothing else
cascades. The diagnostic carries a machine-applicable edit that spells the `==`;
`idc --fix` makes that rewrite for you.

Incorrect:

```id
main(int argc, string[] argv) {
  int a = argc;
  if(a = 1) {
    print(a);
  }
} return int 0;
```

Correct:

```id
main(int argc, string[] argv) {
  int a = argc;
  if(a == 1) {
    print(a);
  }
} return int 0;
```

## E0401 two functions with one name

A function is called by its name alone, so a name can mean only one function.
Rename one; if the two do the same thing, keep one and call it from both places.

Incorrect:

```id
twice(int x) {
  int y = x * 2 + 1;
} return int y;

twice(int x) {
  int y = x + 3 + x;
} return int y;

main(int argc, string[] argv) {
  int a = twice(argc);
} return int a;
```

Correct:

```id
twice(int x) {
  int y = x * 2 + 1;
} return int y;

thrice(int x) {
  int y = x + 3 + x;
} return int y;

main(int argc, string[] argv) {
  int a = twice(argc);
} return int a;
```

## E0402 two functions with the same signature and logic

Two functions with the same parameter types, return type and logic are one
function written twice, however their parameters and locals are spelled, and
every later fix would have to be made twice. Delete one and call the other from
both places, or make them genuinely differ. The diagnostic names both places.

Incorrect:

```id
double_it(int x) {
  int y = x * 2 + 1;
} return int y;

twice(int n) {
  int m = n * 2 + 1;
} return int m;

main(int argc, string[] argv) {
  int a = double_it(argc);
} return int a;
```

Correct:

```id
double_it(int x) {
  int y = x * 2 + 1;
} return int y;

main(int argc, string[] argv) {
  int a = double_it(argc);
} return int a;
```

When the earlier function is in idstd, the compiler only reports it; neither
`idc` nor `idc --fix` deletes anything, so delete the project's copy and call
idstd's. This is the rule working as intended, not a false
positive: a function idstd already has is never written again in a project. If
the project cannot reach idstd's (a freestanding build that does not link the
layer it lives in), report it; the answer is a change to idstd, not a second
copy.

## E0403 a function that only returns a constant

A value that never changes is a constant, and a constant belongs in `conf.id`,
where every reader finds it, not behind a function every caller has to open. The
diagnostic gives the declaration to write and says how to read it.

Incorrect:

```id
limit() {
} return int 10;

main(int argc, string[] argv) {
  int n = limit();
} return int n;
```

Correct:

```text
conf.id:
  int limit = 10;

main.id:
  main(int argc, string[] argv) {
    int n = (import limit);
  } return int n;
```

## E0404 a function with the name of a builtin

Every id function is emitted as `id_<name>`, and the runtime already defines
one for each builtin and runtime helper, so a function called `len` would
replace `len` for every caller in the program, the standard library included.
The build stops at this error rather than reporting what that replacement
breaks. Rename the function; to use the builtin, call it rather than defining
it.

Incorrect:

```id
len(int x) {
  int r = x * 2 + 1;
} return int r;

main(int argc, string[] argv) {
  int a = len(argc);
} return int a;
```

Correct:

```id
odd_above(int x) {
  int r = x * 2 + 1;
} return int r;

main(int argc, string[] argv) {
  int a = odd_above(argc);
} return int a;
```

## E0405 functions that differ only in an imported value

Two functions that differ only in which imported global they read are one
function written twice; the value is the only thing that varies, so it belongs in
a parameter.

Incorrect:

```id
use_a(int x) {
  int y = x + (import ia);
  int z = y * 2;
} return int z;

use_b(int x) {
  int y = x + (import ib);
  int z = y * 2;
} return int z;

main(int argc, string[] argv) {
  export int ia = 3;
  export int ib = 4;
  int a = use_a(1);
} chain (int argc, string[] argv) {
  int b = use_b(1);
  print("" + a + " " + b);
} return int 0;
```

Correct:

```id
use(int x, int shift) {
  int y = x + shift;
  int z = y * 2;
} return int z;

main(int argc, string[] argv) {
  int a = use(1, 3);
  int b = use(1, 4);
  print("" + a + " " + b);
} return int 0;
```

## E0406 a function that only forwards to another

A function whose whole body is one call to another function, passing its own
parameters unchanged and in the same order and returning the result, adds a name
to read and a call to follow and says nothing the target does not. The same
holds when the call also fixes some arguments to values of its own: that is an
error unless every fixed argument is an imported conf.id constant. Delete the
forwarder and call the target at every site that called it, writing the fixed
value at the call site; if the value is configuration, name it in conf.id and
import it instead. Test cases the forwarder carried move onto the target. Not
reported: `main`, a `native`, a function read as a
function value somewhere in the program (it may exist to adapt to a `func(...)`
type), and a function whose signature differs from its target's, which adapts
rather than forwards.

Incorrect:

```id
callee(int x) {
  int y = x * 2 + 1;
} return int y;

forwarder(int x) {
  int z = callee(x);
} return int z;

main(int argc, string[] argv) {
  int n = forwarder(argc);
} return int 0;
```

Correct:

```id
callee(int x) {
  int y = x * 2 + 1;
} return int y;

main(int argc, string[] argv) {
  int n = callee(argc);
} return int 0;
```

## E0407 functions that differ only in the values of their literals

Two functions with the same signature and the same logic, whose only difference
is the value of a literal (an integer, a word, a float, a string or a
character), are one function written twice. The diagnostic names both places.
Two functions that also agree on every literal are E0402 instead.

What the fix is depends on how much the functions do. When each is more than one
operation on its inputs, the value is the only thing that varies, so it belongs
in a parameter: the help says to keep one function, make each literal that
differs a parameter, and call it from both places.

When each is itself only one operation on its inputs (E0408's shape, with literals allowed: after substituting its locals, one
operator, index, field read or call whose operands are parameters, literals or
`(import NAME)`), a
parameter would only keep a second spelling of that operation. The help then
says to write the expression at each call site of each function and delete both;
a literal that means something is named once as a constant in conf.id, not
passed in.

Incorrect:

```id
add_one(int x) {
  int y = x + 1;
} return int y;

add_two(int x) {
  int y = x + 2;
} return int y;

main(int argc, string[] argv) {
  int a = add_one(argc);
  int b = add_two(argc);
  int c = a + b;
} return int c;
```

Correct:

```id
main(int argc, string[] argv) {
  int a = argc + 1;
  int b = argc + 2;
  int c = a + b;
} return int c;
```

For functions that do more than one operation, the parameter is the fix:

```id
add_by(int x, int step) {
  int y = x + step;
  int z = y * 2;
} return int z;

main(int argc, string[] argv) {
  int a = add_by(argc, 1);
  int b = add_by(argc, 2);
  int c = a + b;
} return int c;
```

## E0408 a function that is one operation on its inputs

A function that is only one operation on its parameters is a second spelling of
that operation: `cell(string[] xs, int i) { string v = xs[i]; } return string v;`
is `xs[i]` under a name every reader has to open to learn it is nothing more.
The call site should write the operation itself. It is the family of E0403 (a
function that only returns a constant), E0406 (a pure forwarder) and E0407.

A function with a body, other than `main` and a native, is reduced by
substituting each local into the expression that uses it. The leaves are
parameters and `(import NAME)`. Every other node is one operation: an operator,
an index or field read, a call to any function or builtin, a list literal. The
function is reported when all of these hold:

- the reduced expression is exactly one operation;
- either no operand is a literal, or the operation is an operator or an index
  (`x * 2`, `xs[0]`: the call is no shorter than the expression, and
  `a + twice(a)` would say less than `a * 3`), or it is a call that reads no
  parameter (`is_reach("conf.id")`, `f((import g))`: a constant spelled as a
  call). A call that pairs a parameter with a literal, such as
  `character_in(c, 48, 57)`, names what the literal means and is not reported;
- its name is not one the runtime provides: a function named for a builtin or a
  runtime routine (the reserved names, and `eprint`) is the freestanding
  implementation of it, as `poke8(word a, word v) { st8(a, v); } return void;`
  is in `idc/runtime`, and generated code calls it by that fixed name, so there
  is no call site to write the expression at;
- it is not an adapter: a function nothing calls by name that leaves at least
  one of its parameters unread. Such a function exists only to be handed over
  as a function value to a slot whose signature it takes on, such as
  `g_step(int dt) { sim_step(); } return void;` for an engine that passes each
  frame's `dt`, and no statement can stand where a function value goes. A
  function value that reads every parameter, such as `pick(int[] xs, int i) {
  int v = xs[i]; } return int v;`, is still reported: pass a function that does
  the work, or write the expression where the value was called.

A function with an `if`, `while` or `chain`, with a local that is unused or used
twice, with an assignment, or with any statement that is no part of the one
expression is never reported. Neither is one with a local that converts, such as
`word aw = a;` or `int x = w;`, since the declared type is the point of it. The
report says VALUE (the function returns the expression) or VOID-CALL (a void
function whose only statement is a call).

A test fixture and a function passed as a value are ordinary functions and are
reported like any other, except an adapter (above). A case writes the expression itself: `then
fs_exists((import path)):(1)`, `then (import table)[(import row)]:(5)`, `given
integer_list_set((import flags), 0, 1)`.

The fix is to write the expression at each call site and delete the function,
moving its cases to a caller that still pins the behaviour. The scan runs after
every other check has passed, so a program with another error reports that
first.

Incorrect:

```id
cell(string[] xs, int i) {
  string v = xs[i];
} return string v;

main(int argc, string[] argv) {
  string a = cell(argv, 0);
} return int 0;
```

Correct:

```id
main(int argc, string[] argv) {
  string a = argv[0];
} return int 0;
```

## E0409 an operation that cannot change its value

An operation whose result is always the value it was given is padding: it looks
like work, hides the real expression from the reader, and leaves the code doing
exactly what it did without it. The cases it is reported for are these, each an
`int` operation (a float `x + 0.0` is left alone, since it turns `-0.0` into
`0.0`):

- `e + 0`, `0 + e` and `e - 0`;
- `e * 1`, `1 * e` and `e / 1`;
- `e * 0` and `0 * e`, a product with a literal zero: it is `0` whatever `e` is, so
  `x + 0 * (y)` never depends on `y`;
- `- (- e)`, a negation of a negation;
- a sum in which a term is added and subtracted again, as `a + b + b - b`: the
  sum is flattened through its `+` and `-` into signed terms, and two terms with
  opposite signs that are the same expression cancel, in whatever order they were
  written (`b + a - b` too). A term that contains a call is never the same as
  another, because a call may have an effect.

`0 - e` and `1 / e` are not reported: they are not `e`. A constant from conf.id
that happens to be 0 or 1 is not a literal, so `x + (import offset)` is not
reported either. A `+` chain that contains a string literal is string
concatenation, not a sum, and is left alone: `"built " + n + 0` appends the digit
`0`, and `"left " + (a - b)` is not one sum with the text. (A chain of strings
with no literal in it, such as `name + 0` for a string `name`, cannot be told
from an `int` sum without types and would be reported.)

It is an error whatever the reason it was written. The usual reason is another
rule: E0408 refuses a function that is one operation on its inputs, and writing
`x + y + 0` makes the function "two operations" without making it anything else.
That is not the fix for E0408 (write the expression at the call site), and a
rule that pushes anyone to write it needs a different fix, which is worth
reporting rather than working round.

The report names the function, the operation and which shape it is. The fix is
to remove the operation.

Incorrect:

```id
main(int argc, string[] argv) {
  int n = argc + 0;
} return int n;
```

Correct:

```id
main(int argc, string[] argv) {
  int n = argc;
} return int n;
```

## E0410 a local that is declared and never read

A local that is declared and then never read is dead weight: every reader has to
find out that nothing uses it. Reading it means appearing as a variable in an
expression after its declaration, up to the end of its function -- a condition,
an argument, the right side of an assignment, an index, the return clause.
A local that is assigned after its declaration (`x = f(y);`) is not reported
either: the assignment is how a call's result is taken and ignored, and the call
is the point. An exported local (`export int
name = ...;`) is read by other functions as `(import name)`, so it is never
reported, and neither is a parameter or a constant from conf.id.

Only a local given an expression that does nothing is reported: operators over
variables, literals and `(import NAME)`. A local given a call, or an index (which
traps when it is out of range), is how a function that returns a value is run for
its effect -- `int r = init_ir();` -- and dropping the declaration would drop the
effect, so it is not reported.

The usual reason for such a local is a rule worked round: `int pad = dt;` added so
that a function has "more than one statement". If a rule made you add it, that
rule needs a different fix -- report it. The fix for the local itself is to remove
the declaration.

Incorrect:

```id
main(int argc, string[] argv) {
  int pad = argc;
  int n = argc + 1;
} return int n;
```

Correct:

```id
main(int argc, string[] argv) {
  int n = argc + 1;
} return int n;
```

## E0501 a function has fewer than two test cases

A function is finished when two cases pass. The cases sit directly under the
function, one per line as `(ARGS):(EXPECTED)`, run on every build, and so
document the function and cannot drift from it (`docs/TESTS.md`). They must
describe two different behaviours, and each must be able to fail if the function
is wrong. The diagnostic offers a skeleton to fill in (`idc --diagnostics=json`
gives it as an edit with placeholders).

A function that reaches an `asm` function with no body for the build host's
triple gets this error too, with a `related:` line naming that asm function and
the overload that makes the function testable
(`asm "<host triple>" NAME(...)`, `docs/ASM.md`); reaching a host-less asm is
not an exemption.

Incorrect:

```id tests
add(int a, int b) {
  int s = a + b + 1;
} return int s;

main(int argc, string[] argv) {
  int c = add(1, 2);
  print(c);
} return int 0;
(1, ["x"]):(0)
(2, ["x", "y"]):(0)
```

Correct:

```id tests
add(int a, int b) {
  int s = a + b + 1;
} return int s;
(1, 2):(4)
(0, 0):(1)

main(int argc, string[] argv) {
  int c = add(1, 2);
  print(c);
} return int 0;
(1, ["x"]):(0)
(2, ["x", "y"]):(0)
```

## E0502 a test case repeats an earlier one

The two-case minimum is a floor on evidence, not on line count, and the cheapest
way to meet it is to write the same case twice. Cases are compared as tokens, so
changing the spacing does not make one different. The diagnostic names the case
it repeats.

Incorrect:

```id tests
add(int a, int b) {
  int s = a + b + 1;
} return int s;
(1, 2):(4)
(1, 2):(4)

main(int argc, string[] argv) {
  int c = add(1, 2);
  print(c);
} return int 0;
(1, ["x"]):(0)
(2, ["x", "y"]):(0)
```

Correct:

```id tests
add(int a, int b) {
  int s = a + b + 1;
} return int s;
(1, 2):(4)
(0, 0):(1)

main(int argc, string[] argv) {
  int c = add(1, 2);
  print(c);
} return int 0;
(1, ["x"]):(0)
(2, ["x", "y"]):(0)
```

## E0503 a case passes the wrong number of arguments

A case calls the function under test with its first tuple, so that tuple holds one
literal per parameter.

Incorrect:

```id tests
add(int a, int b) {
  int s = a + b + 1;
} return int s;
(1):(1)
(0, 0):(1)

main(int argc, string[] argv) {
  int c = add(1, 2);
  print(c);
} return int 0;
(1, ["x"]):(0)
(2, ["x", "y"]):(0)
```

Correct:

```id tests
add(int a, int b) {
  int s = a + b + 1;
} return int s;
(1, 2):(4)
(0, 0):(1)

main(int argc, string[] argv) {
  int c = add(1, 2);
  print(c);
} return int 0;
(1, ["x"]):(0)
(2, ["x", "y"]):(0)
```

## E0504 a case expects more values than the function has parameters

After the call, a case's second tuple lists the parameters' values left to right.
It may stop early, but it cannot name more parameters than the function takes.
This arises for functions that return nothing and leave their result in an
argument, such as a list they fill.

Incorrect:

```id tests
fill(int[] xs) {
  push(xs, 1);
} return void;
([]):([1], 2)
([5]):([5, 1])

main(int argc, string[] argv) {
  int c = argc;
  print(c);
} return int 0;
(1, ["x"]):(0)
(2, ["x", "y"]):(0)
```

Correct:

```id tests
fill(int[] xs) {
  push(xs, 1);
} return void;
([]):([1])
([5]):([5, 1])

main(int argc, string[] argv) {
  int c = argc;
  print(c);
} return int 0;
(1, ["x"]):(0)
(2, ["x", "y"]):(0)
```

## E0505 a case expects the wrong number of return values

A function that returns a value is checked against exactly that one value, so the
expected tuple of its cases holds one literal.

Incorrect:

```id tests
add(int a, int b) {
  int s = a + b + 1;
} return int s;
(1, 2):(3, 4)
(0, 0):(1)

main(int argc, string[] argv) {
  int c = add(1, 2);
  print(c);
} return int 0;
(1, ["x"]):(0)
(2, ["x", "y"]):(0)
```

Correct:

```id tests
add(int a, int b) {
  int s = a + b + 1;
} return int s;
(1, 2):(4)
(0, 0):(1)

main(int argc, string[] argv) {
  int c = add(1, 2);
  print(c);
} return int 0;
(1, ["x"]):(0)
(2, ["x", "y"]):(0)
```

## E0506 a case value that is not a literal

A case is checked before any variable or call exists, so each value in it, argument
or expected, is a number, a string, a list of those, or a struct written as `P(1, 2)`.
An expression such as `1 + 1` is not one. Write the value out, or build it in a
function that a `given` clause names.

Incorrect:

```id
twice(int x) {
  int y = x * 2 + 1;
} return int y;
(1 + 1):(5)
(2):(5)
```

Correct:

```id
twice(int x) {
  int y = x * 2 + 1;
} return int y;
(2):(5)
(3):(7)
```

The same code covers a malformed repeat in a list, `[V; N]` (docs/TESTS.md, "Long
lists in a case"): a count that is not a whole-number literal of at least 1
(`[0; -1]`, `[0; n]`, `[0;]`), a missing `;` (`[0 256]`), more than one value
before the `;` (`[1, 2; 3]`), and a `+` with no list after it (`[1] + 5`).
Write `[0; 256]` for 256 copies of 0, and `[1, 2] + [0; 254]` to join lists.

## E0507 a bound a case may not claim

A counted constraint such as `[time:O(n)]` is checked by counting steps at two input
sizes, and only five growth rates have a counted check: `O(1)`, `O(log n)`, `O(n)`,
`O(n log n)` and `O(n^2)`. Claim the nearest one from the list.

Incorrect:

```id
twice(int x) {
  int y = x * 2 + 1;
} return int y;
(1):(3)[time:O(n^3)]
(2):(5)[time:O(n^3)]
```

Correct:

```id
twice(int x) {
  int y = x * 2 + 1;
} return int y;
(1):(3)[time:O(1)]
(2):(5)[time:O(1)]
```

## E0508 a constraint that is not time or mem

A counted constraint limits either the steps a case takes, `time`, or the memory it
holds, `mem`. Anything else, a name such as `cpu` or a token that is not a name at
all, is refused. Separate two claims with a comma: `[time:O(n), mem:O(1)]`.

Incorrect:

```id
twice(int x) {
  int y = x * 2 + 1;
} return int y;
(1):(3)[cpu:O(1)]
(2):(5)[cpu:O(1)]
```

Correct:

```id
twice(int x) {
  int y = x * 2 + 1;
} return int y;
(1):(3)[time:O(1)]
(2):(5)[time:O(1)]
```

## E0509 a stdin value that is not a string

A case's `stdin` clause is handed to the program as bytes before the call, so its
value is a string literal written in the case.

Incorrect:

```id
grab() {
  string s = read_all();
  int n = len(s);
} return int n;
stdin 5 ():(0)
():(0)
```

Correct:

```id
grab() {
  string s = read_all();
  int n = len(s);
} return int n;
stdin "5" ():(1)
():(0)
```

## E0510 a clause given twice in one case

A case has one `stdin` and one `timeout`. A second clause would have to replace the
first or be ignored, so it is refused. Join two inputs into one string, or keep the
one number of seconds the case needs, or split the case in two.

Incorrect:

```id
grab() {
  string s = read_all();
  int n = len(s);
} return int n;
stdin "a" stdin "b" ():(1)
():(0)
```

Correct:

```id
grab() {
  string s = read_all();
  int n = len(s);
} return int n;
stdin "ab" ():(2)
():(0)
```

## E0511 a timeout that is not a positive number of seconds

`timeout N` gives a case a limit in whole seconds, as in `timeout 90`. Zero, a
negative number or anything that is not an integer literal would leave the case no
time to run.

Incorrect:

```id
grab() {
  string s = read_all();
  int n = len(s);
} return int n;
timeout 0 ():(0)
stdin "ab" ():(2)
```

Correct:

```id
grab() {
  string s = read_all();
  int n = len(s);
} return int n;
timeout 5 ():(0)
stdin "ab" ():(2)
```

## E0512 a timeout before the clauses it must follow

A case reads its clauses in a fixed order: every `given` and `stdin` first, then
`timeout N`, then the argument tuple. Move the limit to sit directly before the `(`
of the arguments.

Incorrect:

```id
setup() {
  int a = 1;
  print(a);
} return void;
grab() {
  string s = read_all();
  int n = len(s);
} return int n;
timeout 5 given setup ():(0)
stdin "ab" ():(2)
```

Correct:

```id
setup() {
  int a = 1;
  print(a);
} return void;
grab() {
  string s = read_all();
  int n = len(s);
} return int n;
given setup timeout 5 ():(0)
stdin "ab" ():(2)
```

## E0513 a timeout with no argument tuple after it

`timeout N` belongs to the case it precedes, and a case begins at its argument tuple,
so a limit with nothing after it limits nothing. Write it before the `(` that opens
the arguments, as in `timeout 90 (1):(2)`.

Incorrect:

```id
grab() {
  string s = read_all();
  int n = len(s);
} return int n;
stdin "ab" ():(2)
():(0)
timeout 5
```

Correct:

```id
grab() {
  string s = read_all();
  int n = len(s);
} return int n;
stdin "ab" timeout 5 ():(2)
():(0)
```

## E0514 a given that names no setup

`given NAME` runs a function before the case, and the harness has nothing to compare its
result with, so the function must exist in the build and return `void`. A name the
program does not define, or a function that returns a value, is not a setup. Name a
`void` function, and make the value-returning function the function under test.

A `given` may also name one of the builtins that write memory, `poke8`, `poke16`,
`poke32` and `poke64`, each argument a word: `given poke32((import addr), 7)`. Any
other builtin is refused with a message naming the fix: `ticks` and `getkey` (their
result is the clock's or the terminal's, so the case could not be cached; pass the
value in as a literal), a builtin that returns a value (`given peek32(...)`: check
it with `then peek32(ARGS):(value)` instead), and the rest (`print`, `push`).

Incorrect:

```id
count(int[] xs) {
  int n = len(xs) + 1;
} return int n;
given count ([1, 2]):(3)
```

Correct:

```id
reset() {
  export int seen = 0;
} return void;
count(int[] xs) {
  int n = len(xs) + 1;
} return int n;
given reset ([1, 2]):(3)
```

## E0515 a given with the wrong number of arguments

A setup is called with the literals written after its name, one for each of its
parameters, as in `given bump(1, 2)`; with no parameters it is `given bump`. The
number written must equal the number declared.

Incorrect:

```id
mk() {
  export int[] buf = [0, 0];
} return void;
bump(int[] b, int k, int v) {
  b[k] = v + 1;
} return void;
use(int[] xs) {
  int a = len(xs);
} return int[] xs;
given mk given bump((import buf), 1) ([0]):([0])
```

Correct:

```id
mk() {
  export int[] buf = [0, 0];
} return void;
bump(int[] b, int k, int v) {
  b[k] = v + 1;
} return void;
use(int[] xs) {
  int a = len(xs);
} return int[] xs;
given mk given bump((import buf), 1, 7) ([0]):([0])
```

## E0516 a function name among a setup's arguments

A setup runs before the case and takes values: a literal, or `(import NAME)` for an
exported variable. A function name is a value only where a function is expected: in
the arguments of the function under test, and for a setup's parameter of a function
type (`func(T) return R`), where the named function must have exactly that
signature. For any other parameter it is refused, which catches a setup's name
written where its export was meant. Write the literal the setup needs.

Incorrect:

```id
mk() {
  export int[] buf = [0, 0];
} return void;
bump(int[] b, int k, int v) {
  b[k] = v + 1;
} return void;
use(int[] xs) {
  int a = len(xs);
} return int[] xs;
given mk given bump(mk, 1, 7) ([0]):([0])
```

Correct:

```id
mk() {
  export int[] buf = [0, 0];
} return void;
bump(int[] b, int k, int v) {
  b[k] = v + 1;
} return void;
use(int[] xs) {
  int a = len(xs);
} return int[] xs;
given mk given bump((import buf), 1, 7) ([0]):([0])
```

Also correct, the parameter is a function type:

```id
triple_it(int x) {
  int y = x * 3 + 1;
} return int y;
run_with(func(int) return int f, int v) {
  export int out = f(v);
} return void;
peek(int k) {
  int r = (import out) + k * 2;
} return int r;
given run_with(triple_it, 7) (0):(22)
given run_with(triple_it, 1) (1):(6)
```

## E0517 a calls clause naming no function

`then calls NAME:(...)` counts the calls the function under test makes to `NAME`, so
`NAME` must be a function the build defines. Check the spelling, or define the function.

Incorrect:

```id
speak(int x) {
  print("hi");
} return int x;
(1):(1) then calls nope:(1)
```

Correct:

```id
shout(int x) {
  print("hi");
} return int x;
speak(int x) {
  int y = shout(x) + 1;
} return int y;
(1):(2) then calls shout:(1)
(2):(3) then calls shout:(2)
```

## E0518 a calls clause naming a function with no id body

`calls` records the calls into a function whose body is id code. A builtin such as
`print`, and a `native` function, have no body for the harness to record into. Check
what they do with `then prints:(TEXT)` or `then eprints:(TEXT)` instead.

Incorrect:

```id
speak(int x) {
  print("hi");
} return int x;
(1):(1) then calls print:("hi")
```

Correct:

```id
speak(int x) {
  print("hi");
} return int x;
(1):(1) then prints:("hi\n")
```

## E0519 a calls clause with the wrong number of arguments

`then calls NAME:(ARGS)` matches the arguments of one call to `NAME`, so it lists one
literal for each parameter `NAME` declares.

Incorrect:

```id
shout(int x) {
  print("hi");
} return int x;
speak(int x) {
  int y = shout(x) + 1;
} return int y;
(1):(2) then calls shout:(1, 2)
```

Correct:

```id
shout(int x) {
  print("hi");
} return int x;
speak(int x) {
  int y = shout(x) + 1;
} return int y;
(1):(2) then calls shout:(1)
(2):(3) then calls shout:(2)
```

## E0520 a given block opened inside another block

`given SETUP {` opens a block that shares one setup among the cases written up to
the line holding only `}`. A second `given SETUP {` inside it would need a nesting
level that cases do not have. Give the one block both setups, as in
`given A given B {`, or close the first block with `}` before opening the second.

Incorrect:

```id
mk() {
  export int[] buf = [0, 0];
} return void;
():() then len((import buf)):(2)
():() then (import buf)[1]:(0)

bump(int[] b, int k) {
  b[k] = b[k] + 1;
} return void;
given mk {
  given mk {
    ((import buf), 0):((import buf)) then (import buf)[0]:(1)
  }
  ((import buf), 1):((import buf)) then (import buf)[1]:(1)
}
```

Correct:

```id
mk() {
  export int[] buf = [0, 0];
} return void;
():() then len((import buf)):(2)
():() then (import buf)[1]:(0)

bump(int[] b, int k) {
  b[k] = b[k] + 1;
} return void;
given mk {
  ((import buf), 0):((import buf)) then (import buf)[0]:(1)
}
given mk {
  ((import buf), 1):((import buf)) then (import buf)[1]:(1)
}
```

## E0521 a given block with no cases

A `given SETUP {` block only shares its setup among the cases written between the
braces, so one with no case changes nothing. Write the cases that need the setup
inside it, or delete the block.

Incorrect:

```id
mk() {
  export int[] buf = [0, 0];
} return void;
():() then len((import buf)):(2)
():() then (import buf)[1]:(0)

bump(int[] b, int k) {
  b[k] = b[k] + 1;
} return void;
given mk {
}
```

Correct:

```id
mk() {
  export int[] buf = [0, 0];
} return void;
():() then len((import buf)):(2)
():() then (import buf)[1]:(0)

bump(int[] b, int k) {
  b[k] = b[k] + 1;
} return void;
given mk {
  ((import buf), 0):((import buf)) then (import buf)[0]:(1)
}
```

## E0522 a given block that is never closed

A `given SETUP {` block applies its setup to every case up to the closing brace,
and the closing brace must be on a line of its own holding only `}`. The next line
that is not a case ended the block first. End the block with a line that is exactly
`}` after its last case.

Incorrect:

```id
mk() {
  export int[] buf = [0, 0];
} return void;
():() then len((import buf)):(2)
():() then (import buf)[1]:(0)

bump(int[] b, int k) {
  b[k] = b[k] + 1;
} return void;
given mk {
  ((import buf), 0):((import buf)) then (import buf)[0]:(1)
  ((import buf), 1):((import buf)) then (import buf)[1]:(1)

main(int argc, string[] argv) {
  int r = 0;
} return int r;
(0, []):(0)
(1, []):(0)
```

Correct:

```id
mk() {
  export int[] buf = [0, 0];
} return void;
():() then len((import buf)):(2)
():() then (import buf)[1]:(0)

bump(int[] b, int k) {
  b[k] = b[k] + 1;
} return void;
given mk {
  ((import buf), 0):((import buf)) then (import buf)[0]:(1)
  ((import buf), 1):((import buf)) then (import buf)[1]:(1)
}

main(int argc, string[] argv) {
  int r = 0;
} return int r;
(0, []):(0)
(1, []):(0)
```

## E0523 a setup repeated on every case

Under `--given-blocks-strict`, a function whose cases all begin with the same first
`given` and none of which is inside a block is refused: a setup repeated on every
case line hides what the cases are testing, which is only their arguments and
expected values. State the setup once: write `given SETUP {` before the first
case, delete `given SETUP ` from each case, and end with a line holding only `}`.
`idc --fix` makes that rewrite. Without the flag nothing is reported. The examples
below are not built by the documentation test, which passes no flags.

Incorrect (built with `--given-blocks-strict`):

```text
bump(int[] b, int k) {
  b[k] = b[k] + 1;
} return void;
given mk ((import buf), 0):((import buf)) then (import buf)[0]:(1)
given mk ((import buf), 1):((import buf)) then (import buf)[1]:(1)
```

Correct:

```text
bump(int[] b, int k) {
  b[k] = b[k] + 1;
} return void;
given mk {
  ((import buf), 0):((import buf)) then (import buf)[0]:(1)
  ((import buf), 1):((import buf)) then (import buf)[1]:(1)
}
```

## E0524 a value stated for a void setup

A `given` may state the value its setup returns, `given SETUP(ARGS) = (VALUE)`, and
the harness compares the setup's result with it. A void setup returns nothing, so
there is nothing to compare. Delete `= (VALUE)` from the `given`, or name a function
that returns the value there.

Incorrect:

```text
fx_set1() {
  export int n = 1;
} return void;
given fx_set1 = (1) ():()
```

## E0525 a setup value stated with the wrong number of values

A setup returns one value, so its `= (...)` states exactly one, as in
`given SETUP(ARGS) = (VALUE)`. Write one value.

Incorrect:

```text
fx_target() {
  int r = 1;
} return int r;
given fx_target = () ():()
```

## E0601 a comparison and a bitwise operator without parentheses

The bitwise operators bind tighter than the comparisons in `id` and looser in C,
so a reader who knows the other table reads the line differently. The rule asks
for the grouping to be written down. The diagnostic's edit is the same line with
the parentheses the current precedence implies.

Incorrect:

```id
main(int argc, string[] argv) {
  int flags = argc;
  int on = 0;
  if(flags & 4 == 4) {
    on = 1;
  }
} return int on;
```

Correct:

```id
main(int argc, string[] argv) {
  int flags = argc;
  int on = 0;
  if((flags & 4) == 4) {
    on = 1;
  }
} return int on;
```

## E0602 the return clause has the wrong type

A function's return clause must have exactly the type the function declares, so
that every caller can rely on what it gets back. Convert the value before
returning it, or change the declared type.

Incorrect:

```id
describe(int n) {
  string s = "n" + n + "!";
} return int s;

main(int argc, string[] argv) {
  int d = describe(argc);
} return int d;
```

Correct:

```id
describe(int n) {
  string s = "n" + n + "!";
} return string s;

main(int argc, string[] argv) {
  string d = describe(argc);
} return int 0;
```

## E0604 cannot compare these two types

`==` and `!=` compare two strings or two numbers, and `<` `<=` `>` `>=` compare
two numbers; `id` has no ordering on strings and no silent conversion between a
string and a number. Convert one side first (`to_int(s)` makes a number of a
string, and `"" + n` a string of a number).

Incorrect:

```id
main(int argc, string[] argv) {
  int hit = 0;
  if(argv[0] == 1) {
    hit = 1;
  }
} return int hit;
```

Correct:

```id
main(int argc, string[] argv) {
  int hit = 0;
  if(argc == 1) {
    hit = 1;
  }
} return int hit;
```

## E0605 a call passes the wrong number of arguments

A call passes exactly the arguments the function declares, in order, so that every
parameter gets a value. The diagnostic's help shows the signature.

Incorrect:

```id
inc(int n) {
  int m = n * 2 + 1;
} return int m;

main(int argc, string[] argv) {
  int r = inc(1, 2);
} return int r;
```

Correct:

```id
inc(int n) {
  int m = n * 2 + 1;
} return int m;

main(int argc, string[] argv) {
  int r = inc(1);
} return int r;
```

## E0606 an argument has the wrong type

An argument must have exactly the type of its parameter; `id` converts nothing
silently. Pass a value of the parameter's type, or convert it first.

Incorrect:

```id
inc(int n) {
  int m = n * 2 + 1;
} return int m;

main(int argc, string[] argv) {
  int r = inc("nope");
} return int r;
```

Correct:

```id
inc(int n) {
  int m = n * 2 + 1;
} return int m;

main(int argc, string[] argv) {
  int r = inc(to_int("1"));
} return int r;
```

## E0607 a constructor's argument is a call

`Point(1, 2)` builds a struct on a line of its own, where the next line can see
what it is. Its arguments are the same: values already named, a literal, a field
read, a list literal or an operation on names. A call in one, whether a function
or a builtin such as `len`, is a second action hiding inside the first, and the
reader of the next line cannot see what the struct was built from. It is the
constructor's own form of the call-nesting rule (docs/SPEC.md, section 7.1), one
step stricter: a function's argument may hold one level of call, a constructor's
may hold none.

A function that exists only to build a struct (`point_new(int x, int y)` that is
only `Point p = Point(x, y);`) is not the fix: it is E0408, one operation on its
inputs. Declare the value first, then build the struct.

Incorrect:

```text
// main.id
main(int argc, string[] argv) {
  Point p = Point(1, len(argv));
} return int 0;

// point.id
struct Point {
  int x;
  int y;
}
```

Correct:

```text
// main.id
main(int argc, string[] argv) {
  int count = len(argv);
  Point p = Point(1, count);
} return int 0;

// point.id
struct Point {
  int x;
  int y;
}
```

## E0608 an integer literal does not fit the int it is stored in

An `int` is 32 bits, from -2147483648 to 2147483647. A literal outside that
range is a `word` (docs/SPEC.md, section 2), and a declaration or an assignment
may narrow a `word` to an `int`, but a literal is the one value whose size is
known on the line: `int big = 3000000000;` would keep only the low 32 bits and
print -1294967296, with nothing to say a number had been dropped. The literal
`-2147483648` is fine, since it is the lowest `int`; `-2147483649` is not. The
same holds where a list holds the int: an element of an `int[]` literal
(`[1, 3000000000]`), an element assignment (`xs[0] = 3000000000`) and
`push(xs, 3000000000)`.

Incorrect:

```id
main(int argc, string[] argv) {
  int big = 3000000000;
  print(big);
} return int 0;
```

Correct:

```id
main(int argc, string[] argv) {
  word big = 3000000000;
  print(big);
} return int 0;
```

## E0609 a value stored in a variable of another type

A variable holds exactly the type it was declared with, and `id` converts nothing
silently, so a declaration or an assignment whose value has another type is
refused. Give the variable the type of the value, or convert the value first.

Incorrect:

```id
main(int argc, string[] argv) {
  int x = "nope";
} return int x;
```

Correct:

```id
main(int argc, string[] argv) {
  int x = to_int("1");
} return int x;
```

## E0610 a value returned from a void function

A function declared `return void` hands nothing back, so an early `return` in its
body takes no value. Write `return;`, or give the function a return type.

Incorrect:

```id
say(int x) {
  return x;
} return void;

main(int argc, string[] argv) {
  say(1);
} return int 0;
```

Correct:

```id
say(int x) {
  return;
} return void;

main(int argc, string[] argv) {
  say(1);
} return int 0;
```

## E0611 a bare return in a function that returns a value

A function with a return type owes its caller a value on every path, so an early
`return;` with nothing after it is refused. Write `return NAME;` or
`return LITERAL;`, or declare the function void.

Incorrect:

```id
pick(int x) {
  return;
} return int x;

main(int argc, string[] argv) {
  int r = pick(1);
} return int r;
```

Correct:

```id
pick(int x) {
  return x;
} return int x;

main(int argc, string[] argv) {
  int r = pick(1);
} return int r;
```

## E0612 a type that names nothing

A declaration, a parameter or a return type must be `int`, `word`, `float`,
`string`, a struct declared in a file of its own, or a list of one of those. A
name that is none of them is reported where it is written, with the structs there
are. Write one of those types, or declare the struct.

Incorrect:

```id
main(int argc, string[] argv) {
  Pnt p = 1;
} return int argc;
```

Correct:

```id
main(int argc, string[] argv) {
  int p = 1;
} return int p;
```

## E0614 a list index that is not an int

An index counts elements, so only an `int` can say which one, in a read or in a
store. A string, a float or a word index is refused rather than converted.

Incorrect:

```id
main(int argc, string[] argv) {
  int[] xs = [1, 2];
  int a = xs["0"];
} return int a;
```

Correct:

```id
main(int argc, string[] argv) {
  int[] xs = [1, 2];
  int a = xs[0];
} return int a;
```

## E0615 a field of something that is not a struct

Only a struct has fields. Reading or assigning `.name` on an `int`, a string or a
list is refused. Use the struct's own field, or `len(list)` for a list's length.

Incorrect:

```id
main(int argc, string[] argv) {
  int n = 3;
  int m = n.x;
} return int m;
```

Correct:

```id
main(int argc, string[] argv) {
  int[] xs = [1, 2];
  int m = len(xs);
} return int m;
```

## E0616 a condition that is not a truth

An `if` or `while` condition must be a number or a comparison. A function value
is an address that is never zero, so testing it always holds; a struct is a bundle
of fields. Call the function and test what it returns, or test one field.

Incorrect:

```id
check(func(int) return int fv) {
  int x = 0;
  if(fv) {
    x = 1;
  }
} return int x;

main(int argc, string[] argv) {
  int r = 0;
} return int r;
```

Correct:

```id
check(func(int) return int fv) {
  int x = 0;
  if(fv(1) > 0) {
    x = 1;
  }
} return int x;

main(int argc, string[] argv) {
  int r = 0;
} return int r;
```

## E0617 a push of the wrong element type

A list holds one element type and `id` converts nothing silently, so pushing a
value of another type is refused. Push a value of the list's element type, or
declare the list with the type you mean to push.

Incorrect:

```id
main(int argc, string[] argv) {
  int[] xs = [];
  push(xs, "a");
} return int argc;
```

Correct:

```id
main(int argc, string[] argv) {
  int[] xs = [];
  push(xs, 1);
} return int argc;
```

## E0618 a struct declared twice

A struct name means one record layout in the whole program. Two declarations of
`Aa`, even with different fields, would give every `Aa(...)` and every `Aa p;` two
meanings. Declare each struct once, in a file of its own, and use that one; if the
second is a different record, give it a name of its own.

Incorrect:

```text
// aa.id
struct Aa {
  int a;
}

// ab.id
struct Aa {
  string b;
}

// main.id
main(int argc, string[] argv) {
} return int 0;
```

Correct:

```text
// aa.id
struct Aa {
  int a;
}

// ab.id
struct Ab {
  string b;
}

// main.id
main(int argc, string[] argv) {
} return int 0;
```

## E0619 a struct named like a function or a builtin

`Point(1, 2)` builds a struct and `point(1, 2)` calls a function. The compiler
tells them apart only by looking the name up, so a struct whose name is also a
function's, or a builtin's such as `len`, would have two meanings at every call.
Rename the struct (or the function).

Incorrect:

```text
// add.id
struct add {
  int a;
}

// fn.id
add(int a, int b) {
  int s = a * b + a;
} return int s;

// main.id
main(int argc, string[] argv) {
} return int 0;
```

Correct:

```text
// sum.id
struct Sum {
  int a;
}

// fn.id
add(int a, int b) {
  int s = a * b + a;
} return int s;

// main.id
main(int argc, string[] argv) {
} return int 0;
```

## E0620 a struct with no fields or more than three

A struct is a record of one to three named fields, the same limit of three every
other part of `id` has. A struct with none holds nothing, so use the value on its
own. A record of seven metrics is two records: group related fields into a second
struct and nest it.

Incorrect:

```text
// nil.id
struct Nil {
}

// main.id
main(int argc, string[] argv) {
} return int 0;
```

Correct:

```text
// nil.id
struct Nil {
  int a;
}

// main.id
main(int argc, string[] argv) {
} return int 0;
```

## E0621 a struct field declared twice

A field is read and written by its name, `p.x`, so two fields of one name in one
struct could not be told apart. Give each field its own name.

Incorrect:

```text
// pair.id
struct Pair {
  int x;
  int x;
}

// main.id
main(int argc, string[] argv) {
} return int 0;
```

Correct:

```text
// pair.id
struct Pair {
  int x;
  int y;
}

// main.id
main(int argc, string[] argv) {
} return int 0;
```

## E0622 a constructor with the wrong number of arguments

`Point(1, 2)` sets every field of the struct it builds, one value for each, in the
order the struct declares them, so the count of values must be the count of fields.

Incorrect:

```text
// main.id
main(int argc, string[] argv) {
  Point p = Point(1);
} return int 0;

// point.id
struct Point {
  int x;
  int y;
}
```

Correct:

```text
// main.id
main(int argc, string[] argv) {
  Point p = Point(1, 2);
} return int 0;

// point.id
struct Point {
  int x;
  int y;
}
```

## E0623 a constructor argument of the wrong type

A constructor stores each argument in the field of its position, and a field holds
only values of its own type. A `word` is not squeezed into an `int` field without a
line that does it: declare a local of the field's type and pass that.

Incorrect:

```text
// main.id
main(int argc, string[] argv) {
  Point p = Point(1, "two");
} return int 0;

// point.id
struct Point {
  int x;
  int y;
}
```

Correct:

```text
// main.id
main(int argc, string[] argv) {
  Point p = Point(1, 2);
} return int 0;

// point.id
struct Point {
  int x;
  int y;
}
```

## E0624 a value stored in a field of another type

`p.x = v;` stores `v` in the field `x`, which holds only values of the type it was
declared with. Store a value of the field's type, or change the field's type in the
struct.

Incorrect:

```text
// main.id
main(int argc, string[] argv) {
  Point p = Point(1, 2);
  p.x = "s";
} return int 0;

// point.id
struct Point {
  int x;
  int y;
}
```

Correct:

```text
// main.id
main(int argc, string[] argv) {
  Point p = Point(1, 2);
  p.x = 3;
} return int 0;

// point.id
struct Point {
  int x;
  int y;
}
```

## E0625 a struct sharing its file

A struct is declared in a file of its own: no function beside it and no second
struct. The declaration is a thing and the functions are what the program does with
it, and `id` files each in a file of its own. Move the function, or the other
struct, to another file.

Incorrect:

```text
// main.id
main(int argc, string[] argv) {
} return int 0;

// point.id
struct Point {
  int x;
  int y;
}

help(int v) {
  int w = v + 1;
} return int w;
(1):(2)
(2):(3)
```

Correct:

```text
// main.id
main(int argc, string[] argv) {
} return int 0;

// point.id
struct Point {
  int x;
  int y;
}

// help.id
help(int v) {
  int w = v + 1;
} return int w;
(1):(2)
(2):(3)
```

## E0626 two structs with the same fields

Two structs with the same field names and types are one struct declared twice, the
same rule two functions with the same body obey. The field names are part of the
identity, so `{x, y}` and `{w, h}` do not collide. Use the first struct, or give the
second a field of another name or type.

Incorrect:

```text
// aa.id
struct Aa {
  int a;
  int b;
}

// bb.id
struct Bb {
  int a;
  int b;
}

// main.id
main(int argc, string[] argv) {
} return int 0;
```

Correct:

```text
// aa.id
struct Aa {
  int a;
  int b;
}

// bb.id
struct Bb {
  int c;
  int d;
}

// main.id
main(int argc, string[] argv) {
} return int 0;
```

## E0627 a struct that contains itself

A struct cannot hold itself, directly or through the structs it holds: the value
would have to exist before it could be made, and `id` has no empty struct to end the
chain. A list of the struct says "any number of these", because a list can be empty.

Incorrect:

```text
// node.id
struct Node {
  Node next;
  int v;
}

// main.id
main(int argc, string[] argv) {
} return int 0;
```

Correct:

```text
// node.id
struct Node {
  Node[] next;
  int v;
}

// main.id
main(int argc, string[] argv) {
} return int 0;
```

## E0628 a field type that cannot be stored

A field is an int, word, float or string, another struct, or a list of any of those.
It is not `void`, not a type nothing declares, and not a function value: those exist
only as a parameter, a local or an export, never inside data that is kept and passed
around.

Incorrect:

```text
// aa.id
struct Aa {
  void v;
}

// main.id
main(int argc, string[] argv) {
} return int 0;
```

Correct:

```text
// aa.id
struct Aa {
  int v;
}

// main.id
main(int argc, string[] argv) {
} return int 0;
```

## E0629 a field the struct does not have

A struct is read and written only through the fields its declaration gives it. The
message lists the fields it has; use one of them, or add the field to the struct.

Incorrect:

```text
// main.id
main(int argc, string[] argv) {
  Point p = Point(1, 2);
  int z = p.z;
} return int 0;

// point.id
struct Point {
  int x;
  int y;
}
```

Correct:

```text
// main.id
main(int argc, string[] argv) {
  Point p = Point(1, 2);
  int z = p.x;
} return int 0;

// point.id
struct Point {
  int x;
  int y;
}
```

## E0630 a struct passed to a builtin

A builtin works on text, numbers and lists, and a struct is none of them. Name the
struct's fields to show or compare it: `print(p.x)`.

Incorrect:

```text
// main.id
main(int argc, string[] argv) {
  Point p = Point(1, 2);
  print(p);
} return int 0;

// point.id
struct Point {
  int x;
  int y;
}
```

Correct:

```text
// main.id
main(int argc, string[] argv) {
  Point p = Point(1, 2);
  print(p.x);
} return int 0;

// point.id
struct Point {
  int x;
  int y;
}
```

## E0631 a test case value that is not the struct required

A parameter of struct type takes, in a test case, the struct written the way it is
built: its name and one value for each field. A number or a string in that place
cannot be the struct.

Incorrect:

```text
// area.id
area(Point p) {
  int a = p.x * p.y;
} return int a;
(5):(1)
(Point(3, 4)):(12)

// main.id
main(int argc, string[] argv) {
} return int 0;

// point.id
struct Point {
  int x;
  int y;
}
```

Correct:

```text
// area.id
area(Point p) {
  int a = p.x * p.y;
} return int a;
(Point(1, 1)):(1)
(Point(3, 4)):(12)

// main.id
main(int argc, string[] argv) {
} return int 0;

// point.id
struct Point {
  int x;
  int y;
}
```

## E0632 a test case struct with the wrong number of fields

A struct in a test case is built like a constructor call, with one value for each
field in order. Give every field a value.

Incorrect:

```text
// area.id
area(Point p) {
  int a = p.x * p.y;
} return int a;
(Point(1)):(1)
(Point(3, 4)):(12)

// main.id
main(int argc, string[] argv) {
} return int 0;

// point.id
struct Point {
  int x;
  int y;
}
```

Correct:

```text
// area.id
area(Point p) {
  int a = p.x * p.y;
} return int a;
(Point(1, 1)):(1)
(Point(3, 4)):(12)

// main.id
main(int argc, string[] argv) {
} return int 0;

// point.id
struct Point {
  int x;
  int y;
}
```

## E0633 a function value passed to a builtin

A builtin is not a function written in id, and what it would do with a function
value is never what was meant: `print` would print an address. Call the function
and pass its result, or pass the value to a function written in id.

Incorrect:

```id
twice(int n) {
  int r = n * 2 + 1;
} return int r;

main(int argc, string[] argv) {
  print(twice);
} return int 0;
```

Correct:

```id
twice(int n) {
  int r = n * 2 + 1;
} return int r;

main(int argc, string[] argv) {
  print(twice(2));
} return int 0;
```

## E0634 a list passed to a builtin that writes text

`print`, `eprint` and `put` write text, and a list has no text form. Write its
elements one at a time inside a `while` loop, or build a string from them.

Incorrect:

```id
main(int argc, string[] argv) {
  int[] xs = [1, 2];
  print(xs);
} return int 0;
```

Correct:

```id
main(int argc, string[] argv) {
  int[] xs = [1, 2];
  print(xs[0]);
} return int 0;
```

## E0635 put given something that is not a string

`put` writes text exactly as given and does not convert. Join the value to `""` to
make it text, or use `print`, which takes any value and ends the line.

Incorrect:

```id
main(int argc, string[] argv) {
  put(5);
} return int 0;
```

Correct:

```id
main(int argc, string[] argv) {
  put("" + 5);
} return int 0;
```

## E0636 a string index that is not an int

`character_code_at(s, i)` reads the character at position `i`, and a position is a
whole number. A string, a float or a word is refused rather than converted.

Incorrect:

```id
main(int argc, string[] argv) {
  string s = "hi";
  int c = character_code_at(s, "no");
} return int 0;
```

Correct:

```id
main(int argc, string[] argv) {
  string s = "hi";
  int c = character_code_at(s, 0);
} return int 0;
```

## E0637 str_of_mem given something that is not an address and a length

`str_of_mem(address, length)` reads `length` bytes at `address`, and both are whole
numbers. Pass the address you were given by `alloc` and the number of bytes.

Incorrect:

```id
main(int argc, string[] argv) {
  string s = str_of_mem("no", 2);
} return int 0;
```

Correct:

```id
main(int argc, string[] argv) {
  int address = alloc(8);
  string s = str_of_mem(address, 0);
} return int 0;
```

## E0638 a builtin on whole numbers given another type

The flat-store and unsigned-word builtins (`poke8`, `float_of_bits` and
their kind) work on whole numbers and unsigned words. Text and floats are
refused rather than converted: convert first.

Incorrect:

```id
main(int argc, string[] argv) {
  float f = float_of_bits("x");
} return int 0;
```

Correct:

```id
main(int argc, string[] argv) {
  float f = float_of_bits(0);
} return int 0;
```

## E0639 bind with nothing to capture

`bind(NAME, value, ...)` makes a function value that already holds the values it is
given. With no value there is nothing to hold, and `NAME` alone is already a
function value.

Incorrect:

```id
add_to(int n, int x) {
  int r = n * 2 + x;
} return int r;

main(int argc, string[] argv) {
  func(int, int) return int f = bind(add_to);
} return int 0;
```

Correct:

```id
add_to(int n, int x) {
  int r = n * 2 + x;
} return int r;

main(int argc, string[] argv) {
  func(int) return int f = bind(add_to, 1);
} return int 0;
```

## E0640 the wrong number of arguments to a builtin

Every builtin takes a fixed number of arguments: `push` two, `input` none,
`character_code_at` two. Write the call with exactly the arguments it takes.

Incorrect:

```id
main(int argc, string[] argv) {
  int c = character_code_at("hi");
} return int 0;
```

Correct:

```id
main(int argc, string[] argv) {
  int c = character_code_at("hi", 0);
} return int 0;
```

## E0641 bytes joined with +

A byte buffer is not joined by `+`: building one up that way would copy it on
every step. Append in place with `bytes_append(dst, src)`, or convert it with
`string_of_bytes` when it really is text.

Incorrect:

```id
main(int argc, string[] argv) {
  bytes a = bytes_new(2);
  bytes b = bytes_new(1);
  bytes c = a + b;
} return int 0;
```

Correct:

```id
main(int argc, string[] argv) {
  bytes a = bytes_new(2);
  bytes b = bytes_new(1);
  bytes_append(a, b);
} return int 0;
```

## E0642 a byte literal outside 0 to 255

A `bytes` buffer holds one byte per element, so each element of a list literal
in a bytes slot is a number from 0 to 255.

Incorrect:

```id
main(int argc, string[] argv) {
  bytes b = [1, 300];
} return int 0;
```

Correct:

```id
main(int argc, string[] argv) {
  bytes b = [1, 255];
} return int 0;
```

## E0643 bytes passed to a builtin that writes text

`print`, `eprint` and `put` write text, and a byte buffer is binary. Print it as
text with `string_of_bytes(b)` (it stops if a byte is 0), or write its elements
one at a time.

Incorrect:

```id
main(int argc, string[] argv) {
  bytes b = bytes_new(1);
  print(b);
} return int 0;
```

Correct:

```id
main(int argc, string[] argv) {
  bytes b = bytes_new(1);
  print(b[0]);
} return int 0;
```

## E0644 an int passed to umul_hi

`umul_hi` multiplies two unsigned 64-bit words and returns the high 64 bits of
the 128-bit product. An `int` has 32 bits and a sign, so it is not accepted
silently: widen it with `uword_of_int`, which zero-extends, or declare the
operand as a `word`.

Incorrect:

```id
main(int argc, string[] argv) {
  word a = 5;
  print("" + umul_hi(a, 3));
} return int 0;
```

Correct:

```id
main(int argc, string[] argv) {
  word a = 5;
  word b = uword_of_int(3);
  print("" + umul_hi(a, b));
} return int 0;
```

## E0645 a float stored into an int list or bytes element

A float stored into an `int[]` or a `bytes` element would silently drop its
fraction, and `id` converts nothing silently. This covers `push(xs, f)` and
`xs[i] = f`, for an `int[]` and for `bytes`. Write the narrowing on a line of
its own: a declaration may narrow, so declare an `int` local from the float and
store that. A `float[]` takes a float as it is.

Incorrect:

```id
main(int argc, string[] argv) {
  int[] xs = [1];
  push(xs, 2.5);
} return int 0;
```

Correct:

```id
main(int argc, string[] argv) {
  int n = 2.5;
  int[] xs = [1];
  push(xs, n);
} return int 0;
```

## E0646 a condition that is an int

Under `--bool-strict` a condition must be a `bool`: an `int` or `word` is not a
truth value, and C's implicit "not zero" is the conversion the flag refuses. Write
the comparison that says what is being tested; the diagnostic's edit is the
condition followed by ` != 0`. Without the flag nothing is reported. The examples
below are not built by the documentation test, which passes no flags.

Incorrect (built with `--bool-strict`):

```text
main(int argc, string[] argv) {
  if(argc) {
    print(argc);
  }
} return int 0;
```

Correct:

```text
main(int argc, string[] argv) {
  if(argc != 0) {
    print(argc);
  }
} return int 0;
```

## E0647 an int declared from a bool

Under `--bool-strict` a comparison or a logical operator yields a `bool`, and a
`bool` does not convert to an `int`, so `int n = a < b;` is refused. Declare the
name `bool`; the diagnostic's edit is `int NAME` replaced by `bool NAME`. The
examples below are not built by the documentation test, which passes no flags.

Incorrect (built with `--bool-strict`):

```text
main(int argc, string[] argv) {
  int big = argc < 3;
  print(big);
} return int 0;
```

Correct:

```text
main(int argc, string[] argv) {
  bool big = argc < 3;
  print(big);
} return int 0;
```

## E0648 a bool used as a list index

Under `--bool-strict` a `bool` is not an index: an index counts elements, and the
bool no longer converts to the 0 or 1 it stood for. There is no mechanical edit,
because the index depends on what was meant. Choose the element explicitly
(`if(b) { i = 1; } else { i = 0; }`) and index with the resulting `int`. The
examples below are not built by the documentation test, which passes no flags.

Incorrect (built with `--bool-strict`):

```text
main(int argc, string[] argv) {
  int[] xs = [10, 20];
  bool b = argc < 3;
  print(xs[b]);
} return int 0;
```

Correct:

```text
main(int argc, string[] argv) {
  int[] xs = [10, 20];
  bool b = argc < 3;
  int i = 0;
  if(b) {
    i = 1;
  }
  print(xs[i]);
} return int 0;
```

## E0649 a number where a case needs a bool

Under `--bool-strict` the expected value of a case for a `bool` result is written
`true` or `false`; a bare number there is the int-to-bool conversion the flag
refuses. When the number is 0 or 1 the diagnostic's edit rewrites `:(0)` to
`:(false)` and `:(1)` to `:(true)`. The examples below are not built by the
documentation test, which passes no flags.

Incorrect (built with `--bool-strict`):

```text
positive(int n) {
  bool p = n > 0;
} return bool p;
(3):(1)
(0):(0)
```

Correct:

```text
positive(int n) {
  bool p = n > 0;
} return bool p;
(3):(true)
(0):(false)
```

## E0650 an int that only ever holds 0 or 1

Under `--bool-strict` an `int` local whose declaration and every store in its
function are the literals 0 or 1, with both values stored, is a flag, and a flag
is a `bool`. A store that is not a literal 0 or 1, or an arithmetic use of the
name, marks a counter and is not reported; an exported declaration is skipped,
because other functions may store to it. Declare it `bool`, and store `true` and
`false` instead of `1` and `0`. The diagnostic's edit, and so `idc --fix`, rewrites
only the declaration for now; the stores and the return are left for you. The
examples below are not built by the documentation test, which passes no flags.

Incorrect (built with `--bool-strict`):

```text
main(int argc, string[] argv) {
  int found = 0;
  if(argc > 1) {
    found = 1;
  }
  print(found);
} return int 0;
```

Correct:

```text
main(int argc, string[] argv) {
  bool found = false;
  if(argc > 1) {
    found = true;
  }
  print(found);
} return int 0;
```

## E0651 a counter-shaped while

Under `--for-strict` a `while` is reported when it is a `for` in disguise. Its counter
is initialised earlier in the same block, and no statement between that
initialisation and the loop mentions it. The condition reads the counter. The
body's last statement is `V = V + K` or `V = V - K`, where `K` is a literal or a
name the body never assigns, and the body assigns `V` nowhere else. Write the
loop as `for (INIT; COND; V = V + K) { ... }` (`docs/SPEC.md` §7.4), which keeps
the initialisation, the test and the step on one line. The examples below are
not built by the documentation test, which passes no flags.

Incorrect (built with `--for-strict`):

```text
coverage_total(int[] bitmap) {
  int index = 5;
  int total = 0;
  while(index < len(bitmap)) {
    total = total + bitmap[index];
    index = index + 1;
  }
} return int total;
```

Correct:

```text
coverage_total(int[] bitmap) {
  int total = 0;
  for (int index = 5; index < len(bitmap); index = index + 1) {
    total = total + bitmap[index];
  }
} return int total;
```

## E0652 a bool stored into a number

Under `--bool-strict` a bool is not a number. Storing one into an `int`, `word` or
`float` slot is refused wherever it happens: a declaration, an assignment, a list
element or list literal, a struct field or constructor argument, a function
argument, a `push`, and a `return`. The diagnostic names the path in brackets.
Choose the number the bool stands for with an `if`, or declare the slot `bool`.
The examples below are not built by the documentation test, which passes no
flags.

Incorrect (built with `--bool-strict`):

```text
main(int argc, string[] argv) {
  int[] xs = [1];
  push(xs, argc < 2);
} return int 0;
```

Correct:

```text
main(int argc, string[] argv) {
  int[] xs = [1];
  if(argc < 2) {
    push(xs, 1);
  } else {
    push(xs, 0);
  }
} return int 0;
```

## E0653 a number stored into a bool

Under `--bool-strict` an `int` is not a truth value, so storing a number into a
`bool` slot is refused in the same places E0652 covers. A literal 0 or 1 is left
to the literal rules. Write the test the number stands for, as in `n != 0`, or
declare the slot `int`. The examples below are not built by the documentation
test, which passes no flags.

Incorrect (built with `--bool-strict`):

```text
main(int argc, string[] argv) {
  bool many = argc;
  print(many);
} return int 0;
```

Correct:

```text
main(int argc, string[] argv) {
  bool many = argc != 0;
  print(many);
} return int 0;
```

## E0654 a bool as an operand of a number operator

Under `--bool-strict` a bool is not an operand of `+ - * / % & | ^ << >>` or of
an ordering comparison `< <= > >=`, including `+` that joins a string and a bool.
`==`, `!=`, `&&` and `||` still take bools. Choose the number with an `if` and
use that. The examples below are not built by the documentation test, which
passes no flags.

Incorrect (built with `--bool-strict`):

```text
main(int argc, string[] argv) {
  int n = 1 + (argc < 2);
} return int n;
```

Correct:

```text
main(int argc, string[] argv) {
  int n = 1;
  if(argc < 2) {
    n = 2;
  }
} return int n;
```

## E0655 a store through a plain import

A store through `(import NAME)[i] = v` changes the export, which every file that
imports it shares, so the import has to say so: write `(import mut NAME)`.

Incorrect:

```id
setup() {
  export mut int[] table = [1, 2, 3, 4];
} return void;

main(int argc, string[] argv) {
  setup();
  (import table)[3] = 7;
} return int 0;
```

Correct:

```id
setup() {
  export mut int[] table = [1, 2, 3, 4];
} return void;

main(int argc, string[] argv) {
  setup();
  (import mut table)[3] = 7;
} return int 0;
```

## E0702 a file with a generic name

A name like `util.id`, `helper.id`, `misc.id` or `common.id` says nothing about
what the file is for, so unrelated code collects in it. Name the file for what it
holds; the functions in it say what that is.

Incorrect:

```text
p/util.id
```

Correct:

```text
p/lines.id
```

## E0703 a file named like its directory

A file named like the directory that holds it (`loop/loop.id`) says nothing about
why it exists. Name it for what it holds, or merge it into the directory's other
files.

Incorrect:

```text
p/loop/loop.id
```

Correct:

```text
p/loop/scan.id
```

## E0704 a directory named like its parent

A directory named like the one that holds it (`loop/loop/`) says nothing about
why it exists. Name it for what it holds, or merge it into the parent.

Incorrect:

```text
p/loop/loop/scan.id
```

Correct:

```text
p/loop/scan.id
```

## E0705 a numbered copy

A sibling numbered after another (`chunk.id`, `chunk2.id`) says only that it came
second, not what it is for. Name each for what it holds, so that the names say how
they differ.

A name ending in digits is refused when a sibling is named exactly its base (`chunk`
beside `chunk2`), or when there is no such sibling but one earlier sibling shares its
base and both numbers are a single digit (`chunk2` beside `chunk3`, `md4` beside
`md5`). A number of two or more digits names what the thing is rather than when it
arrived, so `sha1` beside `sha256`, `sha256` beside `sha512` and `utf8` beside
`utf16` are accepted.

Incorrect:

```text
p/chunk.id  p/chunk2.id
```

Correct:

```text
p/chunk_read.id  p/chunk_write.id
```

## E0706 `import.id` is now `conf.id`

The project manifest has one name, `conf.id`: it holds the project's constants as
well as the dependencies it names. Rename the file, in the same directory, with
the same contents.

Incorrect:

```text
p/import.id
```

Correct:

```text
p/conf.id
```

## E0707 a `conf.id` below the root

A `conf.id` is read only at the root of a project or of a dependency. Anywhere
else it is neither compiled nor read, so anything it defines silently does not
exist. Rename the file for what it holds, or move its constants and imports to the
`conf.id` at the root.

Incorrect:

```text
p/conf.id  p/sub/conf.id
```

Correct:

```text
p/conf.id  p/sub/limits.id
```

## E0708 a blank file

A blank source file holds no code and says nothing about why it exists, so a
forgotten leftover cannot be told from a deliberate one. Delete the file, or put
the code it was made for in it.

Incorrect:

```text
p/main.id  p/blank.id (no bytes, or only whitespace)
```

Correct:

```text
p/main.id
```

## E0709 an empty directory

An empty directory holds nothing and git does not keep one, so it exists in one
checkout and not in another. Delete the directory, or put the files it was made
for in it.

Incorrect:

```text
p/main.id  p/gap/
```

Correct:

```text
p/main.id
```

## E0710 a file with only comments

A source file with nothing but comments compiles to nothing, so it only looks like
code and hides where the real code went. Delete the file, or write the code its
comment describes; if the comment is documentation, move it to a doc file or to
the file that holds the code.

Incorrect:

```text
p/main.id  p/note.id (only `//` comments)
```

Correct:

```text
p/main.id
```

## E0801 a pure function writes an export

A function marked `pure` promises that its result depends on its arguments alone
and that calling it changes nothing the rest of the program can see
(`docs/SPEC.md`, "Pure functions"). An `export` declaration is how a function
assigns an export, and an export is state every function can read, so a pure
function has none. Return the value and let the caller store it, or remove `pure`.

Incorrect:

```id
pure bump(int x) {
  export int counter = x;
} return int x;

main(int argc, string[] argv) {
  int r = bump(1);
} return int r;
```

Correct:

```id
pure bump(int x) {
  int y = x * 2 + 1;
} return int y;

main(int argc, string[] argv) {
  export int counter = bump(1);
} return int 0;
```

## E0802 a pure function calls a builtin that does I/O or reads state

A pure function may call only the builtins `len`, `push`, `pop`, `to_int`,
`character_code_at`, `chr`, `str_sub`, `udiv`, `umod`, `ult` and `ushr`. `print`, `put`, `flush`,
`eprint`, `input`, `read_all`, `getkey`, `sleep_ms` and `ticks` do I/O or read the
clock, and `alloc`, `store_size`, `peek*`, `poke*`, `str_of_mem` and `mem_of_str`
read or write the flat store, which holds state that is not an argument. Do the
call in the caller and pass the result in, or remove `pure`.

Incorrect:

```id
pure shout(int x) {
  print(x);
} return int x;

main(int argc, string[] argv) {
  int r = shout(1);
} return int r;
```

Correct:

```id
pure shout(int x) {
  int y = x * 2 + 1;
} return int y;

main(int argc, string[] argv) {
  int r = shout(1);
  print(r);
} return int 0;
```

## E0803 a pure function calls a function that is not pure

Whatever a callee writes or prints is an effect of the caller, so a pure function
may call only functions marked `pure` and natives declared `pure native`. A native
is impure unless its declaration says otherwise, because the compiler cannot see
its C. Mark the callee `pure` and fix what it then reports, or stop calling it.

Incorrect:

```id
inner(int x) {
  int y = x * 2 + 1;
} return int y;

pure outer(int x) {
  int y = inner(x) * 2;
} return int y;

main(int argc, string[] argv) {
  int r = outer(1);
} return int r;
```

Correct:

```id
pure inner(int x) {
  int y = x * 2 + 1;
} return int y;

pure outer(int x) {
  int y = inner(x) * 2;
} return int y;

main(int argc, string[] argv) {
  int r = outer(1);
} return int r;
```

## E0804 a pure function reads an export that a function writes

A pure function may read an export only when it is a constant of `conf.id`, which
is built before `main` and never assigned again. Any other export is assigned by
some function, and a read of it makes the result depend on when it ran. Pass the
value as a parameter, or declare it in `conf.id`.

Incorrect:

```id
setup() {
  export int level = 3;
} return void;

pure peek_it(int x) {
  int y = x + (import level) + 1;
} return int y;

main(int argc, string[] argv) {
  setup();
  int r = peek_it(1);
} return int r;
```

Correct:

```id
setup() {
  export int level = 3;
} return void;

pure peek_it(int x, int lv) {
  int y = x + lv + 1;
} return int y;

main(int argc, string[] argv) {
  setup();
  int r = peek_it(1, (import level));
} return int r;
```

## E0805 a pure function calls a function value that is not a pure parameter

A call through a function value runs a function the compiler cannot see from the
call, so a pure function may make one only through a parameter declared
`pure func(...) return ...`, which obliges every caller to pass a pure function.

Incorrect:

```id
pure apply(func(int) return int f, int x) {
  int y = f(x) + 1;
} return int y;

pure inc(int x) {
  int y = x * 2 + 1;
} return int y;

main(int argc, string[] argv) {
  int r = apply(inc, 1);
} return int r;
```

Correct:

```id
pure apply(pure func(int) return int f, int x) {
  int y = f(x) + 1;
} return int y;

pure inc(int x) {
  int y = x * 2 + 1;
} return int y;

main(int argc, string[] argv) {
  int r = apply(inc, 1);
} return int r;
```

## E0806 a pure parameter is given a function that is not known to be pure

A parameter declared `pure func(...) return ...` promises the callee that whatever
it calls through the parameter writes no export and does no I/O. The compiler
checks that where the function is a name: at every call, the argument has to be
the name of a function marked `pure`, or a pure parameter of the caller. A local or
an export that holds a function value is refused, because what it holds is decided
where it is assigned.

Incorrect:

```id
pure apply(pure func(int) return int f, int x) {
  int y = f(x) + 1;
} return int y;

inc(int x) {
  int y = x * 2 + 1;
} return int y;

main(int argc, string[] argv) {
  int r = apply(inc, 1);
} return int r;
```

Correct:

```id
pure apply(pure func(int) return int f, int x) {
  int y = f(x) + 1;
} return int y;

pure inc(int x) {
  int y = x * 2 + 1;
} return int y;

main(int argc, string[] argv) {
  int r = apply(inc, 1);
} return int r;
```

## E0807 `pure` is not before a function type

`pure` is written before a function's name, before `native`, and before a
parameter whose type is a function type, where it says that the function a caller
passes is pure. Before any other type it promises nothing, so it is refused.

Incorrect:

```id
pure id2(pure int x) {
  int y = x;
} return int y;

main(int argc, string[] argv) {
  int r = id2(1);
} return int r;
```

Correct:

```id
pure id2(int x) {
  int y = x;
} return int y;

main(int argc, string[] argv) {
  int r = id2(1);
} return int r;
```

## E0808 a native contract marker is not on a heap position

`borrows` and `fresh` are promises about the C behind a `native`
(`docs/SPEC.md` §1.4), and each is about a heap value: a string, list, `bytes`,
struct or `word`. Written anywhere else it promises nothing and is refused. The
promise is believed, not proved: nothing checks the C.

`borrows` is written before the type of a `native` parameter. It promises that
the C behind the native does not store the argument beyond the call, return it,
or hand it to a thread that outlives the call, so a caller may free a list it
passed. Without it a native is assumed to keep every argument. An `int` or a
`float` is not a heap value and a parameter of a function that has a body is
not a native's, so `borrows` there is refused.

Incorrect:

```id
native weigh(borrows int n) return int;

main(int argc, string[] argv) {
  int r = weigh(1);
} return int r;
```

Correct:

```id
native weigh(borrows int[] xs) return int;

main(int argc, string[] argv) {
  int r = weigh([1, 2]);
} return int r;
```

That is the id side only. A `native` is a promise that C with the same
name, prefixed `id_`, is linked in, and in a project that C lives in a
directory of its own beside `main.id`. The declaration moves there, next to a
`backend.id` that names the header and sources:

```text
main.id
nat/natives.id
nat/backend.id
nat/nat.h
nat/nat.c
```

`nat/natives.id`:

```id
native weigh(borrows int[] xs) return int;
```

`nat/backend.id`:

```id
string name = "nat";
string c_header = "nat.h";

string[] c_linux_sources = ["nat.c"];
string[] c_linux_cflags = [];
string[] c_linux_link = [];
string[] wasm_wasi_sources = ["nat.c"];
```

`nat/nat.h`:

```c
#ifndef NAT_H
#define NAT_H
typedef struct { int len, cap; long long* data; } IdList;
extern char* id_str_of_cstr(const char* p);
int id_weigh(IdList* xs);
char* id_shout(const char* s);
#endif
```

`nat/nat.c`, where `id_weigh` keeps the promise `borrows` made: it reads `xs`
and keeps no reference to it:

```c
#include "nat.h"

int id_weigh(IdList* xs) {
    int w = 0;
    for (int i = 0; i < xs->len; i++) w += (int)xs->data[i];
    return w;
}
```

`tests/conform/free/60-borrows-freed` is this layout as a working program.

`fresh` is written before the return type of a `native`. It promises that the C
hands back a new block the caller owns, so the caller may free it. An `int`, a
`float` or `void` hands back no block, and `fresh` on one is refused with
"'fresh' cannot be written on a native return of type int; it marks a string,
list, bytes, struct or word return".

Incorrect:

```id
native shout(borrows string s) return fresh int;
```

Correct:

```id
native shout(borrows string s) return fresh string;
```

Its C goes in the same `nat/` directory: the declaration in `nat/natives.id`,
and in `nat/nat.c` a function that keeps the promise `fresh` made by building
a new string on every call with the runtime's own `id_str_of_cstr`:

```c
char* id_shout(const char* s) {
    char buf[64] = {0};
    int i = 0;
    for (; s[i] && i < 63; i++) buf[i] = (s[i] >= 97 && s[i] <= 122) ? s[i] - 32 : s[i];
    return id_str_of_cstr(buf);
}
```

`tests/conform/free/109-native-fresh-freed` is the same layout for `fresh`.

## E0809 a channel end carries a `word`

`sender(T)` and `receiver(T)` are the two ends of a channel that carries messages of
type `T` between threads. A `word` is an address in the flat store, and the store
belongs to one thread, so an address sent to another thread points at nothing or at
the wrong memory. Send the value the address refers to.

Incorrect:

```id
feed(sender(word) out) {
  chan_send(out, 1);
  print(1);
} return void;

main(int argc, string[] argv) {
  print(0);
} return int 0;
```

Correct:

```id
feed(sender(int) out) {
  chan_send(out, 1);
  print(1);
} return void;

main(int argc, string[] argv) {
  print(0);
} return int 0;
```

## E0810 a channel end carries a function value or void

A function value points into the thread that made it, and `void` is no value, so
neither can be the message type of `sender(T)` or `receiver(T)`. Send an int that
names the action and let the receiving thread choose the function, or send a struct
of plain values.

Incorrect:

```id
feed(sender(func(int) return int) out) {
  chan_send(out, 1);
  print(1);
} return void;

main(int argc, string[] argv) {
  print(0);
} return int 0;
```

Correct:

```id
feed(sender(int) out) {
  chan_send(out, 1);
  print(1);
} return void;

main(int argc, string[] argv) {
  print(0);
} return int 0;
```

## E0811 spawn passes the wrong number of arguments

`spawn` starts an actor with exactly one argument for each of the actor's
parameters, after the actor's name. Fewer or more would leave a parameter without
a value or hand the actor one it does not read, so the count is checked against the
actor's declaration.

Incorrect:

```id
actor work(receiver(int) rx, int n) {
  int got = chan_wait(rx) + n;
} return int got;

main(int argc, string[] argv) {
  receiver(int) rx = chan_new(4);
  int th = spawn(work, rx);
} return int 0;
```

Correct:

```id
actor work(receiver(int) rx, int n) {
  int got = chan_wait(rx) + n;
} return int got;

main(int argc, string[] argv) {
  receiver(int) rx = chan_new(4);
  int th = spawn(work, rx, 1);
} return int 0;
```

## E0812 an actor takes a parameter spawn cannot pass

The runtime starts an actor with ints only, since a channel end is a handle and a
handle is an int, so a parameter of any other type would arrive as garbage. An
actor started by `spawn` may take only `int`, `sender(T)` and `receiver(T)`
parameters; pass anything else as a message on a channel.

Incorrect:

```id
actor work(string s) {
  int got = len(s);
} return int got;

main(int argc, string[] argv) {
  int th = spawn(work, "x");
} return int 0;
```

Correct:

```id
actor work(receiver(int) rx) {
  int got = chan_wait(rx) + 1;
} return int got;

main(int argc, string[] argv) {
  receiver(int) rx = chan_new(4);
  int th = spawn(work, rx);
} return int 0;
```

## E0813 an actor takes more than four parameters

The runtime starts an actor with at most four arguments, so an actor with more
parameters cannot be started by `spawn`. Pass the rest as messages on a channel
the actor takes as a parameter.

Incorrect:

```id
actor work(int a, int b, int c, int d, int e) {
  int got = a + b + c + d + e;
} return int got;

main(int argc, string[] argv) {
  int th = spawn(work, 1, 2, 3, 4, 5);
} return int 0;
```

Correct:

```id
actor work(receiver(int) rx, int a, int b, int c) {
  int got = chan_wait(rx) + a + b + c;
} return int got;

main(int argc, string[] argv) {
  receiver(int) rx = chan_new(4);
  int th = spawn(work, rx, 1, 2, 3);
} return int 0;
```

## E0814 spawn or actor_join on the wasm target

The wasm target runs one thread, so an actor cannot be started or joined there.
The error is raised only when the build targets wasm (`--target wasm`), so the
Incorrect program below is a `text` block: the same program builds for the default
target, which is the Correct one. Build for c or llvm, or call the actor's function
directly.

Incorrect (built with `--target wasm`):

```text
actor work(receiver(int) rx) {
  int got = chan_wait(rx) + 1;
} return int got;

main(int argc, string[] argv) {
  receiver(int) rx = chan_new(4);
  int th = spawn(work, rx);
} return int 0;
```

Correct:

```id
actor work(receiver(int) rx) {
  int got = chan_wait(rx) + 1;
} return int got;

main(int argc, string[] argv) {
  receiver(int) rx = chan_new(4);
  int th = spawn(work, rx);
} return int 0;
```

## E0821 a ct function branches on a secret value

In a `ct` (constant-time) function every parameter is secret unless it is marked
`public`. A branch on a secret makes the running time and the code fetched depend on
it, and a timing attack measures both; `&&` and `||` branch too, and so do the
overflow traps of `add_checked`, `sub_checked` and `mul_checked`. Compute both
results and combine them with arithmetic.

Incorrect:

```id
ct pick(int k) {
  int r = 0;
  if(k > 0) {
    r = 1;
  }
} return int r;

main(int argc, string[] argv) {
  int r = pick(1);
} return int 0;
```

Correct:

```id
ct pick(int k) {
  int r = k * 2 + 1;
} return int r;

main(int argc, string[] argv) {
  int r = pick(1);
} return int 0;
```

## E0822 a ct function indexes a list with a secret value

The address read or written depends on the secret, and the cache keeps a trace of
it that a timing attack measures. Index with a `public` value, or read every element
and keep the one wanted with arithmetic.

Incorrect:

```id
ct look(public int[] tbl, int k) {
  int r = tbl[k];
} return int r;

main(int argc, string[] argv) {
  int r = look([1, 2], 1);
} return int 0;
```

Correct:

```id
ct look(public int[] tbl, public int k) {
  int t = tbl[k];
  int r = t + 1;
} return int r;

main(int argc, string[] argv) {
  int r = look([1, 2], 1);
} return int 0;
```

## E0823 a ct function divides with a secret operand

Division takes a time that depends on its operands on most CPUs, and so do `udiv`
and `umod`. Replace the division with shifts, masks or a multiplication.

Incorrect:

```id
ct part(int k, public int n) {
  int r = k / n;
} return int r;

main(int argc, string[] argv) {
  int r = part(7, 2);
} return int 0;
```

Correct:

```id
ct part(int k, public int n) {
  int t = k * n;
  int r = t + 1;
} return int r;

main(int argc, string[] argv) {
  int r = part(7, 2);
} return int 0;
```

## E0824 a ct function shifts or rotates by a secret count

A shift or rotate by a variable count may take a time that depends on the count,
and the count's range check is a branch. Shift by a literal or by a `public`
count.

Incorrect:

```id
ct mix(public int v, int k) {
  int t = v << k;
  int r = t + v;
} return int r;

main(int argc, string[] argv) {
  int r = mix(1, 3);
} return int 0;
```

Correct:

```id
ct mix(public int v, int k) {
  int t = k << 3;
  int r = t + v;
} return int r;

main(int argc, string[] argv) {
  int r = mix(1, 3);
} return int 0;
```

## E0825 a ct function calls a function that is not ct

Only a function marked `ct` is proved free of branches, addresses and
variable-latency operations that depend on its secrets, so a `ct` function may call
nothing else. Mark the callee `ct` too, after it passes the same rules. The
exceptions are the builtins `value_barrier`, `umul_hi`, `ult`, `uword_of_int`,
`len` and `push`, the operators checked by E0823 and E0824, and `list_slice`,
`list_filled`, `list_extend` and `list_copy` with public positions and lengths
(E0828).

Incorrect:

```id
pure step(int x) {
  int y = x * 2 + 1;
} return int y;

ct use(int k) {
  int t = step(k);
  int r = t + 1;
} return int r;

main(int argc, string[] argv) {
  int r = use(1);
} return int 0;
```

Correct:

```id
ct step(int x) {
  int y = x * 2 + 1;
} return int y;

ct use(int k) {
  int t = step(k);
  int r = t + 1;
} return int r;

main(int argc, string[] argv) {
  int r = use(1);
} return int 0;
```

## E0826 a ct function passes a secret to a public parameter

A `public` parameter may steer branches and addresses in the callee, so a secret
must not flow into one. Take the parameter as secret in the callee, or pass it a
value that is public.

Incorrect:

```id
ct inner(public int n) {
  int r = n * 2 + 1;
} return int r;

ct outer(int k) {
  int t = inner(k);
  int r = t + 1;
} return int r;

main(int argc, string[] argv) {
  int r = outer(1);
} return int 0;
```

Correct:

```id
ct inner(int n) {
  int r = n * 2 + 1;
} return int r;

ct outer(int k) {
  int t = inner(k);
  int r = t + 1;
} return int r;

main(int argc, string[] argv) {
  int r = outer(1);
} return int 0;
```

## E0827 a ct function in a wasm build

A wasm engine's JIT gives no timing guarantee and `value_barrier` is empty there, so
the constant-time proof would promise what the binary cannot keep. The error is
raised only for `--target wasm`, so the Incorrect program is a `text` block; the
same function builds for the default target.

Incorrect (built with `--target wasm`):

```text
ct step(int x) {
  int y = x * 2 + 1;
} return int y;

main(int argc, string[] argv) {
  int r = step(1);
} return int 0;
```

Correct:

```id
ct step(int x) {
  int y = x * 2 + 1;
} return int y;

main(int argc, string[] argv) {
  int r = step(1);
} return int 0;
```

## E0828 a ct function passes a secret position or length to a list function

A `ct` function may call `list_slice`, `list_filled`, `list_extend` and `list_copy`
(a call to any other function that is not `ct` is E0825), but how many cells they
walk, and from where, is their time and their trace in the cache. So a position or
length argument must be public: a literal, a `public` parameter, `len` of any list
(a length is not secret), or arithmetic on those. For `list_slice(items, start, count)`
the position `start` and the length `count` are the ones asked about; for
`list_filled(count, value)` it is `count`. The cell values (`items`, `value`, and the elements of `list_extend` and
`list_copy`) may be secret. Make the bound public, or write a `ct` helper that
always walks the same cells. A `ct` function is also `pure`, and `list_filled` and
`list_extend` are not (E0803), so today only `list_slice` and `list_copy` compile
in a `ct` function; the bound rule is already in place for the other two.

The examples define `list_slice` themselves because they build without the standard
library; in a real program it comes from `idstd`.

Incorrect:

```id
pure list_slice(int[] items, int start, int count) {
  int[] piece = [];
  int index = 0;
  while(index < count) {
    push(piece, items[start + index]);
    index = index + 1;
  }
} return int[] piece;

ct cut(int[] items, int start) {
  int[] piece = list_slice(items, start, 2);
} return int[] piece;

main(int argc, string[] argv) {
  int[] piece = cut([1, 2, 3, 4], 1);
} return int 0;
```

Correct:

```id
pure list_slice(int[] items, int start, int count) {
  int[] piece = [];
  int index = 0;
  while(index < count) {
    push(piece, items[start + index]);
    index = index + 1;
  }
} return int[] piece;

ct cut(int[] items, public int start) {
  int[] piece = list_slice(items, start, 2);
} return int[] piece;

main(int argc, string[] argv) {
  int[] piece = cut([1, 2, 3, 4], 1);
} return int 0;
```

## E0831 a pointer C lent is kept

A `ref` parameter of an `extern` entry points at memory C owns, and C may free it
when the call returns. A return, an export, a list, a struct field or a native
`keeps` parameter outlives the call, so none may hold it. Read what you need out of
the `ref` during the call, or keep `copy(p)`, an owned copy.

Incorrect:

```id
extern struct CxRt {
  i32 x;
  i32 y;
}

extern cxr_get(ref CxRt p) {
  int k = p.x;
} return ref CxRt p;

main(int argc, string[] argv) {
  print(1);
} return int 0;
```

Correct:

```text
// cxrt.id
extern struct CxRt {
  i32 x;
  i32 y;
}

// main.id
extern cxr_get(ref CxRt p) {
  int k = p.x;
} return int k;

main(int argc, string[] argv) {
  print(1);
} return int 0;
```

## E0832 ref_as views a value that is not opaque

`ref_as(T, v)` reinterprets a pointer C handed over without a type, which is a
field declared `opaque`, and only as an extern struct. Any other value already has
a type, and an id struct has no C layout to view it as.

Incorrect:

```id
extern struct CxHost "cx_host" {
  u32 version;
  opaque data;
}

main(int argc, string[] argv) {
  int n = 5;
  ref CxHost h = ref_as(CxHost, n);
} return int 0;
```

Correct:

```text
// cxinner.id
extern struct CxInner "cx_inner" {
  i32 x;
}

// cxhost.id
extern struct CxHost "cx_host" {
  u32 version;
  opaque data;
}

// main.id
extern cx_inner_x(ref CxHost h) {
  ref CxInner i = ref_as(CxInner, h.data);
  int k = i.x;
} return int k;

main(int argc, string[] argv) {
  print(1);
} return int 0;
```

## E0833 an extern entry takes or returns a type C cannot pass

C calls an `extern` entry with C's own types. A list, `bytes`, an id struct and an
id `func` value have no C form, so an entry may take or return only ints, floats,
`ref` to an extern struct and the C widths.

Incorrect:

```id
extern cx_count(int[] xs) {
  int n = len(xs);
} return int n;

main(int argc, string[] argv) {
  int t = cx_count([1, 2, 3]);
} return int 0;
```

Correct:

```id
extern cx_count(int n) {
  int m = n * 2 + 1;
} return int m;

main(int argc, string[] argv) {
  int t = cx_count(3);
} return int 0;
```

## E0834 an owned extern struct is given a ref

A `ref` is a block C or another owner keeps, and an owned extern struct is one id
frees. Taking the ref as the owned value would free memory id does not own, or free
it twice. Declare the local `ref` to view the block, or build an owned copy.

Incorrect:

```id
extern struct CxPair {
  u32 a;
  u32 b;
}

extern struct CxBox {
  CxPair p;
  u32 n;
}

main(int argc, string[] argv) {
  CxBox b = CxBox(CxPair(1, 2), 3);
  CxPair q = b.p;
} return int 0;
```

Correct:

```text
// cxpair.id
extern struct CxPair {
  u32 a;
  u32 b;
}

// cxbox.id
extern struct CxBox {
  CxPair p;
  u32 n;
}

// main.id
main(int argc, string[] argv) {
  CxPair p = CxPair(1, 2);
  CxBox b = CxBox(p, 3);
  ref CxPair q = b.p;
} return int 0;
```

## E0835 a keeps parameter is given a block that is not export-owned

A `native` parameter marked `keeps` is held by C after the call returns. A local
block is freed once it is dead, while an export's block lives until its row is
replaced, so only an export, or an element of one, may be passed. Store the block in
an export and pass `(import NAME)` or `(import NAME)[i]`, or mark the parameter
`borrows` if C does not keep it. A native needs C sources, which one file cannot
carry, so these blocks are `text` and not built.

Incorrect:

```text
native nat_hold(keeps CxPt p) return int;

cxl_hold(int n) {
  CxPt p = CxPt(n, n + 1);
  int r = nat_hold(p);
} return int r;
```

Correct:

```text
native nat_hold(keeps CxPt p) return int;

cxl_hold(int n) {
  export CxPt cxl_pt = CxPt(n, n + 1);
  int r = nat_hold((import cxl_pt));
} return int r;
```

## E0836 extern forms in a wasm build

An `extern struct` lays data out for a C ABI and an `extern` entry exports a C
symbol, and a wasm module has neither. The error is raised only for
`--target wasm`, so the Incorrect program is a `text` block; a program without
extern forms builds there, and the Correct program builds for any target.

Incorrect (built with `--target wasm`):

```text
extern struct CxPt {
  i32 x;
  i32 y;
}

main(int argc, string[] argv) {
  print(1);
} return int 0;
```

Correct:

```id
main(int argc, string[] argv) {
  print(1);
} return int 0;
```

## E0837 a C width outside an extern boundary

A C width (`u8`, `i32`, `u32`, `f32` and the others) says how many bytes C keeps a
value in, and an id local holds every integer as `int` and every real as `float`.
A width may only type an extern struct field or an `extern` or `native` parameter;
use `int`, `word` or `float` everywhere else.

Incorrect:

```id
main(int argc, string[] argv) {
  u32 x = 1;
} return int 0;
```

Correct:

```id
main(int argc, string[] argv) {
  int x = 1;
  print(x);
} return int 0;
```

## E0838 byval outside the C target

A by-value struct argument or result follows each platform's C calling convention,
which only the C target's compiler implements. On `--target llvm` pass the struct by
`ref`. The error needs `--target llvm` and a `native` with C sources, so these
blocks are `text` and not built.

Incorrect (built with `--target llvm`):

```text
native pt_len(byval CxPt p) return int;
```

Correct:

```text
native pt_len(borrows CxPt p) return int;
```

## E0839 a conf.id constant of a type with no fixed layout

A `conf.id` constant is laid out once before `main`, so it may be an `int`, `word`,
`float`, `string`, a list of those, or an extern struct. An id struct has no fixed C
layout. The constant lives in `conf.id`, a second file, so these blocks are `text`
and not built.

Incorrect:

```text
Pt origin = Pt(0, 0);
```

Correct:

```text
int origin_x = 0;
```

## E0840 a native takes an extern struct without saying who keeps it

C is handed a pointer to the block of an extern struct, and only the declaration
can say whether C lets go of it when the call returns. Mark the parameter
`borrows` if C does not keep it, `keeps` if it does, or `byval` to pass a copy on
the C target. A native cannot be linked from one file, so the Correct block is
`text` and not built.

Incorrect:

```id
extern struct CxPair {
  u32 a;
  u32 b;
}

native cx_put(CxPair p) return int;

main(int argc, string[] argv) {
} return int 0;
```

Correct:

```text
native cx_put(borrows CxPair p) return int;
```

## E0841 a view with no length is indexed

A view with an empty bracket, such as `f32[]`, points at memory C owns and says
nothing of how much there is, so an index into it would be checked against
nothing. Name the length field in the extern struct's bracket, or give the view a
length with `bound(v, n)`, where `n` is read from C.

Incorrect:

```id
extern struct CxBuf {
  f32[] data;
  u32 n;
}

first(ref CxBuf b) {
  f32[] d = b.data;
  float v = d[0];
} return float v;

main(int argc, string[] argv) {
} return int 0;
```

Correct:

```text
// cxbuf.id
extern struct CxBuf {
  f32[] data;
  u32 n;
}

// main.id
first(ref CxBuf b) {
  int n = b.n;
  f32[] d = bound(b.data, n);
  float v = d[0];
} return float v;

main(int argc, string[] argv) {
} return int 0;
```

## E0842 a case literal outside its C width's range

A test case may pass an int literal to an `extern` entry's C-width parameter (or
give one for a width-typed field), and C keeps that value in the width's bits. A
literal the width cannot hold would reach the function cut down to a different
value, so it is refused at compile time. `i64` and `isize` hold every int; `u64`
and `usize` every int that is not negative. Write a value in the width's range, or
widen the parameter's C type.

Incorrect:

```id tests
extern cx_low(u8 b) {
  int r = b + 1;
} return int r;
(300):(301)
(1):(2)

main(int argc, string[] argv) {
} return int 0;
(1, ["x"]):(0)
(2, ["x", "y"]):(0)
```

Correct:

```id tests
extern cx_low(u8 b) {
  int r = b + 1;
} return int r;
(255):(256)
(1):(2)

main(int argc, string[] argv) {
} return int 0;
(1, ["x"]):(0)
(2, ["x", "y"]):(0)
```

## E0850 a C spelling names a type the registry lacks

The C target stores each scalar type's C spelling at that type's row in the type
registry, keyed by the type's name through `tyc_row`. A name the registry does not
hold has no row to take the spelling, so the call is refused instead of dropping
the spelling and leaving some other type spelled "". Only the compiler's own
`init_tyc` tables call `tyc_row`, so this is a compiler-source error, not one a
program written in id can reach. Register the type with `ty_row` first, or correct
the name in the `tyc_row` call.

Incorrect:

```text
init_tyc_rows3() {
  tyc_row("void", "void");
  tyc_row("byts", "IdBytes*");
} return void;
```

Correct:

```text
init_tyc_rows3() {
  tyc_row("void", "void");
  tyc_row("bytes", "IdBytes*");
} return void;
```

## Retired codes

A retired code is no longer emitted, has no section above, and is never reused for
another diagnostic.

| Code | Was | Retired because |
| --- | --- | --- |
| E0701 | a directory holds more than three entries | a directory has no entry limit; the 3-functions-per-file limit (E0203) stays |
