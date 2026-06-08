# spec-workflows

Workflow rules, templates, and rubrics for AI-assisted specification creation.

## Overview

spec-workflows provides the content layer for specification orchestration:

- **Workflows**: Step-by-step guidance for creating specs (MRD, PRD, TRD, etc.)
- **Templates**: Markdown scaffolds for each spec type
- **Rubrics**: Evaluation criteria for spec quality
- **Extensions**: Organization-specific customizations

This repository is designed to be:

1. **Used directly** - Copy workflows to your project
2. **Forked** - Organizations customize by adding extensions
3. **Consumed by tooling** - [visionspec](https://github.com/ProductBuildersHQ/visionspec) CLI uses these workflows

## Workflows

Three methodologies at two levels each:

| Methodology | Product Level | Feature Level |
|-------------|--------------|---------------|
| **AWS Working Backwards** | MRD → Press → FAQ → Narrative → PRD → UXD → TRD → IRD → spec.md | OpportunitySpec → PRD → UXD → TRD → spec.md |
| **Big Tech** | MRD → PRD → UXD → TRD → IRD → spec.md | OpportunitySpec → PRD → UXD → TRD → spec.md |
| **Lean Startup** | Hypothesis → PRD → TRD → spec.md | OpportunitySpec → PRD → TRD → spec.md |

### Product vs Feature Level

| Level | Starting Spec | Narrative | Use When |
|-------|--------------|-----------|----------|
| **Product** | MRD (Market Requirements) | 6-pager | New product, market entry, major initiative |
| **Feature** | OpportunitySpec (12-box) | None (OpportunitySpec serves this purpose) | Feature, enhancement, capability |

## Quick Start

### Option 1: With visionspec CLI (Recommended)

```bash
# Install visionspec
go install github.com/ProductBuildersHQ/visionspec/cmd/visionspec@latest

# Initialize project with workflow
visionspec init my-project --workflow aws-working-backwards/product

# Start authoring
visionspec create mrd -p my-project
```

### Option 2: Copy to Project (Claude Code / Kiro)

```bash
# Clone this repo
git clone https://github.com/ProductBuildersHQ/spec-workflows.git

# Copy to your project (Claude Code)
./spec-workflows/platforms/claude-code/setup.sh \
  --workflow aws-working-backwards/product \
  --target ~/my-project

# Trigger workflow
# In Claude Code, say: "Using VisionSpec, create specs for [your idea]"
```

### Option 3: Fork for Organization Customization

```bash
# Fork this repo
gh repo fork ProductBuildersHQ/spec-workflows --clone

# Add your organization's extensions
cp -r extensions/_example extensions/acme-corp
# Edit extensions/acme-corp/config.yaml

# Use your fork
visionspec config set workflows-repo ~/acme-corp/spec-workflows
```

## Directory Structure

```
spec-workflows/
├── workflows/                    # Entry point workflows
│   ├── aws-working-backwards/
│   │   ├── product/
│   │   │   └── core-workflow.md  # MRD → ... → spec.md
│   │   └── feature/
│   │       └── core-workflow.md  # OpportunitySpec → ... → spec.md
│   ├── big-tech/
│   └── lean-startup/
│
├── rule-details/                 # Detailed guidance (referenced by workflows)
│   ├── common/                   # Shared across all workflows
│   ├── source-specs/             # MRD, OpportunitySpec, PRD, UXD authoring
│   ├── gtm-specs/                # Press, FAQ, Narrative authoring
│   ├── technical-specs/          # TRD, IRD synthesis
│   └── reconciliation/           # Spec reconciliation
│
├── templates/                    # Spec templates by methodology
│   ├── aws-working-backwards/
│   ├── big-tech/
│   ├── lean-startup/
│   └── default/                  # Fallback templates
│
├── rubrics/                      # Evaluation criteria by methodology
│   ├── aws-working-backwards/
│   ├── big-tech/
│   ├── lean-startup/
│   └── default/
│
├── extensions/                   # Organization customizations
│   └── _example/                 # Template for creating extensions
│
└── platforms/                    # Platform-specific setup
    ├── claude-code/
    ├── kiro/
    └── amazon-q/
```

## Spec Types

### Source Specs (Human-Authored)

| Spec | Level | Description |
|------|-------|-------------|
| **MRD** | Product | Market Requirements - problem, audience, business goals |
| **OpportunitySpec** | Feature | 12-box opportunity evaluation (Patton + Cagan) |
| **PRD** | Both | Product Requirements - user stories, functional requirements |
| **UXD** | Both | User Experience Design - journeys, interaction flows |

### GTM Specs (LLM-Generated, Product Level)

| Spec | Description |
|------|-------------|
| **Press Release** | Customer announcement (Working Backwards) |
| **FAQ** | Challenges assumptions, surfaces gaps |
| **Narrative** | 6-pager for stakeholder review |

### Technical Specs (LLM-Synthesized)

| Spec | Description |
|------|-------------|
| **TRD** | Technical Requirements - architecture, APIs, data models |
| **IRD** | Infrastructure Requirements - deployment, scaling, operations |

### Output Specs

| Spec | Description |
|------|-------------|
| **spec.md** | Reconciled execution specification |

## Organization Customization

### Creating an Extension

1. Copy the example extension:
   ```bash
   cp -r extensions/_example extensions/your-org
   ```

2. Edit `extensions/your-org/config.yaml`:
   ```yaml
   name: your-org
   description: Your Organization customizations

   base:
     workflow: aws-working-backwards
     level: product

   overrides:
     templates:
       - prd    # Use your-org/templates/prd.md
     rubrics:
       - prd    # Use your-org/rubrics/prd.yaml

   rules:
     - constraints.md
   ```

3. Add custom templates, rubrics, or constraint rules as needed.

### Extension Capabilities

| Capability | How |
|------------|-----|
| **Override templates** | Add `templates/{spec-type}.md` |
| **Override rubrics** | Add `rubrics/{spec-type}.yaml` |
| **Add constraints** | Add rule files, reference in `config.yaml` |
| **Require additional specs** | Set `required_specs` in `config.yaml` |

## Platform Setup

### Claude Code

```bash
./platforms/claude-code/setup.sh \
  --workflow aws-working-backwards/product \
  --extension acme-corp \
  --target ~/my-project
```

Creates:
- `CLAUDE.md` - Entry point with workflow rules
- `.spec-workflows/` - Rule details, templates, rubrics

### Kiro

```bash
./platforms/kiro/setup.sh \
  --workflow aws-working-backwards/product \
  --target ~/my-project
```

Creates:
- `.kiro/steering/spec-workflows/` - Steering files
- `.kiro/spec-workflow-details/` - Supporting files

### Amazon Q

```bash
./platforms/amazon-q/setup.sh \
  --workflow aws-working-backwards/product \
  --target ~/my-project
```

Creates:
- `.amazonq/rules/spec-workflows/` - Rule files

## Trigger Pattern

After setup, trigger workflows by saying:

> "Using VisionSpec, [your intent]"

Examples:

- "Using VisionSpec, create specs for a user authentication system"
- "Using VisionSpec, help me write a PRD for mobile payments"
- "Using VisionSpec, evaluate my current PRD draft"

## Related Projects

- [visionspec](https://github.com/ProductBuildersHQ/visionspec) - CLI/MCP server for spec orchestration
- [prism-roadmap](https://github.com/grokify/prism-roadmap) - OpportunitySpec framework
- [productbuildershq-frameworks](https://github.com/ProductBuildersHQ/productbuildershq-frameworks) - Maturity models (AI-DORA, ASDM)

## License

MIT License - see [LICENSE](LICENSE)
