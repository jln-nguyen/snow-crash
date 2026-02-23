
## 💡 The Vulnerability

The key insight is: **the return value of a C function is stored in the `$eax` register** (on x86 32-bit architecture).

This means:
- When `ptrace()` returns, its result (the debugger detection result) is in `$eax`.
- When `getuid()` returns, its result (your real UID) is in `$eax`.

If we can **intercept execution right after these functions return** and **overwrite `$eax`**, we can:
- Make `ptrace` think no debugger is attached (return `0`).
- Make `getuid` return `3014` (the UID of `flag14`) instead of your real UID.

The binary will then believe it's running as `flag14` and hand us the token.

---

## 🛠️ Exploit — Step by Step

We use **GDB** (GNU Debugger) to perform the exploit.

### Step 1 — Open the binary in GDB

```bash
gdb /bin/getflag
```

### Step 2 — Set a breakpoint at `main`

This gives us control before any security check runs.

```gdb
(gdb) b main
(gdb) run
```

### Step 3 — Bypass the anti-debug (`ptrace`)

Set a breakpoint on `ptrace`. When the program calls it, GDB will pause. We then force the return value to `0`, which means "no debugger detected."

```gdb
(gdb) b ptrace
(gdb) commands 2
> return (int) 0
> continue
> end
```

> **How it works:** The `commands N` directive tells GDB to automatically execute a list of commands whenever breakpoint N is hit. By using `return (int) 0`, we force the function to immediately return `0` to its caller without executing its real body.

### Step 4 — Spoof the UID (`getuid`)

Set a breakpoint on `getuid`. When the program calls it, we force it to return `3014` — the UID of `flag14`.

```gdb
(gdb) b getuid
(gdb) commands 3
> return (int) 3014
> continue
> end
```

> **How it works:** Same mechanism. The binary asks "who am I?" and instead of answering with your real UID, we answer with `3014`. The binary then looks up the token for UID `3014` and prints it.

### Step 5 — Let it run

```gdb
(gdb) continue
```

The program resumes, hits our breakpoints automatically, applies our fake return values, and prints the `flag14` token.

---

