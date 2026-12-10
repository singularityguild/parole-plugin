---
name: parole-check
description: Check whether this coding-agent session and project are protected by Parole (inside the sandbox, Parole present, the project's keys vaulted), without printing any secret. Use when the user asks "am I protected", "is Parole running" or "are my keys safe here", or before working with API keys in a new project.
---

Check, without printing any secret value, whether this agent session is protected by Parole, and report in a few lines:

1. Inside Parole? Sessions started by Parole carry a marker variable named PAROLE_ACTIVE set to 1. Check whether it is set, without listing the rest of the environment.
2. Is Parole available on this machine? Check whether the parole program is on the path.
3. Have this project's keys been vaulted? Look at the project's environment file and count the entries that look like keys (names containing KEY, TOKEN, SECRET or PASSWORD) whose values don't contain the word "parole". Report only the count, never a name's value.

Then say what the user should do, if anything, in their own terminal: set Parole up for this project and restart the agent inside it (Parole's own help gives the steps). If everything is in place, say so in one line.
