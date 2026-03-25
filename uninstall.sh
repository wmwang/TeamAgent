#!/usr/bin/env bash

set -euo pipefail

DEFAULT_TARGET="${HOME}/.claude"
TARGET_DIR="${DEFAULT_TARGET}"
NON_INTERACTIVE=0
DRY_RUN=0

usage() {
  cat <<'EOF'
Usage:
  ./uninstall.sh [--target PATH] [--yes] [--dry-run]

Options:
  --target PATH   Claude directory to clean. Default: $HOME/.claude
  --yes           Non-interactive mode
  --dry-run       Print planned removals without deleting files
  --help          Show this message
EOF
}

confirm() {
  if [[ "${NON_INTERACTIVE}" -eq 1 ]]; then
    return 0
  fi

  printf "Remove TeamAgent files from %s? [y/N]: " "${TARGET_DIR}"
  read -r response
  case "${response}" in
    y|Y|yes|YES)
      return 0
      ;;
    *)
      return 1
      ;;
  esac
}

remove_path() {
  local path="$1"
  if [[ ! -e "${path}" ]]; then
    return 0
  fi

  if [[ "${DRY_RUN}" -eq 1 ]]; then
    echo "[dry-run] remove ${path}"
    return 0
  fi

  rm -rf "${path}"
  echo "Removed ${path}"
}

remove_dir_if_empty() {
  local path="$1"
  if [[ ! -d "${path}" ]]; then
    return 0
  fi

  if find "${path}" -mindepth 1 -print -quit | grep -q .; then
    return 0
  fi

  if [[ "${DRY_RUN}" -eq 1 ]]; then
    echo "[dry-run] remove empty dir ${path}"
    return 0
  fi

  rmdir "${path}"
  echo "Removed empty dir ${path}"
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --target)
      TARGET_DIR="$2"
      shift 2
      ;;
    --yes)
      NON_INTERACTIVE=1
      shift
      ;;
    --dry-run)
      DRY_RUN=1
      shift
      ;;
    --help)
      usage
      exit 0
      ;;
    *)
      echo "Unknown option: $1" >&2
      usage
      exit 1
      ;;
  esac
done

if [[ ! -d "${TARGET_DIR}" ]]; then
  echo "Target does not exist: ${TARGET_DIR}" >&2
  exit 1
fi

if ! confirm; then
  echo "Cancelled."
  exit 0
fi

remove_path "${TARGET_DIR}/TEAMAGENT.md"
remove_path "${TARGET_DIR}/commands/plan.md"
remove_path "${TARGET_DIR}/commands/review.md"
remove_path "${TARGET_DIR}/commands/build.md"
remove_path "${TARGET_DIR}/commands/debug.md"
remove_path "${TARGET_DIR}/commands/ops-debug.md"
remove_path "${TARGET_DIR}/commands/deploy-check.md"
remove_path "${TARGET_DIR}/commands/doc-sync.md"
remove_path "${TARGET_DIR}/templates/runbook-template.md"
remove_path "${TARGET_DIR}/templates/incident-summary-template.md"
remove_path "${TARGET_DIR}/templates/api-change-template.md"
remove_path "${TARGET_DIR}/templates/release-checklist-template.md"
remove_path "${TARGET_DIR}/.teamagent-install.json"
remove_path "${TARGET_DIR}/.teamagent-version"
remove_dir_if_empty "${TARGET_DIR}/commands"
remove_dir_if_empty "${TARGET_DIR}/templates"
remove_dir_if_empty "${TARGET_DIR}"

if [[ "${DRY_RUN}" -eq 1 ]]; then
  echo "Dry run complete."
fi
