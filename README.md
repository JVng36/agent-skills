# agent-skills

Model-agnostic skills I use on a daily basis.

## Install

Clone the repo somewhere permanent, since the installed skills are links back to it.

```
git clone https://github.com/JVng36/agent-skills.git
cd agent-skills
```

**Windows** (PowerShell)

```powershell
powershell -ExecutionPolicy Bypass -File scripts/link-skills-windows.ps1
```

**Mac / Linux**

```bash
bash scripts/link-skills-unix.sh
```

The script links every skill into two folders and skips anything already there:

| Folder | Used by |
|---|---|
| `~/.claude/skills` | Claude Code |
| `~/.agents/skills` | Codex and other compatible agents |

Start a new session in your agent, then ask for a skill by name. In Claude Code, you can also type `/code-quiz-me`.

## Other agents

If your agent doesn't read either folder, use one of these instead. They may install copies, which you update by running the command again.

**Gemini CLI**

```bash
gemini skills install https://github.com/JVng36/agent-skills.git --path skills/engineering
```

**Cursor, OpenCode, Windsurf, and others** (requires Node.js)

```bash
npx skills@latest add JVng36/agent-skills
```

## Update

```
git pull
```

Run the install script again if new skills were added.

## Uninstall

Delete the skill's link from `~/.claude/skills` and `~/.agents/skills`. Don't delete the files inside it, because those are the real ones in this repo.