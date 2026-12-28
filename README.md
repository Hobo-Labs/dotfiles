# Hobo Labs dotfiles

Run `bash install.sh` to install the user tools in `mise.toml`, add shell activation, set Git’s default branch and link the Grok helper. HoBo’s development bootstrap clones this repository into `~/.hobo-dotfiles`. Project tool pins, source policies, session hooks and HoBo MCP servers stay in HoBo.

## Shared skills

Review the skills before enabling them. Run `bash scripts/install-skills.sh` from this checkout or set `HOBO_INSTALL_AGENT_SKILLS=1` during installation. This links each skill into `~/.agents/skills` and `~/.claude/skills`. Existing files, directories and symlinks remain untouched. Keep this checkout in place for updates. Remove individual links to disable a skill.

The shared collection includes engineering, writing, Ponytail and media skills. `skills-lock.json` records upstream sources for skills imported through the skills CLI. Run `bash scripts/test-skills.sh` to check installation in a temporary home.

## Optional user settings

Choose only the integrations you use. Run these commands outside any project. Installation of the shared skills does not enable plugins, hooks or external services.

```sh
claude plugin marketplace add obra/superpowers-marketplace
claude plugin install superpowers@superpowers-marketplace
rtk init -g --auto-patch
claude mcp add --scope user --transport http higgsfield https://mcp.higgsfield.ai/mcp
```

For Codex or Copilot, use the same plugin commands with the appropriate CLI. For Codex RTK hooks run `rtk init -g --codex`. For Cursor use `rtk init -g --agent cursor --auto-patch`.

Higgsfield requires OAuth and sends generation prompts to the provider. For optional memory, install gbrain and initialize it with `gbrain init --pglite` first. Local Ollama keeps embeddings on your machine. Remote embedding providers receive query text and may charge for use. Register only after choosing a provider.

```sh
claude mcp add --scope user gbrain -- gbrain serve
codex mcp add gbrain -- gbrain serve
```
