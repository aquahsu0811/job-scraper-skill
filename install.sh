#!/bin/bash

# Job Scraper Skill - Installation Script
# This script installs the job-scraper skill for Claude Code

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

echo -e "${GREEN}╔═══════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║   Job Scraper Skill - Installation        ║${NC}"
echo -e "${GREEN}╚═══════════════════════════════════════════╝${NC}"
echo ""

# Check if Claude Code skills directory exists
SKILLS_DIR="$HOME/.claude/skills"

if [ ! -d "$HOME/.claude" ]; then
    echo -e "${YELLOW}Creating ~/.claude directory...${NC}"
    mkdir -p "$HOME/.claude"
fi

if [ ! -d "$SKILLS_DIR" ]; then
    echo -e "${YELLOW}Creating skills directory...${NC}"
    mkdir -p "$SKILLS_DIR"
fi

# Check if job-scraper already exists
TARGET_DIR="$SKILLS_DIR/job-scraper"

if [ -d "$TARGET_DIR" ]; then
    echo -e "${YELLOW}job-scraper skill already exists at $TARGET_DIR${NC}"
    read -p "Do you want to overwrite it? (y/N): " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        echo -e "${RED}Installation cancelled.${NC}"
        exit 1
    fi
    rm -rf "$TARGET_DIR"
fi

# Get the directory where this script is located
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Copy files to skills directory
echo -e "${GREEN}Installing job-scraper skill...${NC}"
mkdir -p "$TARGET_DIR"
cp "$SCRIPT_DIR/SKILL.md" "$TARGET_DIR/"
cp "$SCRIPT_DIR/README.md" "$TARGET_DIR/"
cp "$SCRIPT_DIR/LICENSE" "$TARGET_DIR/"

echo ""
echo -e "${GREEN}✓ Installation complete!${NC}"
echo ""
echo -e "The job-scraper skill has been installed to:"
echo -e "  ${YELLOW}$TARGET_DIR${NC}"
echo ""
echo -e "To use it, open Claude Code and try:"
echo -e "  ${YELLOW}搜尋前端工程師職缺${NC}"
echo -e "  ${YELLOW}Find React developer jobs in Taipei${NC}"
echo ""
echo -e "${GREEN}Note:${NC} This skill requires the agent-browser skill."
echo -e "Make sure you have it installed before using job-scraper."
echo ""
