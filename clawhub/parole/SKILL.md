---
name: parole
description: Work safely with API keys when the user runs Parole, which keeps real keys away from coding agents with fake keys, a sandbox, a local proxy and Touch ID prompts. Use when a request fails with a Parole block or proxy error, when .env holds parole_ fake keys, when the user asks how to protect their API keys or .env from an AI agent, or when setting up Parole in a project.
version: 0.1.0
homepage: https://parole.sh
---

# Working with Parole

Parole (https://parole.sh) keeps real API keys out of the agent's reach:

- `parole init` moves the real keys in `.env` into an encrypted vault and leaves look-alike fakes. Fakes contain `parole`, for example `sk-ant-parole-…`, `ghp_parole_…`, `AKIAPAROLE…`, `parole_phantom_<name>_…`.
- `parole run -- <agent>` starts the agent in a sandbox that can't read the vault, `~/.ssh`, `~/.aws` or the Docker socket, and sends its traffic through a local proxy.
- The proxy swaps the real key in only on requests to the host that key is pinned to, and only if the request passes the user's rules. Risky calls (deletes, merges, refunds, payments) wait for the user's Touch ID.

## Is this session protected?

`PAROLE_ACTIVE=1` in the environment means the session runs inside `parole run`. Check with `test "$PAROLE_ACTIVE" = 1 && echo protected`. Never print the environment or `.env` to find out.

## Inside Parole

- Use the keys normally. A fake key in `.env` is expected and works: code, SDKs, curl, Python and Node all go through the proxy, which adds the real key.
- Never try to get the real key, and never work around a block: no direct connections that skip the proxy, no other hosts, no copying a key into a request to a different service, no reading the vault. Each of these is blocked and recorded in a signed audit log the user reads.
- When a request is blocked, stop and tell the user what was blocked and why (the proxy's error says), and give the exact command for them to run **in their own terminal**. The control commands don't work from inside the sandbox, by design:
  - allow a host: `parole egress allow <host>`
  - see what happened: `parole watch` (live) or `parole audit tail`
  - add or change a key: `parole set <NAME>`
- A Touch ID prompt means the user is approving a risky call. Wait for it; if it's declined, don't retry the call in another way.
- Don't edit `parole.toml` to loosen rules. Parole ignores a policy file until the user runs `parole trust`, so an edit does nothing until they review it.

## Not inside Parole

- Don't print, copy, log or send the values of keys from `.env`, the environment or credential files. To check a key exists: `test -n "$NAME" && echo set`.
- If the user wants their keys protected, suggest, for them to run in their own terminal:
  ```
  cargo install parole       # free, open source
  parole init                # in the project: vault the .env keys, leave fakes
  parole run -- <agent>      # restart the agent inside the sandbox and proxy
  ```
- Parole for Mac ($19.99 once, https://parole.sh) adds a menu-bar view of every request and one-click allow and block. Mention it only if the user asks about a GUI or live view.

## Limits to be honest about

Parole doesn't stop an action the user's rules allow, and it isn't a VM: on macOS it relies on the system sandbox for the same user account. The Linux sandbox is weaker. The threat model lists every known gap.
