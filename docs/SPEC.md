# The id language

`id` stands for *inherently determinable*: what a program does, which code runs,
what each name means and what each value may become can be read off the source
without running it and without guessing. Every rule below serves that aim. This
document is the source of truth on what the language is; an implementation that
differs from it is wrong.

Two markers appear in the text:

- **Decided, not yet implemented**: the rule is the language's, but the compiler
  does not enforce it yet. A program that breaks it may still compile today.
- **Undecided**: the question is open. Current behaviour is described so that it
  can be recognised, not promised.

Every example is a complete program. The comment above it names it, `<!-- ex:
NAME -->`, and an example that must be refused names the error class it must be
refused with, `<!-- ex: NAME rejects CODE -->`. A program made of several files
is shown one block per file, `<!-- ex: NAME FILE -->`.

## 1. Lexical structure

A program is a set of source files with the extension `.id`, read as bytes.

- **Shebang.** A first line beginning exactly `#!` is ignored. Anywhere else, `#`
  is an error.
- **Comments.** `//` starts a comment that runs to the end of the line. There are
  no block comments. *Decided, not yet implemented:* the only comment allowed is
  a header of at most three lines, at most 100 columns wide, directly above a
  function, with a blank line above it and one blank line between it and the
  function. Any other comment is an error.
- **Names.** A name is letters, digits and `_`, not starting with a digit. It is
  split on `_`, and each piece must be an English word, or a term that an
  ISO/IEC, ITU-T or IEEE standard or an IETF RFC defines as the name of an
  algorithm, protocol or format, spelled as the standard's name lowercased with
  punctuation removed (E0311). *Decided, not yet implemented as a default:*
  the compiler checks the rule only on request. A library-internal prefix must
  also be a readable word, with `idstd` the one allowed exception (decided
  2026-12-11: names are read, not decoded).
- **Keywords** cannot be names (E0312): `int word float bool string bytes void
  true false if else while for loop break return never chain blank export import
  mut func pure struct native asm sender receiver given then prints eprints calls
  stdin traps timeout`. A keyword may be one piece of a longer name.
- **Integer literals** are decimal, hexadecimal (`0x`) or binary (`0b`); the base
  is a spelling, not part of the value. There is no octal form, no digit
  separator and no sign: `-1` is the operator `-` applied to `1`. A literal must
  fit 64 bits (E0107). A literal that does not fit `int` has type `word`, and may
  not be stored into an `int` (E0608).
- **Float literals** have a point with a digit on each side, an exponent (`e` or
  `E`, optional sign, at least one digit), or both: `1.5`, `6.02e23`, `2e10`. An
  exponent makes a literal a float. An exponent without digits is E0103; a
  literal that rounds to infinity is E0104. The value is the correctly rounded
  binary64 nearest the text.
- **String literals** are double-quoted. Escapes: `\n`, `\t`, `\\`, `\"`, `\xHH`
  with exactly two hex digits (E0108 otherwise), and a backslash with one to three
  octal digits. A string cannot hold a NUL byte, so `\0` and `\x00` are errors.
- **Separators are required.** Every statement ends with `;`, and `,` separates
  every parameter, argument, list element and case value. A missing one is
  E0101, reported after parsing; `idc --fix` inserts it.

<!-- ex: missing-semicolon rejects E0101 -->
```id
main(int argc, string[] argv) {
  int x = 1
  print(x);
} return int 0;
```

<!-- ex: lexical -->
```id
#!/usr/bin/env idrun
// A comment runs to the end of its line.

escape_codes(int pick) {
  string text = "\t\n\x41\101\\\"";
  int code = character_code_at(text, pick);
} return int code;
(0):(9)
(2):(65)
(3):(65)
(6):(-1)
```

<!-- ex: literal_too_wide rejects E0608 -->
```id
too_wide(int value) {
  int limit = 3000000000;
  int result = value + limit;
} return int result;
(1):(1)
(0):(0)
```

## 2. Programs

A program is one file or one directory tree. Every top-level item is a function,
a `struct` declaration or a `native`/`asm` declaration; there is no other
top-level code.

- **Three functions per file** (E0203). A `struct` has a file of its own, with
  nothing else in it (E0625).
- **The entry point** is `main(int argc, string[] argv)`. Its `int` result is the
  process exit status. `argv[0]` is the program name, whose spelling is not
  specified.
- **Constants** live in one file named `conf.id` at the root of the project
  (E0707 below the root): declarations of `int`, `word`, `float`, `string` or
  lists of those, initialised to literals, read anywhere as `(import NAME)`. A
  directory used on its own reads the `conf.id` of its nearest enclosing root.
  A list constant cannot be changed: a write traps.
- **Files and directories** say what they hold. A generic name (`util.id`) is
  E0702; a file named like its directory E0703; a directory named like its parent
  E0704; a numbered copy E0705; a blank file E0708; an empty directory E0709; a
  file with only comments E0710.

<!-- ex: hello -->
```id
main(int argc, string[] argv) {
  if(argc != 2) {
    print("usage: " + argv[0] + " NAME");
  } else {
    print("hello, " + argv[1]);
  }
} return int 0;
(1, ["prog"]):(0) then prints:("usage: prog NAME\n")
(2, ["prog", "ada"]):(0) then prints:("hello, ada\n")
```

