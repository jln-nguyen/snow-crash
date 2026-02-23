The script accepts two HTTP parameters (`x` and `y`) and inserts the value of `x` directly into a shell command using backticks — without sanitizing shell metacharacters.

---

## Understanding the Protections (and Their Weaknesses)

The script attempts two sanitization steps on the `x` parameter:

| Protection | What it does | Why it fails |
|---|---|---|
| `tr/a-z/A-Z/` | Converts all lowercase letters to uppercase | `getflag` becomes `GETFLAG`, which doesn't work — but shell metacharacters like `` ` ``, `$`, `*` are **not affected** |
| `s/\s.*//` | Strips everything from the first space onward | Prevents passing arguments directly, but doesn't block execution tricks |

The critical insight: **shell wildcards (`*`) survive both transformations unmodified.**

---

## Exploitation Strategy

Because `getflag` is all lowercase and the script uppercases everything, we cannot call it directly. Instead, we use a two-step approach:

1. **Create a helper script** in `/tmp` with an ALL-CAPS name (so it remains callable after uppercasing), which itself calls `getflag`.
2. **Inject a wildcard-based path** into the `x` parameter so the shell resolves and executes our script.

### Why wildcards work

When the shell sees a path like `/*/EXPLOIT`, it expands the `*` glob to match any directory — so `/*/EXPLOIT` matches `/tmp/EXPLOIT`. This expansion happens **before** execution, so even though Perl uppercases our input, the shell still finds and runs our lowercase-named binary via a glob pattern that was already uppercase-safe.

---

### Step 1 — Create the helper script

```bash
echo "getflag > /tmp/flag" > /tmp/EXPLOIT
chmod +x /tmp/EXPLOIT
```

- The file is named `EXPLOIT` (all caps) so it won't be altered by Perl's uppercase conversion.
- The script runs `getflag` and writes the output to `/tmp/flag` (since we can't read stdout directly through the web server response).

### Step 2 — Craft the injection payload

We need to inject a shell command into the `x` parameter. The payload uses backticks to trigger command substitution:

```
x=`/*/EXPLOIT`
```

When Perl processes this:
- `tr/a-z/A-Z/` is applied → `` `/*/EXPLOIT` `` (unchanged — no lowercase letters)
- `s/\s.*//` is applied → no spaces, so nothing is stripped
- The string is embedded in: `` egrep "^`/*/EXPLOIT`" /tmp/xd ``
- The shell evaluates the backtick expression, expanding `/*/EXPLOIT` → `/tmp/EXPLOIT`, and executes it

### Step 3 — Send the request

```bash
curl 'localhost:4646/?x=`/*/EXPLOIT`'
```

This triggers the injection. Our script `/tmp/EXPLOIT` runs as `level12`, calling `getflag` and saving the result.

### Step 4 — Read the flag

```bash
cat /tmp/flag
```

The flag (password for `level13`) is now in `/tmp/flag`.

---
