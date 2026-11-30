#!/bin/bash
# Script to reorganize Bulldog project structure to industry standards

PROJECT_ROOT="/c/bulldog/Game"

cd "$PROJECT_ROOT"

# Create new directory structure
mkdir -p Build/Scripts/{automation,content_tools,blueprint_helpers,debug,archived}
mkdir -p Extras/{Media,Archive}
mkdir -p Docs/{DevLogs,Technical,GameJam}

echo "Moving Python scripts to Build/Scripts/..."

# Move automation scripts
mv add_*.py check_*.py fix_*.py create_*.py setup_*.py wire_*.py Build/Scripts/blueprint_helpers/ 2>/dev/null || true
mv debug_*.py diagnose_*.py inspect_*.py verify_*.py test_*.py Build/Scripts/debug/ 2>/dev/null || true
mv list_*.py find_*.py search_*.py get_*.py Build/Scripts/automation/ 2>/dev/null || true

# Move helper scripts that should stay accessible
mv unreal_helper.py Build/Scripts/ 2>/dev/null || true
mv take_screenshot.py Build/Scripts/ 2>/dev/null || true

# Move batch files to Build
mv *.bat Build/ 2>/dev/null || true

# Move markdown documentation
mv *.md Docs/Technical/ 2>/dev/null || true
mv README.txt QUICKSTART_*.txt Docs/ 2>/dev/null || true

# Move media files
mv *.mp4 *.png *.jpg *.jpeg Extras/Media/ 2>/dev/null || true
mv *.html Extras/ 2>/dev/null || true

# Clean up Python cache
find . -type d -name "__pycache__" -exec rm -rf {} + 2>/dev/null || true
find . -name "*.pyc" -delete 2>/dev/null || true

echo "Done! Review the changes before committing."
echo ""
echo "Next steps:"
echo "1. Update .gitignore to exclude Build/Scripts/"
echo "2. Remove Python scripts from Content folders"
echo "3. Update any references to moved scripts"
echo "4. Commit the reorganization"