<!-- ex: four_functions rejects E0203 -->
```id
first_step(int value) {
  int result = value * 2 + 1;
} return int result;
(1):(3)
(2):(5)

second_step(int value) {
  int result = value * value - 1;
} return int result;
(1):(0)
(2):(3)

third_step(int value) {
  int result = (value + 4) / 2;
} return int result;
(0):(2)
(2):(3)

fourth_step(int value) {
  int result = value % 3 + value;
} return int result;
(1):(2)
(4):(5)
```

<!-- ex: constants conf.id -->
```id
int line_width = 80;
int[] tab_stops = [4, 8];
```

<!-- ex: constants layout.id -->
```id
fits_after_tab(string text) {
  int indent = (import tab_stops)[1];
  bool fits = indent + len(text) <= (import line_width);
} return bool fits;
("short"):(true)
("this line is far too long to fit after a tab stop of eight columns in eighty"):(false)
```

## 3. Types

| type | meaning |
| --- | --- |
| `int` | 32-bit two's complement integer |
| `word` | 64-bit two's complement integer; also an address in the flat store (section 9) |
| `float` | IEEE-754 binary64 |
| `bool` | `true` or `false` |
| `string` | an immutable sequence of bytes, never containing a NUL |
| `bytes` | a growable sequence of octets 0 to 255, which may contain 0 |
| `void` | no value; only a return type |
| `T[]` | a list of `T`; lists nest |
| a struct | a named record of one to three fields |
| `func(T1, T2) return R` | a function value (section 5) |
| `sender(T)`, `receiver(T)` | the two ends of a channel (section 11) |
| `shared(T)`, `worker(R)` | a value several threads change, and a running thread (section 11; decided, not yet implemented) |

Widths are promises: `int` is 32 bits on every target.

A type is a meaning given to bits, and it determines how a value may be used.
*Decided, not yet implemented:* every type, `bool`, `int`, `word` and `bytes`
included, is decomposable to first principles: its representation and its
operations are readable in `id`, down to the bits, and are not a compiler black
box. A developer declares a new type the same way. The same holds for functions:
nothing intrinsic is a black box. (decided 2026-12-11: determinability; the
inconsistent behaviour of built-in types came from types not defined this way.)

**One name, one type.** A variable name has one type across the whole program,
every file and the standard library included (E0303). `count` cannot be an `int`
in one function and a `string` in another.

<!-- ex: one_name_two_types rejects E0303 -->
```id
double_count(int count) {
  int result = count * 2 + 1;
} return int result;
(1):(3)
(0):(1)

label_count(string count) {
  string result = "count " + count;
} return string result;
("a"):("count a")
(""):("count ")
```

### 3.1 Numeric conversions

