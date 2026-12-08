# AGENTS.md

This file provides context for AI coding agents working with this repository.

## What Is This Repo?

Awesome AI Agent Tools is an open-source library of installable AI agent components: skills, MCP servers, agent workflows, subagents, hooks, plugins, prompts, and tools curated from 100+ repositories.

## Repository Structure

| Directory | What It Contains |
|-----------|------------------|
| skills/ | SKILL.md files: reusable instruction sets that teach AI agents new capabilities |
| mcps/ | Model Context Protocol server configs with install commands |
| loops/ | Agent workflow patterns with verification criteria |
| subagents/ | Specialized agent definitions with model routing |
| hooks/ | Claude Code hooks for security, automation, and quality |
| plugins/ | Extensions for Claude Code, OpenCode, Cursor, and 6 more platforms |
| prompts/ | Curated prompt collections and marketplace links |
| tools/ | CLI utilities that enhance agent capabilities |
| mods/ | Claude Code mods: plugins that customize the Claude Code experience |

Exact per-category counts live in each `catalog.json` and in the generated `readme.md`. Do not hardcode counts in hand-written docs: they go stale. The generator reads the catalogs and emits the counts.

## Catalog Format

Each directory contains a `catalog.json` file with structured metadata:

```json
{
  "skills": [
    {
      "id": "skill-name",
      "name": "Display Name",
      "category": "Development",
      "description": "What this skill does",
      "githubUrl": "https://github.com/owner/repo",
      "installCommand": "npx skills add owner/repo --skill skill-name"
    }
  ]
}
```

Claude Code mod entries also require `source` (`owner/repo`), `installCommand`, `compatibility`, and `license`. Mods execute with Claude Code's available access; listing one does not mean it has passed a security audit.

## How to Contribute

1. Fork the repo
2. Add your entry to the correct catalog.json
3. Ensure JSON is valid: `cat skills/catalog.json | python3 -m json.tool`
4. Submit a PR

See [contributing.md](contributing.md) for full details. It is also the agent contribution skill: give it to your AI agent and it handles everything.

## Standards

- Skills follow the [SKILL.md open standard](https://agentskills.io)
- MCP servers follow the [Model Context Protocol](https://modelcontextprotocol.io)
- All entries are validated by GitHub Actions on PR
- Apply the inclusion boundaries in `contributing.md` before accepting an entry, and name the failed test when declining one
- Judge the published artifact, not just the repository: read the package manifest's `preinstall`/`install`/`postinstall`/`prepare` scripts and check for hooks or self-updaters that stay running after install

## Key Files

- `readme.md` - Main overview and catalog
- `SKILL.md` - Agent skill for installing from this collection
- `contributing.md` - Human and agent contribution guide
- `skills/catalog.json` - Machine-readable skills catalog
- `mcps/catalog.json` - Machine-readable MCP catalog
- `loops/catalog.json` - Machine-readable loops catalog
- `mods/catalog.json` - Machine-readable Claude Code mods catalog

## Maintainer weekly pass

Land catalog submissions in one batch, not one by one. Every entry edits the same `count` line, so serial merges re-conflict the rest and the strict up-to-date rule re-blocks them.

1. `gh pr list --state open`; keep PRs whose validation passed and whose entry you have reviewed.
2. Read each entry from the PR head: `gh api -H "Accept: application/vnd.github.raw" "repos/<owner>/<repo>/contents/<catalog>?ref=<sha>"`. Add only ids missing from the current catalog; never replace the file.
3. Read executable entries before accepting. Hooks and mods run inside the agent session, so read their scripts. For installs, record unpinned `@latest`, git installs, credential handling and telemetry in `notes`.
4. Recompute and regenerate: `node .github/scripts/sync-catalog-metadata.js`, then `node .github/scripts/generate-readme.js`, then `node .github/scripts/validate-catalogs.js`. The last must print `All catalogs valid.`
5. Open one PR touching only `*/catalog.json`, `readme.md` and `*/README.md`, with a per-PR credit list and a security section. Merge it after the required check passes.
6. Close each source PR with the credit comment used in #258 and #316.
7. Close the generated-docs PR and let catalog maintenance open a fresh one from the new `main`.

To force the required check for a PR whose branch the bot updated, run `gh workflow run pr-validation.yml -f pr=<number>`. Do not close and reopen the PR.

Merge policy: catalog-only PRs auto-merge after the trusted catalog validation check passes and GitHub reports the branch is mergeable. Keep the required catalog validation check enabled in GitHub branch protection; do not require human approvals for catalog contributions. Changes to workflows, scripts, or unrelated files require maintainer handling.

Claude Code mods are executable plugins and run with the user's Claude Code access. Require clear source attribution and available install, compatibility, and license details; do not describe listing as a security audit.
