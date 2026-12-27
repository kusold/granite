# Agent Instructions

## Git Workflow

- All work happens on branches — never commit directly to `main`/`master`.
- Commit and push your branch as you go; there is no commit/push approval gate.
- Follow the existing message style (`feat(quickshell): …`, `fix(quickshell): …`, `chore: …`).
- At session end: commit anything left over and push the branch.

## File ownership standard

Config files that [kusold/dotfiles](https://github.com/kusold/dotfiles)
(chezmoi) manages are conceded to it here: keep the `programs.*` module for
packages and aliases, but disable the file it would write, e.g.
`home.file."<path>".enable = false;` or
`xdg.configFile."<path>".enable = false;` — see `zsh.nix`, `git.nix`,
`neovim.nix`. Never add a `home.file` entry for a path chezmoi targets
(both managers writing one path makes `home-manager switch` fail).
Machine-specific files dotfiles doesn't manage (ghostty, hypr, quickshell)
stay here. Dotfiles carries the other half: chezmoi sources
hm-session-vars.sh from this repo's profiles so nothing is lost by the
concession.

## Landing the Plane (Session Completion)

**When ending a work session**, you MUST complete ALL steps below. Work is NOT complete until `git push` succeeds.

**MANDATORY WORKFLOW:**

1. **Run quality gates** (if code changed) - Tests, linters, builds
2. **PUSH TO REMOTE** - This is MANDATORY:
   ```bash
   git pull --rebase
   git push
   git status  # MUST show "up to date with origin"
   ```
3. **Clean up** - Clear stashes, prune remote branches
4. **Verify** - All changes committed AND pushed
5. **Hand off** - Provide context for next session

**CRITICAL RULES:**
- Work is NOT complete until `git push` succeeds
- NEVER stop before pushing - that leaves work stranded locally
- NEVER say "ready to push when you are" - YOU must push
- If push fails, resolve and retry until it succeeds
