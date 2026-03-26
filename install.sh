#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
AVAILABLE_PACKS=("core" "dev" "ops" "docs")
AVAILABLE_AGENTS=("claude" "cline")
VERSION="$(cat "${SCRIPT_DIR}/VERSION")"
SELECTED_PACKS=()
AGENT="claude"
TARGET_DIR=""
NON_INTERACTIVE=0
DRY_RUN=0
FORCE_OVERWRITE=0
PRESET=""

usage() {
  cat <<'EOF'
Usage:
  ./install.sh [--agent NAME] [--target PATH] [--packs core,dev,...] [--preset NAME] [--yes]

Options:
  --agent NAME    Target agent. Available: claude, cline. Default: claude
  --target PATH   Install into an agent directory. Default varies by agent:
                    claude: $HOME/.claude
                    cline:  $HOME/.cline
  --packs LIST    Comma-separated packs. Available: core,dev,ops,docs
  --preset NAME   Named pack preset. Available: developer, ops, full
  --list-packs    Show available packs and presets
  --version       Show TeamAgent version
  --dry-run       Print planned file operations without copying files
  --force         Overwrite existing files without prompting
  --yes           Non-interactive mode
  --help          Show this message
EOF
}

write_install_metadata() {
  local joined_packs=""
  local pack
  for pack in "${SELECTED_PACKS[@]}"; do
    if [[ -n "${joined_packs}" ]]; then
      joined_packs="${joined_packs},"
    fi
    joined_packs="${joined_packs}${pack}"
  done

  cat > "${TARGET_DIR}/.teamagent-version" <<EOF
${VERSION}
EOF

  cat > "${TARGET_DIR}/.teamagent-install.json" <<EOF
{
  "name": "TeamAgent",
  "version": "${VERSION}",
  "agent": "${AGENT}",
  "target": "${TARGET_DIR}",
  "preset": "${PRESET}",
  "packs": "${joined_packs}"
}
EOF
}

is_valid_agent() {
  local agent="$1"
  for candidate in "${AVAILABLE_AGENTS[@]}"; do
    if [[ "${candidate}" == "${agent}" ]]; then
      return 0
    fi
  done
  return 1
}

default_target_for_agent() {
  local agent="$1"
  case "${agent}" in
    claude)
      echo "${HOME}/.claude"
      ;;
    cline)
      echo "${HOME}/.cline"
      ;;
  esac
}

is_valid_pack() {
  local pack="$1"
  for candidate in "${AVAILABLE_PACKS[@]}"; do
    if [[ "${candidate}" == "${pack}" ]]; then
      return 0
    fi
  done
  return 1
}

parse_packs() {
  local raw="$1"
  IFS=',' read -r -a parsed <<< "${raw}"
  SELECTED_PACKS=()
  for pack in "${parsed[@]}"; do
    if ! is_valid_pack "${pack}"; then
      echo "Unknown pack: ${pack}" >&2
      exit 1
    fi
    SELECTED_PACKS+=("${pack}")
  done
}

set_preset() {
  local preset="$1"
  PRESET="${preset}"
  case "${preset}" in
    developer)
      SELECTED_PACKS=("core" "dev")
      ;;
    ops)
      SELECTED_PACKS=("core" "dev" "ops")
      ;;
    full)
      SELECTED_PACKS=("core" "dev" "ops" "docs")
      ;;
    *)
      echo "Unknown preset: ${preset}" >&2
      exit 1
      ;;
  esac
}

print_catalog() {
  cat <<'EOF'
Available packs:
  core  Shared guidance, planning, review
  dev   Build/debug workflows for developers
  ops   Incident/deploy workflows for operations
  docs  Documentation and runbook support

Available presets:
  developer  core + dev
  ops        core + dev + ops
  full       core + dev + ops + docs
EOF
}

prompt_for_packs() {
  print_catalog
  echo "Available packs: ${AVAILABLE_PACKS[*]}"
  echo "Recommended default: core,dev"
  printf "Enter packs to install (comma-separated): "
  read -r raw
  if [[ -z "${raw}" ]]; then
    raw="core,dev"
  fi
  parse_packs "${raw}"
}

