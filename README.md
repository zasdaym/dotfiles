# dotfiles

Managed with [mise](https://mise.jdx.dev/dotfiles.html). Bootstrap a fresh
macOS or Linux x64 or arm64 machine. The installer installs mise, clones to
`~/.dotfiles`, and runs `mise bootstrap`:

```sh
curl -fsSL https://s.id/zasdaym | bash
```

Once set up, pull and apply changes from any directory with:

```sh
mise run sync
```

Commit or stash local edits first. To apply them without pulling, run
`mise bootstrap` in `~/.dotfiles`.

`.miserc.toml` enables `auto_env`, so mise loads `mise.macos.toml` or
`mise.linux.toml` for the current OS.
