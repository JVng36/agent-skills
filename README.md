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
| `~/.claude/skills` | Claude Code, OpenCode |
| `~/.agents/skills` | Codex, Antigravity, OpenCode |

Start a new session in your agent, then ask for a skill by name. In Claude Code, you can also type `/code-quiz-me`.

## Other agents

If your agent doesn't read either folder, use one of these instead.

**Cursor, Windsurf, and others** (requires Node.js)

```bash
npx skills@latest add JVng36/agent-skills
```

This may install copies. To update them, run `npx skills@latest update`.

**Hermes**

Hermes reads the skills straight from the clone, so it doesn't need the install script. These steps also work on a server. If Hermes runs in Docker, mount the repo into the container and use the path as it appears there.

1. Clone the repo as the user that runs Hermes:

   ```bash
   git clone https://github.com/JVng36/agent-skills.git ~/agent-skills
   ```

2. Open the Hermes config:

   ```bash
   hermes config edit
   ```

3. Add the repo's `skills` folder. If the config already has a `skills:` section, add `external_dirs` to it instead of creating a second one:

   ```yaml
   skills:
     external_dirs:
       - ~/agent-skills/skills
   ```

## Update

```
git pull
```

Run the install script again if new skills were added.

## Rename or remove a skill

The install script only adds links, so old ones have to be deleted by hand. On each computer, after the change is in your clone:

1. Delete the old link, replacing `old-name` with the skill's old name. This removes only the link, not the files in this repo.

   **Windows** (PowerShell)

   ```powershell
   ".claude", ".agents" | ForEach-Object { (Get-Item "$HOME\$_\skills\old-name").Delete() }
   ```

   **Mac / Linux**

   ```bash
   rm ~/.claude/skills/old-name ~/.agents/skills/old-name
   ```

2. If you renamed the skill, run the install script again to link the new name.

Hermes doesn't use links, so it only needs `git pull`.

## Uninstall

Delete each skill's link as shown above, then delete the clone. For Hermes, also remove the folder from `external_dirs`.
