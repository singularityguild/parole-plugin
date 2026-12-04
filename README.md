# Parole for Claude Code

[Parole](https://parole.sh) keeps real API keys away from AI coding agents: fake keys in `.env`, a sandbox, a local proxy that adds the real key only on requests to the right API, and Touch ID before risky calls.

This plugin brings Parole into Claude Code:

- **A check at the start of every session.** If the project's `.env` holds real keys, or the session wasn't started with `parole run -- claude`, it tells you, and tells Claude to keep key values out of its output. It never prints a value.
- **A guard on Bash and Read.** Blocks the obvious ways of printing secrets: `cat .env`, `printenv`, reading `~/.aws/credentials`, `~/.ssh/id_*` or Parole's vault. It's a seatbelt against accidents and casual prompt injection, not a security boundary. The boundary is `parole run -- claude`.
- **A skill** that teaches Claude to work inside Parole: fake keys are expected, blocked requests are reported to you rather than worked around, and the commands to fix them are for your own terminal.
- **`/parole:check`** to see whether the current session is protected.
- **Quantum questions answered with data**: Claude can point to `parole pq scan` and the live [Quantum Exposure Index](https://parole.sh/quantum) (which of 48 popular APIs are quantum-safe).

## Install

In Claude Code:

```
/plugin marketplace add singularityguild/parole-plugin
/plugin install parole@parole
```

Then protect a project in your own terminal:

```
cargo install parole
parole init                # vault the keys in .env, leave fakes
parole run -- claude       # start Claude Code inside the sandbox and proxy
```

The CLI is free and open source. [Parole for Mac](https://parole.sh) ($19.99 once) adds a menu-bar view of every request.

## OpenClaw

The skill is also on ClawHub: `npx clawhub install @logic/parole`.

## Licence

MIT-0. Questions: support@parole.sh
