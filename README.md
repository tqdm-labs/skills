# TQDM Labs: lab authoring plugin

Write, validate, preview and push [TQDM Labs](https://tqdm.sh) labs with the agent you already use. The plugin gives your agent two things:

- **The `tqdm` tools**, served by `tqctl mcp`: the authoring reference, validation, a private live preview (start, run commands, run checks, open, end), push as a draft, open the draft in Studio, publish, and read-only questions about your labs, sessions, people and usage.
- **The `tqdm-lab-authoring` skill**: how to write a lab that works, and how to prove every check fails before the work and passes after it.

A lab ends as a draft you review in Studio. Publishing needs your approval and tells you who will see the lab. The tools never show your credentials or anybody's email address to the agent.

## Before you start

1. Install `tqctl` v0.10.0 or newer ([other ways](https://docs.tqdm.sh/installation/)):

   ```sh
   # download the installer, review it, then run it
   curl --proto '=https' --tlsv1.2 -fsSL https://docs.tqdm.sh/install.sh -o install.sh
   sh install.sh
   ```

2. Sign in: `tqctl auth login`, then `tqctl auth whoami`.
3. Previews and pushes need an organisation that may publish labs, as an owner or a teacher. Every organisation may unless the platform turned it off. Validation works for everyone.

## Claude Code

```sh
claude plugin marketplace add tqdm-labs/skills
claude plugin install tqdm-labs@tqdm
```

## Gemini CLI

```sh
gemini extensions install https://github.com/tqdm-labs/skills
```

## Codex, OpenCode and Cursor

Clone the repository and link the skill where these agents read skills:

```sh
git clone https://github.com/tqdm-labs/skills ~/tqdm-skills
mkdir -p ~/.agents/skills
ln -s ~/tqdm-skills/skills/tqdm-lab-authoring ~/.agents/skills/tqdm-lab-authoring
```

Then add the server.

Codex:

```sh
codex mcp add tqdm -- tqctl mcp
```

OpenCode, in `~/.config/opencode/opencode.json`:

```json
{
  "mcp": {
    "tqdm": { "type": "local", "command": ["tqctl", "mcp"] }
  }
}
```

Cursor, in `~/.cursor/mcp.json`:

```json
{
  "mcpServers": {
    "tqdm": { "type": "stdio", "command": "tqctl", "args": ["mcp"] }
  }
}
```

## Try it

In an empty directory, ask your agent:

> Write a TQDM Labs lab that teaches finding which process listens on port 8080, then prove its checks in a preview.

`skills/tqdm-lab-authoring/examples/` holds a finished lab of that shape.

## Checking this repository

`make check` validates every example lab with your `tqctl` and parses every manifest.

## Licence

[Apache-2.0](LICENSE).
