#!/bin/bash
#
# Setup spec-workflows for Claude Code
#
# Usage:
#   ./setup.sh --workflow aws-working-backwards/product --target ~/my-project
#   ./setup.sh --workflow big-tech/feature --extension acme-corp --target ~/my-project

set -e

# Default values
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
WORKFLOW=""
EXTENSION=""
TARGET=""

# Parse arguments
while [[ $# -gt 0 ]]; do
    case $1 in
        --workflow)
            WORKFLOW="$2"
            shift 2
            ;;
        --extension)
            EXTENSION="$2"
            shift 2
            ;;
        --target)
            TARGET="$2"
            shift 2
            ;;
        -h|--help)
            echo "Usage: $0 --workflow <workflow> --target <directory> [--extension <extension>]"
            echo ""
            echo "Options:"
            echo "  --workflow   Workflow to use (e.g., aws-working-backwards/product)"
            echo "  --target     Target project directory"
            echo "  --extension  Optional extension to include"
            echo ""
            echo "Available workflows:"
            ls -d "$REPO_ROOT/workflows"/*/* 2>/dev/null | sed "s|$REPO_ROOT/workflows/||"
            exit 0
            ;;
        *)
            echo "Unknown option: $1"
            exit 1
            ;;
    esac
done

# Validate required arguments
if [[ -z "$WORKFLOW" ]]; then
    echo "Error: --workflow is required"
    exit 1
fi

if [[ -z "$TARGET" ]]; then
    echo "Error: --target is required"
    exit 1
fi

# Parse workflow into methodology and level
METHODOLOGY=$(echo "$WORKFLOW" | cut -d'/' -f1)
LEVEL=$(echo "$WORKFLOW" | cut -d'/' -f2)

# Validate workflow exists
WORKFLOW_FILE="$REPO_ROOT/workflows/$METHODOLOGY/$LEVEL/core-workflow.md"
if [[ ! -f "$WORKFLOW_FILE" ]]; then
    echo "Error: Workflow not found: $WORKFLOW"
    echo "Available workflows:"
    ls -d "$REPO_ROOT/workflows"/*/* 2>/dev/null | sed "s|$REPO_ROOT/workflows/||"
    exit 1
fi

# Create target directory if needed
mkdir -p "$TARGET"

echo "Setting up spec-workflows for Claude Code..."
echo "  Workflow: $WORKFLOW"
echo "  Target: $TARGET"
if [[ -n "$EXTENSION" ]]; then
    echo "  Extension: $EXTENSION"
fi

# Create .spec-workflows directory
SPEC_WORKFLOWS_DIR="$TARGET/.spec-workflows"
mkdir -p "$SPEC_WORKFLOWS_DIR"

# Copy rule-details
echo "Copying rule-details..."
cp -r "$REPO_ROOT/rule-details" "$SPEC_WORKFLOWS_DIR/"

# Copy templates (methodology-specific, falling back to default)
echo "Copying templates..."
if [[ -d "$REPO_ROOT/templates/$METHODOLOGY" ]]; then
    cp -r "$REPO_ROOT/templates/$METHODOLOGY" "$SPEC_WORKFLOWS_DIR/templates"
else
    cp -r "$REPO_ROOT/templates/default" "$SPEC_WORKFLOWS_DIR/templates"
fi

# Copy rubrics (methodology-specific, falling back to default)
echo "Copying rubrics..."
if [[ -d "$REPO_ROOT/rubrics/$METHODOLOGY" ]]; then
    cp -r "$REPO_ROOT/rubrics/$METHODOLOGY" "$SPEC_WORKFLOWS_DIR/rubrics"
else
    cp -r "$REPO_ROOT/rubrics/default" "$SPEC_WORKFLOWS_DIR/rubrics"
fi

# Copy extension if specified
if [[ -n "$EXTENSION" ]]; then
    EXTENSION_DIR="$REPO_ROOT/extensions/$EXTENSION"
    if [[ -d "$EXTENSION_DIR" ]]; then
        echo "Copying extension: $EXTENSION..."
        cp -r "$EXTENSION_DIR" "$SPEC_WORKFLOWS_DIR/extension"
    else
        echo "Warning: Extension not found: $EXTENSION"
    fi
fi

# Generate CLAUDE.md
echo "Generating CLAUDE.md..."
cat > "$TARGET/CLAUDE.md" << EOF
# VisionSpec: $METHODOLOGY ($LEVEL Level)

Activate this workflow when user says: **"Using VisionSpec, [intent]"**

## Rule Details Location

Rule details are in \`.spec-workflows/rule-details/\`

## Workflow

$(cat "$WORKFLOW_FILE" | grep -A 1000 "^## " | head -500)
EOF

echo ""
echo "Setup complete!"
echo ""
echo "To start using VisionSpec in Claude Code:"
echo "  1. Open your project in Claude Code: cd $TARGET && claude"
echo "  2. Say: \"Using VisionSpec, create specs for [your idea]\""
echo ""
