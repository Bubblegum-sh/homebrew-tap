# Bubblegum Homebrew tap

Homebrew tap for [Bubblegum](https://bubblegum.sh), a terminal for Claude Code, Codex and Gemini sessions.

## Install

```sh
brew install --cask bubblegum-sh/tap/bubblegum
```

Update with `brew update && brew upgrade --cask bubblegum`.

## Uninstall

```sh
brew uninstall --cask bubblegum          # the app only
brew uninstall --zap --cask bubblegum    # the app and its data
```

If you installed Bubblegum's session hooks, remove its entries from `~/.claude/settings.json`
(and the Codex/Gemini settings files, if used) before `--zap`: the hook script they point to
lives in `~/Library/Application Support/Bubblegum`.

## How it updates

`Casks/bubblegum.rb` is updated by the release workflow in
[Bubblegum-sh/bubblegum](https://github.com/Bubblegum-sh/bubblegum/blob/main/.github/workflows/release.yml)
after each GitHub Release. Don't edit `version` or `sha256` by hand.
