#!/bin/bash
#
# Setup spec-workflows for Kiro CLI/IDE
#
# Usage:
#   ./setup.sh --workflow aws-working-backwards/product --target ~/my-project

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

# Parse workflow
METHODOLOGY=$(echo "$WORKFLOW" | cut -d'/' -f1)
LEVEL=$(echo "$WORKFLOW" | cut -d'/' -f2)

# Validate workflow exists
WORKFLOW_FILE="$REPO_ROOT/workflows/$METHODOLOGY/$LEVEL/core-workflow.md"
if [[ ! -f "$WORKFLOW_FILE" ]]; then
    echo "Error: Workflow not found: $WORKFLOW"
    exit 1
fi

# Create target directories
mkdir -p "$TARGET"
mkdir -p "$TARGET/.kiro/steering/spec-workflows"
mkdir -p "$TARGET/.kiro/spec-workflow-details"

echo "Setting up spec-workflows for Kiro..."
echo "  Workflow: $WORKFLOW"
echo "  Target: $TARGET"

# Copy core workflow to steering
echo "Copying workflow to steering..."
cp "$WORKFLOW_FILE" "$TARGET/.kiro/steering/spec-workflows/core-workflow.md"

# Copy rule-details
echo "Copying rule-details..."
cp -r "$REPO_ROOT/rule-details" "$TARGET/.kiro/spec-workflow-details/"

# Copy templates
echo "Copying templates..."
if [[ -d "$REPO_ROOT/templates/$METHODOLOGY" ]]; then
    cp -r "$REPO_ROOT/templates/$METHODOLOGY" "$TARGET/.kiro/spec-workflow-details/templates"
else
    cp -r "$REPO_ROOT/templates/default" "$TARGET/.kiro/spec-workflow-details/templates"
fi

# Copy rubrics
echo "Copying rubrics..."
if [[ -d "$REPO_ROOT/rubrics/$METHODOLOGY" ]]; then
    cp -r "$REPO_ROOT/rubrics/$METHODOLOGY" "$TARGET/.kiro/spec-workflow-details/rubrics"
else
    cp -r "$REPO_ROOT/rubrics/default" "$TARGET/.kiro/spec-workflow-details/rubrics"
fi

# Copy extension if specified
if [[ -n "$EXTENSION" ]]; then
    EXTENSION_DIR="$REPO_ROOT/extensions/$EXTENSION"
    if [[ -d "$EXTENSION_DIR" ]]; then
        echo "Copying extension: $EXTENSION..."
        cp -r "$EXTENSION_DIR" "$TARGET/.kiro/spec-workflow-details/extension"
    else
        echo "Warning: Extension not found: $EXTENSION"
    fi
fi

echo ""
echo "Setup complete!"
echo ""
echo "To start using VisionSpec in Kiro:"
echo "  1. Open your project in Kiro: cd $TARGET && kiro"
echo "  2. Say: \"Using VisionSpec, create specs for [your idea]\""
echo ""
