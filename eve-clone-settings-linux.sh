#!/bin/bash

# EVE Online UI Settings Copy Script
# Copies UI settings from one character to all others
# Uses Character ID (from evewho.com) instead of character name

# Color codes for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m' # No Color

# Function to auto-detect EVE settings directory
detect_eve_settings() {
  local base_paths=(
    "$HOME/.local/share/Steam"
    "$HOME/.steam/steam"
    "$HOME/.steam"
  )

  local eve_paths=(
    "c_ccp_eve_tq_tranquility"
    "c_programfiles(x86)_steam_steamapps_eve_tq_tranquility"
    "c_program_files_x86_ccp_eve_tq_tranquility"
    "c_programfiles_x86_ccp_eve_tq_tranquility"
  )

  for base in "${base_paths[@]}"; do
    for eve_path in "${eve_paths[@]}"; do
      local full_path="$base/steamapps/compatdata/8500/pfx/drive_c/users/steamuser/AppData/Local/CCP/EVE/$e>
      if [ -d "$full_path" ]; then
        echo "$full_path"
        return 0
      fi
    done
  done

  return 1
}

echo ""
echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${YELLOW}                    CLONE EVE SETTINGS${NC}"
echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""
echo -e "  ${YELLOW}⚙  Auto-detecting EVE settings directory...${NC}"
SETTINGS_DIR=$(detect_eve_settings)

if [ -z "$SETTINGS_DIR" ]; then
  echo ""
  echo -e "${RED}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
  echo -e "${RED}  ERROR: Could not auto-detect EVE settings directory${NC}"
  echo -e "${RED}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
  echo ""
  echo -e "${YELLOW}  Checked the following locations:${NC}"
  echo ""
  echo "    • ~/.local/share/Steam/steamapps/compatdata/8500/.../settings_Default"
  echo "    • ~/.steam/steam/steamapps/compatdata/8500/.../settings_Default"
  echo "    • ~/.steam/steamapps/compatdata/8500/.../settings_Default"
  echo ""
  echo -e "${YELLOW}  Please ensure:${NC}"
  echo ""
  echo "    1. EVE Online is installed via Steam"
  echo "    2. You have launched EVE at least once (to create settings)"
  echo "    3. Steam is using the default Proton prefix for EVE (AppID 8500)"
  echo ""
  exit 1
fi

echo -e "  ${GREEN}✓ Found settings at:${NC}"
echo -e "    $SETTINGS_DIR"
echo ""

# Show available character files
echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${YELLOW}  Available Character IDs${NC}"
echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""
echo -e "  ${YELLOW}Found the following character settings files:${NC}"
echo ""

for f in "$SETTINGS_DIR"/core_char_*.dat; do
  # Skip blank/corrupt filenames and the empty default file
  basename "$f" 2>/dev/null | grep -qE '^core_char_[0-9]+\.dat$' || continue
  ID=$(basename "$f" | sed 's/core_char_//' | sed 's/\.dat//')
  echo -e "    • ${GREEN}$ID${NC}  →  lookup: https://evewho.com/character/$ID"
done

echo ""
echo -e "  ${YELLOW}Look up the IDs above on evewho.com to find your master character.${NC}"
echo ""

# Get master character ID from user
echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${YELLOW}  Master Character Selection${NC}"
echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""
echo -e "  ${YELLOW}Enter the Character ID whose UI you want to copy:${NC}"
echo -e "  ${YELLOW}(Find it on https://evewho.com by searching your character name)${NC}"
echo -n "  > "
read -r MASTER_CHAR_ID

# Validate input is numeric
if ! [[ "$MASTER_CHAR_ID" =~ ^[0-9]+$ ]]; then
  echo ""
  echo -e "  ${RED}✗ Error: Character ID must be a number (e.g. 2112002135)${NC}"
  echo ""
  exit 1
fi

# Check if the file exists
MASTER_CHAR_FILE="$SETTINGS_DIR/core_char_${MASTER_CHAR_ID}.dat"

if [ ! -f "$MASTER_CHAR_FILE" ]; then
  echo ""
  echo -e "  ${RED}✗ Error: No settings file found for Character ID '$MASTER_CHAR_ID'${NC}"
  echo -e "  ${RED}  Expected: core_char_${MASTER_CHAR_ID}.dat${NC}"
  echo ""
  echo -e "  ${YELLOW}  Make sure you have logged in with this character at least once.${NC}"
  echo ""
  exit 1
fi

echo ""
echo -e "  ${GREEN}✓ Found character file: $(basename "$MASTER_CHAR_FILE")${NC}"
echo ""

# Confirm with user
echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${YELLOW}  Confirmation${NC}"
echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""
echo -e "  ${YELLOW}This will copy UI settings from:${NC}"
echo -e "    • $(basename "$MASTER_CHAR_FILE")"
echo ""
echo -e "  ${YELLOW}To ALL other characters on this installation.${NC}"
echo -e "  ${RED}  ⚠  Make sure EVE Online is closed before continuing!${NC}"
echo ""
echo -e -n "  ${YELLOW}Continue? (y/n):${NC} "
read -r CONFIRM

if [ "$CONFIRM" != "y" ] && [ "$CONFIRM" != "Y" ]; then
  echo ""
  echo -e "  ${YELLOW}Operation cancelled.${NC}"
  echo ""
  exit 0
fi

# Create backup
BACKUP_DIR="${SETTINGS_DIR}_backup_$(date +%Y%m%d_%H%M%S)"
echo ""
echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${YELLOW}  Backing Up & Replicating Settings${NC}"
echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""
echo -e "  ${YELLOW}⚙  Creating backup...${NC}"
cp -r "$SETTINGS_DIR" "$BACKUP_DIR"
echo -e "  ${GREEN}✓ Backup created at: $BACKUP_DIR${NC}"
echo ""

# Copy character settings to all other characters
echo -e "  ${YELLOW}⚙  Copying character settings...${NC}"
CHAR_COUNT=0
while IFS= read -r -d '' file; do
  # Only process files with numeric IDs
  basename "$file" 2>/dev/null | grep -qE '^core_char_[0-9]+\.dat$' || continue
  if [[ "$file" != "$MASTER_CHAR_FILE" ]]; then
    cp "$MASTER_CHAR_FILE" "$file"
    echo -e "     ${GREEN}✓${NC} $(basename "$file")"
    ((CHAR_COUNT++))
  fi
done < <(find "$SETTINGS_DIR" -maxdepth 1 -name "core_char_*.dat" -print0)

echo ""
echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${GREEN}                    CLONE COMPLETE${NC}"
echo -e "${GREEN}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""
echo -e "${GREEN}  ✓ Settings copied to $CHAR_COUNT character profile(s)${NC}"
echo ""
echo -e "${GREEN}  ✓ Backup created at:${NC}"
echo -e "    $BACKUP_DIR"
echo ""
echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${YELLOW}  Next Steps:${NC}"
echo -e "${YELLOW}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""
echo -e "  1. Launch EVE Online and test your characters"
echo -e "  2. If something went wrong, restore from backup:"
echo ""
echo -e "     ${YELLOW}rm -rf \"$SETTINGS_DIR\"${NC}"
echo -e "     ${YELLOW}mv \"$BACKUP_DIR\" \"$SETTINGS_DIR\"${NC}"
echo ""
echo -e "${YELLOW}━━━━━━━━━━━━━━━━━o7━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo ""

