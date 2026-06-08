# Process Overview

This document describes the VisionSpec workflow process that applies across all methodologies.

## Core Principles

### 1. Working Backwards

Start with the customer outcome and work backwards to requirements:

```
Customer Outcome → Market Need → Product Vision → Requirements → Technical Design → Implementation
```

### 2. Spec Categories

| Category | Authored By | Purpose |
|----------|-------------|---------|
| **Source Specs** | Human (with AI assistance) | Capture intent and requirements |
| **GTM Specs** | LLM (with human review) | Validate and communicate vision |
| **Technical Specs** | LLM (with engineering review) | Define implementation |
| **Output Specs** | LLM (reconciliation) | Unified execution specification |

### 3. Evaluation-Driven Quality

Every spec is evaluated before finalization:

- **Score >= 7.0**: Pass
- **No critical findings**: Required
- **No high findings**: Recommended

### 4. Gates and Approvals

Key decision points require explicit approval:

| Gate | Decision |
|------|----------|
| Post-MRD / Post-OpportunitySpec | Proceed with vision? |
| Post-Narrative (product level) | Commit resources? |
| Post-TRD | Architecture approved? |
| Post-Reconciliation | Ready for execution? |

## Workflow Modes

### Interactive Mode (Default)

AI assistant guides human through spec creation:

1. Load template
2. Ask discovery questions
3. Collaboratively fill sections
4. Evaluate and iterate
5. Finalize when passing

### Synthesis Mode

AI generates spec from existing specs:

1. Load source specs (e.g., PRD + UXD)
2. Apply synthesis rules
3. Generate target spec (e.g., TRD)
4. Human reviews and refines
5. Evaluate and finalize

### Evaluation Mode

AI evaluates existing spec:

1. Load spec content
2. Apply rubric criteria
3. Score each category
4. Identify findings
5. Provide recommendations

## Question Format

When asking users questions, use this format:

```markdown
## Question: [Topic]

[Context and explanation]

A) [Option A] - [Description]
B) [Option B] - [Description]
C) [Option C] - [Description]
X) Other (please describe)

[Answer]:
```

Wait for user to fill in `[Answer]:` before proceeding.

## File Conventions

### Spec Files

| Type | Location | Format |
|------|----------|--------|
| Source specs | `docs/specs/{project}/source/` | `{type}.md` |
| GTM specs | `docs/specs/{project}/gtm/` | `{type}.md` |
| Technical specs | `docs/specs/{project}/technical/` | `{type}.md` |
| Output spec | `docs/specs/{project}/` | `spec.md` |

### Draft Files

During authoring, use draft files:

- Content: `{type}.draft.md`
- Metadata: `{type}.draft.json`

Finalization moves draft to permanent location.

### Evaluation Files

Evaluation results stored in:

- Location: `docs/specs/{project}/eval/`
- Format: `{type}.eval.json`

## Project Configuration

Each project has `visionspec.yaml`:

```yaml
name: my-project
workflow: aws-working-backwards/product
specs:
  mrd:
    status: approved
    path: source/mrd.md
  prd:
    status: draft
    path: source/prd.md
```

## Error Handling

### Evaluation Failures

If a spec fails evaluation:

1. Review findings (especially critical/high)
2. Address each finding
3. Re-evaluate
4. Repeat until passing

### Synthesis Failures

If synthesis fails:

1. Check source specs are complete
2. Verify source specs are approved
3. Review error messages
4. Address gaps in source specs
5. Retry synthesis

### Reconciliation Conflicts

If reconciliation finds conflicts:

1. Review conflict details
2. Determine authoritative source
3. Update conflicting specs
4. Re-run reconciliation

## Progress Tracking

Use `visionspec status -p {project}` to see:

- Which specs are complete
- Which specs are in progress
- Evaluation results
- Approval status
- Next steps