*Decided, not yet implemented:* a conversion that is lossless, so that it can
be reversed without doubt, is implicit. A conversion that can lose information
is explicit, written as a call whose name states the scheme used (rounding up or
down, truncation, modulus, and so on). Narrowing a `word` to an `int` is such a
named function, never implicit. (decided 2026-12-12: this resolves the conflict
between "lossless implicit" and the compiler's word to int narrowing.)

What the compiler does today: `int` widens to `word` implicitly, and mixing
`int` and `word` in one operation widens to `word`. A declaration or assignment
may still narrow a `word` into an `int`, which wraps; that is the behaviour the
decision above removes. An argument and a return clause may not narrow (an error
without a code yet). Mixing an integer with a `float` widens to `float`.

*Undecided:* whether `int` to `float` is implicit, how signed and unsigned
readings of one width convert, and what a conversion of NaN or of an
out-of-range value yields.

<!-- ex: conversions -->
```id
widen_sum(int small, word big) {
  word wide = small;
  word total = wide + big;
  string text = "total " + total;
} return string text;
(1, 2):("total 3")
(-1, 4294967296):("total 4294967295")
```

### 3.2 Integers

`int` and `word` arithmetic wraps modulo 2^32 and 2^64. *Decided, not yet
implemented:* plain integer arithmetic traps on overflow instead. Wrapping
happens only in a dedicated wrapping integer type, and the wrapping is explicit
and clear where it is written; converting the wrapping type to `int` is lossy
(section 3.1). (decided 2026-12-11: wrapping is lossy and lossy operations must
be named; it existed only for C parity.) `/` truncates toward
zero and `%` takes the sign of the dividend. Division or remainder by zero
traps, and so does `MIN / -1`. For a value of width W, a shift by a negative
count traps, and a shift by W or more gives 0 (or -1 for `>>` of a negative
value). `>>` is arithmetic; the logical shift is `ushr`, and the unsigned
readings of `/ % <` are `udiv`, `umod`, `ult`. Operations that trap instead of
wrapping are `add_checked`, `sub_checked` and `mul_checked`.

<!-- ex: integers -->
```id
wrap_demo(int left, int right) {
  int sum = left + right;
  int quotient = left / right;
  int remainder = left % right;
} chain (int left, int right) {
  int[] results = [sum, quotient, remainder];
} return int[] results;
(2147483647, 1):([-2147483648, 2147483647, 0])
(-7, 2):([-5, -3, -1])

shift_demo(int value, int count) {
  int shifted_left = value << count;
  int shifted_right = value >> count;
  int logical = ushr(value, count);
} chain (int value, int count) {
  int[] results = [shifted_left, shifted_right, logical];
} return int[] results;
(1, 35):([0, 0, 0])
(-8, 1):([-16, -4, 2147483644])

spelling_demo(int pick) {
  int[] spellings = [255, 0xff, 0b11111111];
  int chosen = spellings[pick];
} return int chosen;
(0):(255)
(2):(255)
```

### 3.3 Floats

`float` has IEEE-754 arithmetic. `%` on a float is an error. A float is
converted to text with six significant digits, trailing zeros dropped, and an
exponent beyond that range (`1.23457e+08`); `1.0 / 0.0` is `inf`. Four builtins
move between a float and its bits: `bits_of_float`, `float_of_bits`,
`bits32_of_float`, `float_of_bits32`.

<!-- ex: floats -->
```id
scaled_ratio(float numerator, float denominator) {
  float ratio = numerator / denominator;
  float scaled = ratio * 1.5e2;
} return float scaled;
(1.0, 4.0):(37.5)
(3.0, 2.0):(225.0)

described_mean(float first, float second) {
  float mean = (first + second) / 2.0;
  string text = "mean " + mean;
} return string text;
(2.0, 2.0):("mean 2")
(0.1, 0.2):("mean 0.15")
```

### 3.4 Booleans

Comparisons and `&& || !` yield `bool`; `&&` and `||` short-circuit. A `bool`
joined to a string reads `true` or `false`.

**The return type carries the meaning.** A function that answers yes or no
returns `bool`. A function that succeeds or fails returns a status type whose
values are named, never an `int` or `bool` code whose meaning a caller must
know. A change to what a result means changes its type, so every caller that
relied on the old meaning stops compiling. *Decided, not yet implemented:*
status types with named values.

*Decided, not yet implemented:* `bool` is its own type, defined in `id`
(section 3). A condition must be a `bool`, and a `bool` becomes a number only
through a readable function. (decided 2026-12-11: follows from types being
defined from first principles.) Today an `int` condition means "not zero", and
`true` and `false` convert to `1` and `0`.

### 3.5 Strings and bytes

A `string` is immutable; `+` with a string on either side builds a new string,
converting the other operand. `==` compares contents. `len` counts bytes; there
is no character type. `character_code_at(s, i)` is the byte at `i`, or `-1`
outside the string. `str_sub(s, i, n)` copies a span and traps if the span is
not inside `s`. A NUL byte that would enter a string traps, so binary data goes
in `bytes`.

A `bytes` holds octets that may be 0. A list literal in a `bytes` position is a
byte literal. Indexing outside the buffer traps, and storing a value outside 0
to 255 traps rather than truncating. `bytes` and `string` are not comparable,
and `+` does not take a `bytes`.

<!-- ex: text -->
```id
rotate_text(string text) {
  int size = len(text);
  string first = chr(character_code_at(text, 0));
  string rotated = str_sub(text, 1, size - 1) + first;
} return string rotated;
("abc"):("bca")
("a"):("a")

join_label(string name, int count) {
  string label = name + ": " + count;
  bool same = label == "items: 3";
  string result = label + " " + same;
} return string result;
("items", 3):("items: 3 true")
("x", 0):("x: 0 false")
```

<!-- ex: byte_buffers -->
```id
append_zero(mut bytes buffer) {
  push(mut buffer, 0);
  int last = buffer[len(buffer) - 1] + len(buffer);
} return int last;
([1, 255]):(3)
([]):(1)

byte_total(bytes buffer) {
  mut int total = 0;
  for (mut int index = 0; index < len(buffer); index = index + 1) {
    total = total + buffer[index];
  }
} return int total;
([1, 255, 0]):(256)
([]):(0)
```

### 3.6 Lists

`[a, b, c]` builds a list. A list literal has no type of its own: it takes the
type of the slot it goes into, and every element is checked against it. `xs[i]`
reads and `xs[i] = v` writes; both trap outside `0 <= i < len(xs)`. `push`
appends, `pop` removes the last element and traps on an empty list. Lists grow
only by `push`.

*Decided, not yet implemented:* assigning a list copies it, so two names never
share one list. The copy is copy-on-write: the lists are shared until one side
writes, and a write copies only the level written, so the program always sees
deep-copy behaviour. Today, assignment shares the list.

### 3.7 Structs

`struct NAME { TYPE field; ... }` declares a record of one to three fields
(E0620), in a file of its own. A field is a scalar, a string, another struct, or
a list of those; never a function value, and a struct may not contain itself
(E0627). Two structs with the same field names and types are one struct
(E0626). `Point(1, 2)` builds one and only initialises a declaration; its
arguments contain no calls (E0607). `p.x` reads a field and `p.x = v` writes one.
A struct is not compared, printed or used as an operand; its fields are. A
struct has no defined memory layout.

<!-- ex: structs point_type.id -->
```id
struct Point {
  int across;
  int down;
}
```

<!-- ex: structs moving.id -->
```id
shift_point(mut Point point, int delta) {
  point.across = point.across + delta;
} return void;
(Point(1, 2), 3):(Point(4, 2))
(Point(0, 0), 0):(Point(0, 0))

shifted_across(int start, int delta) {
  mut Point point = Point(start, 0);
  shift_point(mut point, delta);
  int result = point.across;
} return int result;
(1, 2):(3)
(5, 0):(5)
```

## 4. Declarations and `mut`

`TYPE NAME = VALUE;` declares a local, visible from its declaration to the end
of its block (E0307 outside). A function's return clause sees the body's
top-level declarations. A local declared and never read is E0410.

**Immutable by default.** A variable or parameter cannot be reassigned or
changed unless it is declared `mut`, and every route by which a `mut` value can
change is marked where it happens:

- A changeable local: `mut int[] squares = [];`. A loop counter that steps is
  `mut` too.
- A parameter whose argument the function changes is `mut` (`fill(mut int[]
  xs)`), and the call says so: `fill(mut squares)`. A read-only pass has no
  marker. Builtins that change an argument take it the same way: `push(mut xs,
  1)`.
- List elements and struct fields take the mutability of their container: `xs[i]
  = v` needs `xs` to be `mut`.
- A `mut` argument passes by reference, whatever its type. When one variable is
  passed both `mut` and plain in one call, the plain one is copied, so no
  callee sees a write in mid-call.
- A parameter the function only reassigns, without the caller seeing it, is
  copied into a `mut` local instead of being `mut`.
- A `chain` header restates the parameters exactly, `mut` included.

*Decided, not yet implemented:* every violation of these rules is an error.
Today the compiler accepts `mut` everywhere it belongs and reports missing
markers only on request.

**Exports.** `export TYPE NAME = VALUE;` inside a function declares a
program-wide variable, created when that function runs; it is read anywhere as
`(import NAME)`. Reading an export before its function has run traps. An
export that is changed is declared `export mut`, and an import that changes it
says `(import mut NAME)`; a store through a plain import is E0655. *Decided, not
yet implemented:* mutable globals and mutable exports are not allowed: an export
is immutable after initialisation, and `export mut` goes. (decided 2026-12-11: an
importer cannot know a mutable import's incoming value or what changed it.)
State that several threads change is a `shared(T)` value (section 11).

<!-- ex: mutation -->
```id
fill_squares(mut int[] squares, int count) {
  for (mut int index = 0; index < count; index = index + 1) {
    push(mut squares, index * index);
  }
} return void;
([], 3):() then ARG[0]:([0, 1, 4])
([7], 1):() then ARG[0]:([7, 0])

squares_total(int count) {
  mut int[] squares = [];
  fill_squares(mut squares, count);
  int total = squares[0] + squares[count - 1];
} return int total;
(3):(4)
(4):(9)
```

<!-- ex: import_store rejects E0655 -->
```id
table_setup() {
  export mut int[] table = [1, 2, 3, 4];
} return void;
():() then (import table)[3]:(4)
():() then len((import table)):(4)

table_bump(int index) {
  (import table)[index] = 7;
} return void;
given table_setup (3):() then (import table)[3]:(7)
given table_setup (0):() then (import table)[0]:(7)
```

## 5. Functions and function types

```
NAME(TYPE param, ...) {
  BODY
} return TYPE VALUE;
```

The return clause is `return void;`, or `return TYPE NAME;` or `return TYPE
LITERAL;`: a name or a literal, never an expression (E0206). An early `return
NAME;`, `return LITERAL;` or `return;` leaves the function from inside its body,
with the same shape. `} return void export NAME;` states that the function
exists to initialise the export `NAME`, which its own body must declare.

A function that never returns ends `} never;` instead. Its last top-level
statement is a `loop` or a call to another never function (E0111); it has no
`return` (E0114); a function that cannot reach its end must be declared never
(E0113); a call to a never function is the last statement of its block (E0112).
`main` may be a never function. A never function needs no test cases.

<!-- ex: never_returns -->
```id
serve_forever(int start) {
  mut int ticks_seen = start;
  loop {
    ticks_seen = ticks_seen + 1;
  }
} never;

main(int argc, string[] argv) {
  print("starting");
  serve_forever(argc);
} never;
```

<!-- ex: return_expression rejects E0206 -->
```id
grow(int value) {
  int doubled = value * 2;
} return int doubled + 1;
(1):(3)
(0):(1)
```

**Function values.** `func(T1, T2) return R` is a type whose values are named
top-level functions written in `id`; there are no lambdas, and a builtin is not
a value. A function's name where a value is expected denotes it, and its
signature must match the type exactly, `mut` per parameter included; there is
no conversion between function types. A function value may be a parameter, a
local or an export, and nothing else: not a list element, not a return type, not
an operand, not a condition, not a builtin's argument. A call through a value is
checked against its type like any call.

**Closures.** `bind(NAME, v1, ..., vk)` fixes the leading `k` parameters of
`NAME` and yields a function value taking the rest. The values are captured
once, by value, when `bind` runs; a captured list is a locked copy. A list of
lists and a struct cannot be captured.

<!-- ex: function_values apply.id -->
```id
triple(int value) {
  int result = value * 3 + 1;
} return int result;
(1):(4)
(2):(7)

apply_twice(func(int) return int step, int start) {
  int first = step(start);
  int second = step(first);
} return int second;
(triple, 1):(13)
(triple, 0):(4)

scaled_sum(int factor, int value) {
  int result = factor * value + factor;
} return int result;
(2, 3):(8)
(3, 0):(3)
```

<!-- ex: function_values closure.id -->
```id
apply_bound(int factor, int start) {
  func(int) return int step = bind(scaled_sum, factor);
  int result = apply_twice(step, start);
} return int result;
(2, 1):(10)
(1, 0):(2)
```

**Pure functions.** `pure` before a function's name is a promise the compiler
proves: the function writes no export (E0801), does no I/O and reads no clock or
store (E0802), calls only pure functions (E0803), reads no export a function
writes (E0804), and calls a function value only through a `pure` parameter
(E0805). A `pure func(...)` parameter accepts only pure functions (E0806). A pure
function may still trap, allocate, and run forever.

<!-- ex: pure_functions -->
```id
pure square_plus(int value) {
  int result = value * value - 3;
} return int result;
(2):(1)
(0):(-3)

pure sum_mapped(pure func(int) return int step, int[] values) {
  mut int total = 0;
  for (mut int index = 0; index < len(values); index = index + 1) {
    total = total + step(values[index]);
  }
} return int total;
(square_plus, [1, 2]):(-1)
(square_plus, []):(0)
```

<!-- ex: impure_pure rejects E0802 -->
```id
pure noisy_square(int value) {
  print(value);
  int result = value * value + 1;
} return int result;
(2):(5) then prints:("2\n")
(0):(1) then prints:("0\n")
```

**Effects.** *Decided, not yet implemented:* there is one effect set: writing an
export, doing I/O, reading a clock or the store, calling a function value,
trapping, allocating and running forever. Each marker (`pure`, `ct` and any
later one) names a subset of that set that the function may use, and the
compiler proves the function stays inside it. (decided 2026-12-12: one set, so
markers cannot contradict each other.)

**Constant-time functions.** In a function marked `ct`, every parameter is
secret unless marked `public`. It may not branch on, index with, divide by, or
shift by a secret, pass a secret where a public value is expected, and it calls
only `ct` functions (E0821 to E0828).

**Foreign functions.** A `native` declaration names a function implemented
outside `id`, with a signature in `id` types and no body; an `asm` function is
written for a named platform. The compiler cannot see inside either, so what a
`native` does with its arguments is declared on it: `borrows` (the argument is
not kept after the call), `keeps` (it is kept) and `fresh` (the result is a new
block the caller owns). These promises are believed, not proved.

*Decided, not yet implemented:* `native` and `asm` are the per-platform layer
for the LLVM target. One function may have several bodies, all with the same
name, each tagged with the platform triple or triples it serves; all bodies
share the same test cases. Building for a platform that lacks a body is a
compile error listing every function missing one. The C backend is temporary: it
builds the bootstrap and is compared against the LLVM output. (decided
2026-12-11: the platform layer must be readable and checked, not implicit.)

*Decided, not yet implemented:* all platform bodies of one function share its
test cases. Where a platform's expected output must differ, the case gives a
per-platform expected value. Every such case is listed in a divergence list
that the compiler can print, so the platform versions can be compared side by
side and checked for congruence (same meaning, different platform detail).
Cases for a platform the build machine cannot run are reported as not run,
never as passed. (decided 2026-12-11: a divergence must be visible, and an
unrun case must not look like a pass.)

## 6. Statements and limits

| statement | actions |
| --- | --- |
| a declaration, an assignment, a call | 1 |
| `if (COND) { ... }`, and each `else` | 1 each |
| `while (COND) { ... }` | 1 |
| `for (INIT; COND; V = V + K) { ... }` | 1 |
| `loop { ... }` | 1 |
| `blank;` | 1 |
| `return`, `break` | 0 |

**Three actions per block** (E0201). **Two levels of nesting** of `if`, `while`,
`for` and `loop` (E0202). A function too long for one block continues with
`} chain (SAME PARAMETERS) {`, a new segment of up to three actions in which
everything declared earlier is still in scope; the function and its chain
segments are one function. A chain follows a segment of exactly three actions
(E0204), and `blank;` pads a segment only when the chain's first statement is an
`if`/`else` that would not fit. *Decided, not yet implemented:* a chain may
follow a segment of one to three actions, and `blank` goes away.

`for (INIT; COND; V = V + K) { BODY }` means `INIT; while (COND) { BODY V = V +
K; }`; its counter exists only inside the loop. *Decided, not yet implemented:*
a `while` whose last statement steps its counter, and whose counter is dead
after the loop, is an error: it is a `for`. `break;` leaves the innermost
`while` or `for` (E0109 outside one); a `loop` has no exit, so a `break` whose
innermost loop is a `loop` is E0110.

**Expression shape.** An argument holds at most one level of nested call:
`f(g(x))`, never `f(g(h(x)))` (E0205); name the inner result. A comparison and a
bitwise operator in one expression must be parenthesised (E0601). Operands and
arguments are evaluated left to right.

<!-- ex: too_many_actions rejects E0201 -->
```id
four_steps(int start) {
  int next = start + 1;
  int doubled = next * 2;
  int offset = doubled - start;
  int squared = offset * offset;
} return int squared;
(1):(9)
(2):(16)
```

<!-- ex: too_deep rejects E0202 -->
```id
deep_count(int[] values) {
  mut int total = 0;
  for (mut int index = 0; index < len(values); index = index + 1) {
    if(values[index] > 0) {
      if(values[index] < 10) {
        total = total + 1;
      }
    }
  }
} return int total;
([1, 20, 3]):(2)
([]):(0)
```

<!-- ex: nested_calls rejects E0205 -->
```id
grow(int value) {
  int result = value * 2 + 1;
} return int result;
(1):(3)
(0):(1)

grow_thrice(int value) {
  int result = grow(grow(grow(value)));
} return int result;
(0):(7)
(1):(15)
```

<!-- ex: bitwise_mix rejects E0601 -->
```id
has_bit(int flags) {
  int result = flags & 4 == 4;
} return int result;
(4):(1)
(3):(0)
```

<!-- ex: early_exit -->
```id
first_even(int[] values) {
  int none = -1;
  for (mut int index = 0; index < len(values); index = index + 1) {
    if(values[index] % 2 == 0) {
      int found = values[index];
      return found;
    }
  }
} return int none;
([3, 4, 6]):(4)
([1]):(-1)

count_until_zero(int[] values) {
  mut int seen = 0;
  while(seen < len(values)) {
    if(values[seen] == 0) {
      break;
    }
    seen = seen + 1;
  }
} return int seen;
([5, 0, 2]):(1)
([1, 2]):(2)
```

<!-- ex: loop_scope rejects E0307 -->
```id
last_index(int[] values) {
  for (mut int index = 0; index < len(values); index = index + 1) {
    print(values[index]);
  }
} return int index;
([1]):(1) then prints:("1\n")
([]):(0)
```

## 7. Inline test cases

A function is finished when its cases pass. Cases follow the return clause, one
per line, and are part of the function: the program does not build unless every
case passes.

- **Cases are examples for readers and evidence of behaviour**, on the model of
  a programming-contest problem: inputs, expected output and a performance
  bound. *Decided, not yet implemented:* the bound that matters is scaling
  (big-O in a stated input size); absolute time and memory limits are sanity
  limits that stop the runner from hanging. A case that would pass whatever the
  function did is refused. Every runtime bug, once fixed, gets a case (a
  conformance test for a compiler-output bug) that fails without the fix, so no
  bug occurs twice. (decided 2026-12-11: cases are the evidence that a function
  is finished.)
  *Decided, not yet implemented:* a case's performance bound is a scaling
  claim, big-O in a named input size. The runner checks it by running the
  function at several input sizes and fitting the growth, so a case is a family
  of inputs, not one point. Memory scaling and time scaling are both checked.
  (decided 2026-12-11: one measured point proves nothing about growth.)
- **At least two cases per function**, `main` included (E0501). A never
  function needs none.
- **The form** is `(ARGUMENTS):(EXPECTED)`, each a tuple of literals (E0506). A
  function value argument is written as the function's name. In a case only, a
  list may be written `[V; N]` (N copies of V) and lists may be joined with `+`.
- **Module state.** `given SETUP` or `given SETUP(LITERALS)` runs a function
  before the call; `given SETUP(...) = (VALUE)` also checks what it returned.
  `given NAME { ... }` applies one setup to a block of cases. `(import NAME)` is
  an export's value as a case argument.
- **Checks after the call.** `then CHECK:(VALUE)` calls a function and compares
  its result; `then (import NAME)[i]:(VALUE)` and `then len((import
  NAME)):(VALUE)` read an export; `then ARG[i]:(VALUE)` reads a list argument
  after the call; `then prints:("TEXT")` and `then eprints:("TEXT")` compare
  output; `then calls ...` checks the calls made; `then traps:("TEXT")` expects a
  trap whose message contains `TEXT`.
- **Inputs and limits.** `stdin "TEXT"` gives the case its standard input.
  Each case has a time limit of two seconds unless it states `timeout N`.
  `[time:O(...), mem:O(...)]` states how the cost grows with an input.
- A case may not repeat an earlier one (E0502); the other E05 errors name each
  way a case can be malformed.

<!-- ex: traps -->
```id
checked_ratio(int numerator, int denominator) {
  if(denominator < 0) {
    fail("negative denominator");
  }
  int result = numerator / denominator;
} return int result;
(7, 2):(3)
(7, 0):() then traps:("division by zero")
(7, -1):() then traps:("negative denominator")
```

<!-- ex: module_state -->
```id
counter_setup() {
  export mut int[] counter = [0];
} return void;
():() then (import counter)[0]:(0)
():() then len((import counter)):(1)

counter_add(int amount) {
  (import mut counter)[0] = (import counter)[0] + amount;
} return void;
given counter_setup (2):() then (import counter)[0]:(2)
given counter_setup given counter_add(5) (1):() then (import counter)[0]:(6)
```

<!-- ex: untested rejects E0501 -->
```id
grow(int value) {
  int result = value * 2 + 1;
} return int result;
(1):(3)
```

## 8. Uniqueness

Every concept is written once, in one place, so a reader never has to compare
two copies.

- **One name, one function.** A function name is defined once in the whole
  program, the standard library included (E0401), and cannot be a builtin's name
  (E0404) or a variable's (E0308).
- **One name, one type** (section 3).
- **No duplicate logic.** Two functions with the same signature and the same
  logic are one function written twice, whatever their names (E0402). The
  comparison ignores the names of parameters and locals. The same holds for
  functions that differ only in an imported value (E0405) or only in the values
  of their literals (E0407). When the other copy is in the standard library, the
  program's copy is the one to delete.
- **No empty functions.** A function that only returns a constant is a constant,
  and belongs in `conf.id` (E0403). A function that only forwards to another
  (E0406), or that is one operation on its inputs (E0408), is written at its
  call sites instead. An operation that cannot change its value (`x + 0`) is
  E0409. *Decided, not yet implemented:* a forwarder is still refused except
  when what it adds is fixing an argument to a named constant from `conf.id`
  (decided 2026-12-11: the constant's name carries the meaning, so it is not an
  alias; a fixed choice is meaning, an alias is not).
- *Decided, not yet implemented:* chain segments obey the same rule as
  functions: no segment may duplicate a function or another segment. Functions
  are compared with their chain markers removed, so where a function is split
  never makes two copies of the same logic different.

<!-- ex: duplicate_logic rejects E0402 -->
```id
area_of(int width, int height) {
  int inner = width * height;
  int result = inner + width;
} return int result;
(2, 3):(8)
(0, 5):(0)

surface_of(int across, int down) {
  int product = across * down;
  int total = product + across;
} return int total;
(2, 3):(8)
(1, 1):(2)
```

<!-- ex: one_operation rejects E0408 -->
```id
double_of(int value) {
  int result = value + value;
} return int result;
(1):(2)
(3):(6)
```

<!-- ex: constant_function rejects E0403 -->
```id
newline_code() {
} return int 10;
():(10)
():(10) then prints:("")
```

## 9. Memory and safety

- **Every access is checked.** List, string and `bytes` indexing, spans, `pop`
  of an empty list and flat-store access outside the store trap. No build of a
  program drops these checks.
- **No undefined behaviour.** Every operation either has a defined result or
  traps: overflow wraps (*decided, not yet implemented:* overflow traps, and
  only the wrapping type wraps, section 3.2), shifts are defined for every count, and evaluation
  order is fixed.
- **Every variable owns its value.** A value moves at its last use and is
  copied at any other use, so no two variables ever hold the same value. It is
  freed right after its last use. The caller frees what a function returns,
  after using it, and frees an argument once its own variable is no longer
  used; a callee never frees its parameters. No syntax marks any of this,
  freeing never causes a use after free, and what is freed is the same on
  every target. Tooling shows ownership (`idc --lower` prints where each value
  moves, is copied and is freed); the source never states it. (decided
  2026-12-12.) *Decided, not yet implemented:* today the compiler frees a
  value it can prove unreachable at the end of the scope that made it, and
  keeps anything it cannot prove.
- **The flat store.** `alloc(n)` reserves `n` bytes and returns a nonzero,
  8-aligned `word` address; `peek8/16/32/64` and `poke8/16/32/64` read and write
  little-endian, checked against the store's extent. The store is the one place
  for raw layouts; a struct is never one.
- **Goal:** the control over memory that C gives, with the safety Rust gives.

**Inferred contracts** (decided 2026-12-11: the compiler writes the facts it
proves into the source).

- `--fix` writes the facts the compiler proves, preconditions and store
  invariants, into the source as contracts.
- A store invariant is a fact about stored memory, for example that every next
  pointer stored in an arena points into the arena. It is checked at every
  place that writes that memory, and readers may then assume it. The compiler
  may infer store invariants.
- A guess mark is a visible mark on an inferred contract, present exactly when
  the compiler picked one fact among several that would all prove the code. A
  contract the compiler derived with no such choice carries no mark.
  Developer-written contracts carry no mark. The spelling of the mark is not
  decided.
- A guess can be accepted by hand. Accepting replaces the guess mark with the
  name of who approved it, so the mark always shows who approved the contract.
- A tool lists the unreviewed guesses, and a review tool accepts them.
- An approval is signed (decided 2026-12-12). Signatures use SLH-DSA
  (`idstd` `core/data/crypt/slhdsa`) and live in a side file next to the
  source; the approver's name is in the source. The compiler refuses a name
  whose signature is missing or invalid.
- Each person generates their own key. Each project commits a trusted-keys
  file, which by default holds only the committer's own key. A key is revoked
  by a revoke message signed with that key; revocations live in the trusted-keys
  file and take effect at the next build. The revoke message is produced when
  the key is created and kept offline by its owner.
- A sign-off notice is off by default. When on, the compiler injects it into
  standard output, naming the individual or group who signed off.
- Signatures and proof certificates are checked in the full gate; the edit loop
  reuses their results by content hash.

**Proofs, unproved values, platform model** (decided 2026-12-11: proofs
replace runtime checks).

- An access the compiler proves safe carries no runtime check, so proved code
  runs at C and Rust speed. A runtime check remains only where a fact depends on
  outside input (file contents, arguments, results from the operating system),
  and it is placed once, where that data enters the program.
- Values from code the compiler cannot prove (raw memory, results of native and
  asm code) have types distinct from the safe types, so an unproved value cannot
  flow silently into safe code.
- The behaviour of native and asm instructions is described by a per-platform
  model file committed to the repository. The model is calibrated by running on
  that platform, and the calibration result is the committed file. Proofs about
  native and asm results use that model.
- Proofs are checked by a small checker written in `id`, not by outside solvers
  (decided 2026-12-12).
- Memory facts are reasoned about with typed views plus extent facts, combined by
  separation logic inside the compiler. No new syntax is added for it (decided
  2026-12-12).

## 10. Errors

**Traps.** A trap writes one line, `id: MESSAGE`, to standard error and ends the
process with status 1, except in a spawned worker (section 11). It cannot be
caught; `id` has no exceptions.
`fail(MESSAGE)` is the program's own trap, for a state the caller should not
have reached; a recoverable condition is a return value. Trap messages are part
of the language.

**Compile errors** are reported by class. `id` has no warnings: a program is
accepted or refused. *Decided, not yet implemented:* the compiler still emits
warnings (for example a missing `mut`); each check becomes an error once its
rule is current, and the `mut` check goes first. (decided 2026-12-11: a program
is accepted or refused; 2026-12-12: per check, not one migration.)

| class | what it covers |
| --- | --- |
| E01 | tokens and syntax: literals, brackets, `break`, `loop`, `never` |
| E02 | shape: actions per block, nesting, functions per file, chains, nested calls, return clauses |
| E03 | names and scope: undefined, duplicate, out of scope, one name one type, words, keywords |
| E04 | uniqueness: duplicate names and logic, constants, forwarders, one-operation functions, no-op operations, unread locals |
| E05 | test cases: count, form, setups, checks, limits |
| E06 | types: operands, arguments, returns, conversions, structs, function values, `bytes`, `bool`, imports |
| E07 | files and directories |
| E08 | purity, channels and actors, constant-time code, foreign boundaries |

**Diagnostics name the fix.** Every error gives its location, what is wrong,
why the rule exists, and the edit that fixes it. A follow-on error caused by
another is tagged as such, not hidden.

## 11. Concurrency

There are never any locks in the language. Threads share data in three ways:
typed channels, pure functions run over a list, and `shared(T)` values changed
only by named change functions. Threads are operating-system threads.

- **Values cross threads by ownership** (section 9): a value handed to another
  thread moves if this is its last use and copies otherwise.
- **Channels.** `chan_new(N)` makes a channel of capacity `N` and answers its
  `receiver(T)`; `chan_sender(r)` answers a `sender(T)` for it. `chan_send`
  sends, `chan_wait` waits and answers `1` when a message is ready, and
  `chan_take` takes it; taking from an empty channel traps. A channel end is
  closed when it is freed. A message is never a `word` (an address means
  nothing in another thread, E0809), a function value or `void` (E0810).
- **Workers.** `actor NAME(...)` declares a function that runs on its own
  thread; `spawn(NAME, ARGS...)` starts it (E0811) with `int`, `sender` and
  `receiver` arguments only (E0812), and `actor_join` waits for its result.
- **Pure maps.** A pure function may be run on many threads at once over a
  list with `thread_map`.

*Decided, not yet implemented:*

- **Shared values.** `shared(T) s = VALUE;` declares a value several threads
  change; copying the handle shares the value. `change(s, f, ARGS...)` runs the
  change function `f` on the value, whole, in one order with every other change
  to it, and answers `f`'s result. `read(s)` answers the value as of the last
  finished change, read-only, without a lock, and valid until the reading
  function returns; that function may not wait on a thread or channel after
  the `read`. A change argument may not be derived from a `read` of the same
  value: the arithmetic belongs in the change function.
- **Change functions.** A change function's first parameter is `mut T`. It
  changes nothing else, does no I/O, never waits, and has no `while` and no
  recursion, so every change ends.
- **Workers.** `spawn` answers a `worker(R)` and accepts any argument; `join`
  waits for its result, and a worker not joined is joined when the function
  that spawned it returns. `actor` and `actor_join` go. A channel ends when its
  last sender is gone: `chan_wait` then answers `0` once it is empty, and a
  channel may have several receivers.
- **Traps.** A trap in `main` ends the program. A trap in a spawned worker ends
  only that worker: its values are freed, a change it had not finished is
  discarded, and `join` on it answers the failed status. A trap inside a pure
  function under `thread_map` fails the whole map at its caller. A trap in a
  change function discards that change and is raised in the thread that called
  `change`.

*Undecided:* a real-time tier, closures run on other threads, and whether a pure
function may change a list argument.

<!-- ex: actors summing.id -->
```id
actor sum_inbox(receiver(int) inbox, int expected) {
  mut int total = 0;
  for (mut int seen = 0; seen < expected; seen = seen + 1) {
    int ready = chan_wait(inbox);
    total = total + chan_take(inbox) * ready;
  }
} return int total;
given mailbox_setup ((import mailbox), 2):(3)
given mailbox_setup ((import mailbox), 1):(1)

send_range(sender(int) outbox, int count) {
  mut int sent = 0;
  for (mut int value = 1; value <= count; value = value + 1) {
    sent = sent + chan_send(outbox, value);
  }
} return int sent;
given mailbox_setup ((import mailbox_sender), 2):(2)
given mailbox_setup ((import mailbox_sender), 0):(0)

parallel_sum(int count) {
  receiver(int) inbox = chan_new(4);
  sender(int) outbox = chan_sender(inbox);
  int worker = spawn(sum_inbox, inbox, count);
} chain (int count) {
  int sent = send_range(outbox, count);
  int total = actor_join(worker);
} return int total;
(4):(10)
(10):(55)
```

<!-- ex: actors mailbox.id -->
```id
mailbox_setup() {
  export receiver(int) mailbox = chan_new(4);
  export sender(int) mailbox_sender = chan_sender((import mailbox));
  int sent = send_range((import mailbox_sender), 2);
} return void;
():() then prints:("")
():() then eprints:("")
```

## 12. The standard library

`id` has one standard library, written in `id`, available to every program
without being named. Its names share the program's namespace, so the rules of
section 8 apply across the boundary: a program cannot reuse a library name, and a
program function that duplicates a library function is the one that goes. The
library prefixes its own internal names so they cannot collide with a
program's. What the library contains is defined by its code, not by this
document.

## 13. Deliberately unspecified

- The spelling of `argv[0]`.
- The printed spelling of NaN.
- The addresses `alloc` returns, beyond nonzero, 8-aligned and distinct.
- The origin of `ticks()`, a wrapping 32-bit millisecond count.
- What a `native` or `asm` function does, beyond its declared signature and
  promises.
