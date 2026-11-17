# How much hand-written C in idstd/host is still necessary

> **Snapshot of 2026-11-16 at idc 33a51e9b or earlier; counts are not kept current: query the tree.**

Paths: LIB = $S/g286/idstd, COMP = $S/g286/um/idc (S = the scratchpad). `[C]` = a command result, `[J]` = my judgement. Nothing was built or run. Evidence files: $S/g302/w/{natives,names,hits,dead1,dead2,libc}.txt.

## 0. Does a syscall builtin exist? NO. This changes the verdicts.

Command: `grep -rniE '\bsyscall\b' COMP --include=*.md --include=*.txt` and `grep -rnoiE 'syscall[a-z_]*' COMP/compiler COMP/runtime COMP/README.md`. COMP has no docs/ directory in the export (docs/ASM.md, SPEC.md, BACKENDS.md were not available), so the language reference itself was not readable. [C]

What the greps found:
- `COMP/runtime/io/serial.id:28` and `fail.id:42,45`: the string `"syscall"` is an x86-64 instruction inside an `asm "x86_64-unknown-linux-gnu" com1_out(word c) { "movq $1, %%rax" ... "syscall" ... } return word ret;` function. Quote: "`asm "x86_64-unknown-linux-gnu" com1_out(word c) {` ... `"syscall"` ... `} return word ret;`".
- `COMP/compiler/parse/back/tgt/c/out/builtin/syscall/emit.id:30`: `is_syscall(string name)` is the compiler's internal name for the group of word builtins, peek/poke, `ult` and `str_of_mem` (`if(is_wordfn(name) || str_in((import pokefns), name) || name == "ult" || name == "str_of_mem")`). It is a misnomer, not a system-call builtin. `wording.id:30` says so: "is_syscall is not reused -- it also counts str_of_mem". [C]
- `COMP/compiler/parse/MAP.md:5011`: "for a callee that is not a syscall" in a doc string: the same internal category. [C]
- No `asm` function exists anywhere in LIB (`grep -rln 'asm "' LIB --include=*.id` finds nothing) [C].

Consequence: Linux system calls are reachable ONLY by writing one `asm "x86_64-unknown-linux-gnu"` function per call (or one generic 6-argument asm). There is no per-OS syscall table and no aarch64 asm in the runtime tree (only x86_64 variants seen) [C for what I saw, J for "none"]. So verdict A below means "replaceable now by asm-bodied syscall wrappers on Linux x86-64 plus peek/poke on a flat buffer"; every A item still needs the per-triple asm and keeps its libc backend for macOS (clk, env, ent, flt, fs, os are also built for darwin per `backend.id`) and its .mjs for wasm. One generic `sys6(word n, word a..f) return word` asm would unlock all of A at once [J].

## 1. Every hand-written C file in LIB/host, by subsystem

Command: `find LIB -type f -regex '.*\.\(c\|h\|m\|S\|s\|cc\|cpp\)$' -not -path '*/.git/*' -exec wc -l {} +` [C]. Host total is 9,826 lines (the command's 9,832 minus 6 lines of .tests fixtures `fxoth.c/h`, `fxbe.c/h`; the earlier inventory's 9,283 excluded the 394-line `.m` and 155 flagged lines).

