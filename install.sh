#!/usr/bin/env bash

set -eou pipefail

require_command_line_tools() {
  if xcode-select --print-path >/dev/null 2>&1; then
    return
  fi

  printf 'Apple Command Line Tools are required.\n' >&2
  printf 'Install them with: xcode-select --install\n' >&2
  return 1
}

require_command() {
  if command -v "$1" >/dev/null 2>&1; then
    return
  fi

  printf '%s is required. Install it and run this installer again.\n' "$1" >&2
  return 1
}

install_mise() {
  local install_path="$1"

  curl --fail --show-error --silent --location https://mise.run |
    MISE_INSTALL_PATH="${install_path}" sh
}

main() {
  local dotfiles_dir="${HOME}/.dotfiles"
  local mise_bin="${HOME}/.local/bin/mise"
  local os

  os="$(uname -s)"
  case "${os}" in
  Darwin)
    require_command_line_tools
    ;;
  Linux) ;;
  *)
    printf 'This installer does not support %s.\n' "${os}" >&2
    return 1
    ;;
  esac

  require_command curl
  require_command git

  if command -v mise >/dev/null 2>&1; then
    mise_bin="$(command -v mise)"
  else
    install_mise "${mise_bin}"
  fi

  if [[ ! -x "${mise_bin}" ]]; then
    printf 'Mise executable not found at %s.\n' "${mise_bin}" >&2
    return 1
  fi

  MISE_AUTO_ENV=true "${mise_bin}" bootstrap \
    --from https://github.com/zasdaym/dotfiles.git \
    --from-dir "${dotfiles_dir}" \
    --yes
}

main
