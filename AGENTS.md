# Repository Guidelines

## Project Structure

This repository manages macOS dotfiles. The root `mise.toml` defines the setup task and maps home-directory destinations to repository sources under `[dotfiles]`. Add a mapping when introducing a new standalone configuration.

- Edit `.zprofile` for login setup and `.zshrc` for interactive shell behavior.
- Add Homebrew packages to `Brewfile` and set Go and Node.js versions in `.config/mise/config.toml`.
- Keep Neovim settings in `.config/nvim/lua/config/`, plugin specifications in `lua/plugins/` under the same Neovim directory, and snippets in `.config/nvim/snippets/`.
- Track only selected Claude Code files in `.claude/`. Map files individually to keep credentials and session data local.

## Local Setup

Install Homebrew and run `brew install mise`. From the repository root, review `mise.toml` before running `mise trust`.

Run `mise run setup` to install Homebrew dependencies without upgrading existing packages, link dotfiles, and install mise-managed tools. Back up conflicting home-directory files first. To apply only the dotfile mappings, run `mise dot apply`.

## Style and Naming

Use two spaces for Zsh blocks and follow the surrounding indentation in Lua files. Name plugin files after the plugin, such as `gitsigns.lua`. Neovim’s Conform configuration selects StyLua for Lua, shfmt for Bash, and Prettier for JSON and Markdown. Follow `.markdownlint.yaml` for Markdown linting.

## Verification

There is no automated test suite or coverage threshold. Run checks for the files you changed.

- `zsh -n .zprofile && zsh -n .zshrc` checks shell syntax.
- `bash -n .claude/statusline.sh` checks the status line script.
- `brew bundle check --file=./Brewfile` checks whether dependencies are installed.

After applying changes, open a new login shell or start Neovim and exercise the affected behavior.

## Commits and Pull Requests

Keep each commit focused on one change. Use short English subjects with prefixes common in recent history, such as `feat:`, `refactor:`, or `docs:`. In pull requests, explain the change, list checks performed, and flag new dependencies or home-directory links. Link related issues when applicable.
