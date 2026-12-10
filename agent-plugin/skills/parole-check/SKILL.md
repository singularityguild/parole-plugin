---
name: parole-check
description: Check whether this coding-agent session and project are protected by Parole (inside the sandbox, Parole installed, .env vaulted), without printing any secret. Use when the user asks "am I protected", "is Parole running" or "are my keys safe here", or before working with API keys in a new project.
---

Check, without printing any secret value, whether this agent session is protected by Parole, and report in a few lines:

1. Inside Parole? Run `test "$PAROLE_ACTIVE" = 1 && echo inside || echo outside`.
2. Is Parole installed? Run `command -v parole`.
3. Has this project's `.env` been vaulted? Count the lines that look like keys and don't contain `parole`, printing only the count, never a value:
   `grep -E '^[[:space:]]*(export[[:space:]]+)?[A-Za-z0-9_]*(KEY|TOKEN|SECRET|PASSWORD)[A-Za-z0-9_]*=' .env 2>/dev/null | grep -vic parole`

Then say what the user should do, if anything, as commands for their own terminal: `cargo install parole`, `parole init`, and restarting with `parole run -- <your agent>`. If everything is in place, say so in one line.
