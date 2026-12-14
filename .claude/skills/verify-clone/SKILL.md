---
name: verify-clone
description: Verify the umbrella repo ms-security with a fresh clone. Use after Peter pushes the umbrella, bumps a submodule pin, adds a submodule or renames a repo, or when he asks to verify the clone, check the pins, or confirm a fresh clone works.
---

# Verify the umbrella clone

Run `verify_clone.sh` next to this file. It clones `ms-security` with `--recurse-submodules` into a
scratch directory, checks it, and deletes the clone. A push is not verified until it passes.

```
.claude/skills/verify-clone/verify_clone.sh [repo-url]
```

The default URL is `https://github.com/pjfitzgibbons/ms-security.git`. Exit 0 means every check
passed; exit 1 means at least one line starts with `FAIL`.

## What it checks

- `README.md`, `CLAUDE.md` and `.gitmodules` exist at the umbrella root, and no `.mcp.json` does
  (it would reach every repo below it).
- The root carries `.claude/settings.json` and `.claude/hooks/no_ai_attribution.py`, because a
  session launched at the umbrella root reads its own `settings.json` only.
- Every submodule in `.gitmodules` is populated.
- Each submodule's pinned commit is on a remote branch. A pin on an unpushed commit leaves
  `--recurse-submodules` clones broken.
- Each submodule carries `.claude/settings.json` and `.claude/hooks/no_ai_attribution.py`, because
  `settings.json` is read from the launch directory only.

## How to run it

The script is deterministic and its output is all that matters, so hand Peter the command and ask
for the pasted result; run it yourself only when he asks. Report the `PASS` line or each `FAIL`
line verbatim, with the pin or path involved.

## Common failures

- **`pin ... is not on any remote branch`:** the submodule commit was never pushed or merged.
  Push or merge it, then bump the pin and push the umbrella.
- **`... empty`:** the pin or `.gitmodules` URL does not resolve. Check the URL, including after a
  repo rename.
- **`lacks .claude/settings.json`** or **`lacks the attribution hook`:** the repo (or the umbrella root)
  has no Claude config; copy `.claude/settings.json` and the two hook files from `ms-security-docs`.
