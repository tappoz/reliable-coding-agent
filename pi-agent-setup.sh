#!/usr/bin/env bash

# How to invoke this:
#
# export AI_CONFIG_DIR="$HOME/github/my-ai-config" ; ./pi-agent-setup.sh

set -Eeuo pipefail

# ---------------------------------------------------------------------------
# Configuration
# ---------------------------------------------------------------------------

# Required: Git repository containing AGENTS.md and skills/.
: "${AI_CONFIG_DIR:?Set AI_CONFIG_DIR to your AI configuration repository}"

# Allow overriding Pi's global configuration directory.
PI_DIR="${PI_CODING_AGENT_DIR:-$HOME/.pi/agent}"
SETTINGS="$PI_DIR/settings.json"

# ---------------------------------------------------------------------------
# Logging and cleanup
# ---------------------------------------------------------------------------

# Keep execution logs concise and timestamped.
log() {
  printf '[%s] %s\n' "$(date '+%H:%M:%S')" "$*"
}

# Report an error and stop execution.
die() {
  log "ERROR: $*"
  exit 1
}

# Remove temporary files, including when execution fails.
cleanup() {
  [[ -z "${TMP:-}" ]] || rm -f "$TMP"
}

trap cleanup EXIT
trap 'rc=$?; log "ERROR: Failed at line $LINENO (exit $rc)"; exit "$rc"' ERR

# ---------------------------------------------------------------------------
# Validate dependencies and source repository
# ---------------------------------------------------------------------------

# jq is required to safely merge settings without overwriting other options.
command -v jq >/dev/null || die "jq is required"

# Resolve the repository path to avoid registering relative paths.
[[ -d "$AI_CONFIG_DIR" ]] || die "Repository not found: $AI_CONFIG_DIR"
AI_CONFIG_DIR="$(cd "$AI_CONFIG_DIR" && pwd -P)"

AGENTS="$AI_CONFIG_DIR/AGENTS.md"
SKILLS="$AI_CONFIG_DIR/skills"

# Ensure the repository contains the expected instructions and skills.
[[ -f "$AGENTS" ]] || die "Missing instructions: $AGENTS"
[[ -d "$SKILLS" ]] || die "Missing skills directory: $SKILLS"

find "$SKILLS" -type f -name SKILL.md -print -quit | grep -q . \
  || die "No SKILL.md files found in $SKILLS"

log "AI repository: $AI_CONFIG_DIR"
log "Pi configuration: $PI_DIR"

# ---------------------------------------------------------------------------
# Prepare Pi global configuration directory
# ---------------------------------------------------------------------------

# Create the global directory if this is a fresh Pi installation.
mkdir -p "$PI_DIR"

# Resolve the destination before creating temporary configuration files.
PI_DIR="$(cd "$PI_DIR" && pwd -P)"
SETTINGS="$PI_DIR/settings.json"

# ---------------------------------------------------------------------------
# Register global instructions
# ---------------------------------------------------------------------------

DEST="$PI_DIR/AGENTS.md"

# Never replace a real file: only manage a symbolic link owned by this setup.
if [[ -e "$DEST" && ! -L "$DEST" ]]; then
  die "Refusing to overwrite existing file: $DEST"
fi

# Avoid recreating the link when it already points to the correct instructions.
if [[ "$(readlink "$DEST" 2>/dev/null || true)" == "$AGENTS" ]]; then
  log "AGENTS.md already linked."
else
  ln -sfn "$AGENTS" "$DEST"
  log "Linked AGENTS.md -> $AGENTS"
fi

# ---------------------------------------------------------------------------
# Initialize and validate global settings
# ---------------------------------------------------------------------------

# Create an empty configuration when Pi has no existing settings.
[[ -e "$SETTINGS" ]] || printf '{}\n' > "$SETTINGS"

# Refuse to modify unexpected files or malformed JSON.
[[ -f "$SETTINGS" && ! -L "$SETTINGS" ]] \
  || die "Invalid settings file: $SETTINGS"

jq -e 'type == "object" and ((.skills // []) | type == "array")' \
  "$SETTINGS" >/dev/null \
  || die "Invalid settings.json or skills configuration."

# ---------------------------------------------------------------------------
# Register the external skills directory
# ---------------------------------------------------------------------------

# Add the shared skills directory only once, preserving all other settings.
TMP="$(mktemp "$PI_DIR/.settings.XXXXXX")"

jq --arg path "$SKILLS" '
  .skills = (
    (.skills // []) as $current
    | if ($current | index($path)) != null
      then $current
      else $current + [$path]
      end
  )
  | .enableSkillCommands = true
' "$SETTINGS" > "$TMP"

# Replace settings only when their effective contents have changed.
if cmp -s "$SETTINGS" "$TMP"; then
  log "Pi settings already up to date."
else
  mv "$TMP" "$SETTINGS"
  TMP=""
  log "Registered skills directory: $SKILLS"
fi

# ---------------------------------------------------------------------------
# Finish
# ---------------------------------------------------------------------------

log "Pi global AI configuration ready."
log "Instructions: $DEST"
log "Skills: $SKILLS"
log "Settings: $SETTINGS"
log "Restart Pi or run /reload to apply changes."
