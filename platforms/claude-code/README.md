# Claude Code Setup

This directory contains setup scripts for using spec-workflows with Claude Code.

## Quick Start

```bash
# From the spec-workflows repo
./platforms/claude-code/setup.sh \
  --workflow aws-working-backwards/product \
  --target ~/my-project
```

## Options

| Option | Required | Description |
|--------|----------|-------------|
| `--workflow` | Yes | Workflow to use (e.g., `aws-working-backwards/product`) |
| `--target` | Yes | Target project directory |
| `--extension` | No | Organization extension to include |

## Available Workflows

- `aws-working-backwards/product` - Full product workflow with MRD, Press, FAQ, Narrative
- `aws-working-backwards/feature` - Feature workflow with OpportunitySpec
- `big-tech/product` - Big Tech methodology (product level)
- `big-tech/feature` - Big Tech methodology (feature level)
- `lean-startup/product` - Lean Startup methodology (product level)
- `lean-startup/feature` - Lean Startup methodology (feature level)

## What Gets Created

```
my-project/
├── CLAUDE.md                    # Entry point with workflow instructions
└── .spec-workflows/             # Supporting files
    ├── rule-details/            # Detailed authoring guidance
    ├── templates/               # Spec templates
    └── rubrics/                 # Evaluation criteria
```

## With Organization Extension

```bash
./platforms/claude-code/setup.sh \
  --workflow aws-working-backwards/product \
  --extension acme-corp \
  --target ~/my-project
```

This adds:

```
my-project/
└── .spec-workflows/
    └── extension/               # Organization customizations
        ├── config.yaml
        ├── constraints.md
        ├── templates/           # Override templates
        └── rubrics/             # Override rubrics
```

## Using the Workflow

After setup:

1. Open your project in Claude Code:
   ```bash
   cd ~/my-project
   claude
   ```

2. Trigger the workflow:
   ```
   Using VisionSpec, create specs for a user authentication system
   ```

3. Follow the guided workflow through each phase

## Manual Setup

If you prefer manual setup:

1. Copy `CLAUDE.md` to your project root
2. Copy `.spec-workflows/` to your project
3. Edit `CLAUDE.md` if needed

## Updating

To update to a new version of spec-workflows:

```bash
# Pull latest
cd /path/to/spec-workflows
git pull

# Re-run setup
./platforms/claude-code/setup.sh \
  --workflow aws-working-backwards/product \
  --target ~/my-project
```

Note: This will overwrite existing workflow files but preserve your specs in `docs/specs/`.
