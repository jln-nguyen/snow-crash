## Understanding the Binary

The first step is to analyze the binary using the `strings` command, which extracts all human-readable strings from the compiled executable:

```bash
strings ./level13
```

Among the output, two lines stand out immediately:

```
UID %d started us but we we expect %d
your token is %s
```

This tells us the binary:
1. Checks the **current user's UID** against an expected value
2. If the UID doesn't match, it exits with an error message
3. If the UID matches, it prints the token

We also notice in the strings output:
```
boe]!ai0FB@.:|L6l@A?>qJ}I
```
This is likely the **encrypted or encoded token** that gets decoded and printed if the UID check passes.

From the strings output, we can also infer the **expected UID is `4242`**, since this value appears in the binary (visible in the hint).

---

## The Problem

When you run `./level13` as `level13` user, it fails because your UID doesn't match `4242`. You cannot simply switch to another user to get UID 4242 — that user doesn't exist on the system.

The solution: **trick the binary into thinking your UID is 4242** using a debugger.

---

## The Solution — Debugging with GDB

### Step 1: Launch GDB

```bash
gdb ./level13
```

### Step 2: Set a Breakpoint on `getuid`

Instead of disassembling the entire `main` function (which can be long and complex), we set a breakpoint directly on the `getuid` function. This is the C standard library call the binary uses to retrieve the current user's UID.

```gdb
break getuid
```

### Step 3: Run the Program

```gdb
run
```

The program starts executing and hits the breakpoint as soon as `getuid` is called.

### Step 4: Finish the `getuid` Function

We let `getuid` execute completely and return to the caller (`main`) using:

```gdb
finish
```

At this point, the CPU's `EAX` register holds the **return value of `getuid`** — your real UID. In x86 calling convention, integer return values are stored in `EAX`.

### Step 5: Override the Return Value

Now we manually set `EAX` to the expected UID value (`4242`):

```gdb
set $eax = 4242
```

This makes the binary believe that `getuid()` returned `4242`, even though your real UID is different.

### Step 6: Continue Execution

```gdb
continue
```

The binary resumes. The UID check now passes (`4242 == 4242`), and the program decodes and prints the token:

```
your token is <TOKEN>
```