confirm_overwrite() {
  local dest_path="$1"
  if [[ "${FORCE_OVERWRITE}" -eq 1 || "${NON_INTERACTIVE}" -eq 1 ]]; then
    return 0
  fi

  printf "Overwrite existing file %s? [y/N]: " "${dest_path}"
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

copy_path() {
  local source_path="$1"
  local dest_path="$2"
  local dest_dir
  dest_dir="$(dirname "${dest_path}")"

  if [[ "${DRY_RUN}" -eq 1 ]]; then
    echo "[dry-run] ${source_path} -> ${dest_path}"
    return 0
  fi

  mkdir -p "${dest_dir}"
  if [[ -e "${dest_path}" ]]; then
    if ! confirm_overwrite "${dest_path}"; then
      echo "Skipped existing path: ${dest_path}"
      return 0
    fi
    rm -rf "${dest_path}"
  fi
  cp -R "${source_path}" "${dest_path}"
}

copy_manifest_files() {
  local pack="$1"
  local manifest="${SCRIPT_DIR}/manifests/${pack}.manifest"

  if [[ ! -f "${manifest}" ]]; then
    echo "Missing manifest for pack: ${pack}" >&2
    exit 1
  fi

  while IFS= read -r relative_path; do
    [[ -z "${relative_path}" ]] && continue
    local source_path="${SCRIPT_DIR}/packages/${pack}/${relative_path}"
    local dest_path="${TARGET_DIR}/${relative_path}"

    if [[ ! -e "${source_path}" ]]; then
      echo "Missing package file: ${source_path}" >&2
      exit 1
    fi

    copy_path "${source_path}" "${dest_path}"
  done < "${manifest}"
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --agent)
      if ! is_valid_agent "$2"; then
        echo "Unknown agent: $2. Available: ${AVAILABLE_AGENTS[*]}" >&2
        exit 1
      fi
      AGENT="$2"
      shift 2
      ;;
    --target)
      TARGET_DIR="$2"
      shift 2
      ;;
    --packs)
      parse_packs "$2"
      shift 2
      ;;
    --preset)
      set_preset "$2"
      shift 2
      ;;
    --list-packs)
      print_catalog
      exit 0
      ;;
    --version)
      echo "${VERSION}"
      exit 0
      ;;
    --dry-run)
      DRY_RUN=1
      shift
      ;;
    --force)
      FORCE_OVERWRITE=1
      shift
      ;;
    --yes)
      NON_INTERACTIVE=1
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

if [[ ${#SELECTED_PACKS[@]} -eq 0 ]]; then
  if [[ "${NON_INTERACTIVE}" -eq 1 ]]; then
    SELECTED_PACKS=("core" "dev")
  else
    prompt_for_packs
  fi
fi

if [[ -z "${TARGET_DIR}" ]]; then
  TARGET_DIR="$(default_target_for_agent "${AGENT}")"
fi

mkdir -p "${TARGET_DIR}"

AGENT_DISPLAY="$(echo "${AGENT}" | awk '{print toupper(substr($0,1,1)) substr($0,2)}')"
echo "Installing TeamAgent for ${AGENT_DISPLAY}"
echo "Version: ${VERSION}"
echo "Target: ${TARGET_DIR}"
echo "Packs: ${SELECTED_PACKS[*]}"
if [[ -n "${PRESET}" ]]; then
  echo "Preset: ${PRESET}"
fi
if [[ "${DRY_RUN}" -eq 1 ]]; then
  echo "Mode: dry-run"
fi

for pack in "${SELECTED_PACKS[@]}"; do
  copy_manifest_files "${pack}"
done

if [[ "${DRY_RUN}" -eq 1 ]]; then
  echo
  echo "Dry run complete."
  exit 0
fi

write_install_metadata

cat <<EOF

Installation complete.

Next steps:
1. Review ${TARGET_DIR}/TEAMAGENT.md
2. Review ${TARGET_DIR}/commands/ for installed commands
3. Share the onboarding docs from this repo with your team
EOF