"Exported fns" = count of non-static function definitions, from `grep -rcP '^(?!static|typedef|extern|return|else|if|for|while|switch|case)[A-Za-z][\w ]*[ \*]\w+\(.*[){,]\s*$' LIB/host --include=*.c --include=*.m` [C]. It undercounts multi-line signatures (the headers' `extern` count is higher). The authoritative interface is the `native` declarations in `native*.id`/`nat_*.id`: `grep -rEo '^native [a-z_0-9]+' LIB/host --include=*.id` = 336 natives [C].

| Subsystem | Files (lines) | Exported fns (grep) | Natives (declared) |
|---|---|---:|---:|
| File I/O | io/fs: fs_posix.c 702, fs_tree.c 297, fs_fd.c 287, fs.h 324, fs_internal.h 38, stdio_wasi.c 66 = 1,714 | 33+18+18+5 = 74 | 3+10+13+18+15+3 = 62 |
| Sockets (no TLS; TLS is id code, see 2) | io/net/sock: sock_linux.c 379, sock_more_linux.c 553, sock.h 229 = 1,161 | 20+22 = 42 | 38 |
| Event loop | io/ev: ev_linux.c 291, ev.h 69 = 360 | 22 | 22 |
| Terminal | io/term/be: term_linux.c 58, term.h 44 = 102 | 5 | 5 |
| Time | os/clock: clk_posix.c 138, clk.h 58 = 196 | 8 | 8 |
| Process | os/proc/be: proc_linux.c 579, proc.h 217 = 796 | 28 | 28 |
| OS info | os/info: os_ident.c 381, os_res.c 188, os.h 101 = 670 | 14+9 = 23 | 23 |
| Signals | os/sig/be: sig_linux.c 191, sig.h 89 = 280 | 16 | 16 |
| Threads | os/thread/be: thr_linux.c 177, thr_serial.c 28, thr.h 42 = 247 | 4+3 = 7 | 4 |
| Environment | os/env: env_posix.c 82, env.h 54 = 136 | 5 | 5 |
| Entropy | os/ent: ent_posix.c 103, ent.h 32 = 135 | 3 | 3 |
| Float math | num: flt_posix.c 109, flt.h 77 = 186 | 4 (one-line leaf fns, grep undercounts) | 38 |
| Graphics X11 | dev/win/gfx: gfx_linux.c 861, gfx.h 212 = 1,073 | 12 | 16 |
| Graphics Cocoa | dev/win/gfx: gfx_macos.m 394 | 12 | (same 16) |
| Graphics OpenGL/GLX | dev/win/gl: gl_linux.c 533, gl.h 225 = 758 | 18 | 23 |
| Wayland helpers | dev/win/wl: wl_linux.c 677, wl.h 110, wl_none.c 31 = 818 | 23+0 | 23 |
| Audio | dev/audio: aud.c 456, aud.h 49 = 505 | 12 | 13 |
| Plugin host | dev/plugin/clap: clap.c 275, clap.h 20 = 295 | 5 | 9 |
| **Total** | | | **9,826 lines; 336 natives** |

Libraries the C files include [C]: `grep -rhoE '^#include <[^>]+>' LIB/host/dev LIB/host/io/net LIB/host/os/thread` gave X11/Xlib.h, Xutil.h, keysym.h, Xatom.h, cursorfont.h (gfx_linux.c); GL/glx.h, GL/gl.h (gl_linux.c); pipewire/pipewire.h and spa/param/audio/format-utils.h (aud.c, guarded by `__has_include`, so optional); clap/clap.h and dlfcn.h (clap.c); dlfcn.h (wl_linux.c, for xkbcommon); netdb.h (sockets); pthread.h, setjmp.h, sched.h, stdatomic.h (threads). Link flags from `backend.id`: gfx `-lX11` (Linux), `-framework Cocoa -framework QuartzCore` (macOS), gl `-lGL -lX11 -lm`, num `-lm`, thread `-pthread`. No OpenSSL/libssl/ALSA include anywhere [C].

## 2. Verdicts per group

Legend: A replaceable now (Linux x86-64 syscalls via asm + peek/poke; macOS/wasm keep their backends). B replaceable with named work. C bound to an external C library. D dead.

Dead test (D): for every `native` name, `grep -rowFf names.txt LIB COMP --include=*.id` (hits.txt), then drop hits in the file that declares the native. A native is dead if nothing else mentions it [C]. Result: 35 of 336 natives have zero references outside their own declaring file (dead1.txt). A second pass splits the rest into those referenced only inside LIB/host (wrapper files, dead2.txt) and those with a caller outside host (kit, core, COMP). The wrapper-level callers were NOT traced, so "live" here means "mentioned", not "reached" [J].

Dead natives by group [C]:
- GL, all 23: glwin_open, glwin_close, glwin_poll, glwin_mouse_x, glwin_mouse_y, glwin_mouse_buttons, gl_width, gl_height, gl_aspect_x1000, gl_begin_frame, gl_end_frame, gl_set_projection, gl_set_modelview, gl_mat_identity, gl_mat_mul, gl_mat_translate, gl_mat_rotate_x/y/z, gl_mat_perspective, gl_draw_points, gl_draw_tris, gl_read_pixels. Only mentions outside the declaring `gl/window.id`: `gl/cycle.id`, `gl/README.md`, `LIB/NAMES.md:817`, and `COMP/tests/backends.sh:1183,1305` (shell tests with an embedded id program) [C]. The README says its consumer is `demos/gl3d`, which is not in either export [C for the README text, not checked further].
- CLAP, 7 of 9: clap_params, clap_set_param, clap_latency, clap_process, clap_close, clap_source, clap_error. Live (host-only): clap_open, clap_list [C].
- env, 2 of 5: environment_byte, environment_error. Event loop, 1: event_notify_rm. Wayland, 1: wl_error. File tree, 1: fs_rename_flags [C].

| Group | Lines | Verdict | Reason |
|---|---:|---|---|
| File I/O (without stdio_wasi.c) | 1,648 | A [J] | open/read/write/close/stat/getdents/rename/unlink/mkdir/fsync/ftruncate are plain syscalls; stat structs go through peek32/64 on a buffer. Residual: `getenv` x3 in fs_posix.c (TMPDIR) needs group Env (B). One native is dead (fs_rename_flags) |
| stdio_wasi.c | 66 | B [J] | a WASI host-import shim; needs wasm import declarations in id, not a syscall |
| Sockets: sock_linux.c + sock.h | 608 | A [J] | socket/bind/connect/listen/accept4/sendto/recvfrom/poll/setsockopt are syscalls; sockaddr built with poke |
| Sockets: sock_more_linux.c | 553 | B [J] | uses getaddrinfo x2, getnameinfo x2 [C]: the libc resolver (nsswitch, /etc/hosts, DNS). Replace with an id resolver over UDP/TCP sockets + file parsing; work, no missing language feature. Unix-socket, option helpers inside it are A |
| Event loop | 360 | A [J] | epoll, inotify, eventfd, timerfd, memfd_create, pidfd_open, sendfile, copy_file_range are all raw Linux syscalls by the file's own header comment [C] |
| Terminal | 102 | A [J] | tcgetattr/tcsetattr = ioctl TCGETS/TCSETS on a 60-byte termios buffer; tcsetpgrp = ioctl |
| Time | 196 | A [J] | clock_gettime, nanosleep are syscalls; `localtime_r` needs /etc/localtime parsing: a `host/os/clock/zone.id` already exists as a possible twin (not read) |
| Process | 796 | A [J] | fork, execve, wait4, pipe2, dup2, kill, poll are syscalls; argv/envp arrays built with poke64. Risk: raw `fork` in a multi-threaded runtime skips libc's atfork handling |
| OS info | 670 | A [J] | `uname` x1, `getpid` x1 [C] are syscalls; os_res (getrlimit/getrusage) likewise. os_ident.c (381 lines) was not read: the rest of its content is a guess |
| Entropy | 135 | A [J] | getrandom (syscall 318); fallbacks (getentropy, /dev/urandom) reduce to open/read |
| Wayland helpers | 818 | A [J] | The Wayland protocol client is already id (`host/dev/win/wl/runtime/*.id`, `wire/*.id`); the C is only SCM_RIGHTS sendmsg/recvmsg, memfd_create+mmap, poll [C: header comment], all syscalls. xkbcommon via dlopen would be dropped in favour of the built-in US layout the file already has (non-US layouts would be lost unless a keymap parser is written in id) |
| Environment | 136 | B [J] | needs the process environment block (envp) from startup; `getenv` itself is trivial once an id program can read envp. Missing: a startup hook/builtin that exposes argv/envp (not confirmed absent; no docs available) |
| Float math | 186 | B [J] | libm: sin/cos/tan/pow/exp/log/cbrt etc. plus a round-trip float formatter/parser. Replaceable by id algorithms (bitcast, ult exist), but exact-bit agreement with libm is not guaranteed and speed must be measured. Only sqrt/floor/ceil map to hardware instructions (asm). `core/math/trig` (tab, atan2, quad, wave) is a partial twin but integer/fixed-point based [C: file names; J: not float-equivalent] |
| Signals | 280 | B [J] | sigaction needs a kernel-to-id callback: an asm trampoline plus an `rt_sigreturn` restorer, and a way to take the address of an id function. Named missing feature: callbacks from the kernel/C into id (function address + asm entry) |
| Threads | 247 | B [J] | thr_linux.c uses pthread_create/mutex x5 and `setjmp`/`jmp_buf*` (`id_trap_arm`) [C]. Needs clone(2)+futex asm, TLS setup, thread stack allocation and the non-local-exit (setjmp/longjmp) trap that id lacks. thr_serial.c (28, fallback) is trivial |
| X11 (Linux) | 1,073 | C [J on size] | libX11 (`-lX11`). Removal = speak the X11 wire protocol over the unix socket /tmp/.X11-unix/X0 (connection setup, MIT-MAGIC-COOKIE auth, CreateWindow, PutImage, key/mouse events; XKB for keys). The id Wayland client is the precedent: expect ~2,000 to 3,000 lines of id, which is more than the 1,073 C lines removed |
| Cocoa (macOS) | 394 | C [J] | AppKit/Cocoa through the Objective-C runtime. No stable kernel interface; removal would mean talking to WindowServer directly: not realistic. Keep |
| GL / GLX | 758 | D [C] (also C: libGL/GLX) | 23 of 23 natives have no reference outside `gl/window.id`, except the shell test and README above. Dead in the library+compiler. If `demos/gl3d` (outside the export) uses it, it is C-bound: removal means DRM/KMS + a software or driver path, essentially unbounded [J] |
| Audio | 505 | C [J on size] | PipeWire (`pw_*`, `spa/*`), loaded optionally (`__has_include`, dlopen x2). Removal = ALSA ioctls on /dev/snd/pcmC0D0p (HW_PARAMS struct as a byte buffer; about 600 lines of id) or PipeWire's native protocol over a unix socket (SPA pods; about 2-4k lines). The lock-free ring uses `stdatomic.h`: an atomics builtin is needed too (not confirmed absent) |
| CLAP host | 295 | C [J] | loads third-party `.clap` shared objects with `dlopen`/`dlsym` and calls C vtables of function pointers. Needs dynamic loading + calls through C function pointers + callbacks into id (host struct). 7 of 9 natives dead [C], so removal is cheapest by deleting the dead ones first |

TLS and crypto are NOT hand-written C: TLS is id code (`LIB/core/fmt/tls`, `LIB/host/io/net/tls`) and the hashes are id (`core/data/hash/sha1|sha256|sha512`) [C: directories exist; contents not read]. There is no OpenSSL include [C].

## 3. Totals and the ten largest files

| Verdict | Lines | Files |
|---|---:|---|
| A replaceable now | 5,333 | fs (1,648), sock_linux+sock.h (608), ev (360), term (102), clk (196), proc (796), os info (670), ent (135), wl (818) |
| B replaceable with work | 1,468 | stdio_wasi 66, sock_more 553, env 136, flt 186, sig 280, thr 247 |
| C external library | 2,267 | gfx_linux+gfx.h 1,073, gfx_macos 394, aud 505, clap 295 |
| D dead | 758 | gl_linux.c 533 + gl.h 225 |
| Total | 9,826 | |

Ten largest files [C for line counts, verdicts from section 2]:

| # | File | Lines | Verdict |
|---:|---|---:|---|
| 1 | dev/win/gfx/gfx_linux.c | 861 | C (libX11) |
| 2 | io/fs/fs_posix.c | 702 | A |
| 3 | dev/win/wl/wl_linux.c | 677 | A |
| 4 | os/proc/be/proc_linux.c | 579 | A |
| 5 | io/net/sock/sock_more_linux.c | 553 | B (resolver) |
| 6 | dev/win/gl/gl_linux.c | 533 | D (and C: libGL) |
| 7 | dev/audio/aud.c | 456 | C (PipeWire) |
| 8 | dev/win/gfx/gfx_macos.m | 394 | C (Cocoa) |
| 9 | os/info/os_ident.c | 381 | A |
| 10 | io/net/sock/sock_linux.c | 379 | A |

## 4. Suggested order of removal (judgement, largest A and D first)

1. GL (D, 758 lines): delete gl_linux.c/gl.h and `gl/window.id` after the owner confirms `demos/gl3d` and `COMP/tests/backends.sh` (lines 1183, 1305) are expendable. Id twin: none, nothing to replace. Zero-risk subset today: the 7 dead CLAP natives and 5 other dead natives (environment_byte, environment_error, event_notify_rm, wl_error, fs_rename_flags) with their C functions.
2. Build ONE generic asm `sys6` for Linux x86-64 (the only missing piece for all of A), tested on `getpid` and `write`. Id twin: the pattern already exists in `COMP/runtime/io/serial.id` (`com1_out`).
3. ent (135) and clk (196): smallest, one syscall each; clk's `localtime_r` replacement is `host/os/clock/zone.id` if it implements zone rules (not read).
4. term (102), ev (360): raw syscalls and fixed-size buffers, no libc state.
5. fs (1,648): largest A; the id side (`io/fs/{fd,path,data,tree,stat}`) already declares the exact native surface (62 natives), so each native is replaced one at a time. Keep `fs_posix.c` for darwin and `fs.mjs` for wasm.
6. proc (796) and os info (670): next largest A. proc needs care (fork in threaded runtime).
7. sockets: sock_linux.c (608), then an id resolver for sock_more (553), the only B with no missing language feature.
8. wl (818): drop xkbcommon, keep the keymap built in, convert the sendmsg/memfd helpers.
9. B items needing language/runtime features, in order of payoff: signals and threads (callbacks, setjmp-style trap, clone), env (envp access), float (algorithms).
10. Keep, with reasons: X11 and Cocoa and PipeWire and CLAP (C), unless the owner decides to take on the wire protocols; fs_posix/clk/env/ent/os for darwin; flt for macOS while libm stays.

Twin search results [C]: for fs/proc/sock/ev/term/os there is NO id-implemented twin in LIB (`grep -rlw 'peek8|peek32|poke8|poke32|mem_of_str' LIB/host --include=*.id` finds only the wl runtime files `wl/runtime/mem.id`, `wl/runtime/msg.id`, `wl/wire/str.id`). The existing twins are structural: id-side wrapper files per native, and the Wayland/TLS/hash id code above.

## 5. What I did not check

- Whether the callers of the host wrapper functions (one level above the natives) are reached by any program; "live" means mentioned only (dead2.txt lists 226 natives referenced only inside host).
- Programs outside the two exports (demos, games, daw, idml, the 3D engine): GL's D verdict, and any other, is relative to LIB + COMP only.
- Shell-embedded id programs other than the one grep hit in `COMP/tests/backends.sh`; `.mjs` companions (970 lines, wasm host) were not part of the question.
- The language reference (docs/ASM.md, SPEC.md, BACKENDS.md): not present in the export, so all claims about what asm functions can do (clobbers, per-triple selection, aarch64) are from reading one runtime file, and whether argv/envp or atomics builtins exist is unconfirmed.
- The bodies of os_ident.c, os_res.c, fs_posix.c, proc_linux.c, sock_more_linux.c, gfx_linux.c, gl_linux.c, aud.c, clap.c, and the `zone.id`, `core/fmt/tls` contents: verdicts rest on file headers, natives, include lists and libc-call greps, not on reading the implementations.
- The libc census `libc.txt` is a pattern list I wrote; `sigaction`, `tcgetattr`, `socket` and most X11 names did not match (the regex needs a `(` right after the name), so it is partial.
- Line sizes for removal of X11/audio protocols are estimates.
- No build, test or compile was run.
