# dotfiles

Managed with [mise](https://mise.jdx.dev/dotfiles.html). Bootstrap a fresh
macOS or Linux x64 or arm64 machine. The installer installs mise, clones to
`~/.dotfiles`, and runs `mise bootstrap`:

```sh
curl -fsSL https://s.id/zasdaym | bash
```

Once set up, pull and apply config changes with:

```sh
cd ~/.dotfiles && git pull --ff-only && mise dotfiles apply
```

If tools or packages changed, run the full bootstrap instead:

```sh
cd ~/.dotfiles && git pull --ff-only && mise bootstrap --yes
```

`.miserc.toml` enables `auto_env`, so mise loads `mise.macos.toml` or
`mise.linux.toml` for the current OS.
