# VisionSpec: AWS Working Backwards (Feature Level)

This workflow guides the creation of feature specifications using a streamlined Working Backwards approach with OpportunitySpec.

## Trigger Pattern

Activate when user says: **"Using VisionSpec, [intent]"**

Examples:

- "Using VisionSpec, create specs for user authentication feature"
- "Using VisionSpec, help me evaluate this feature opportunity"

## Rule Details Location

Check these paths in order and use the first one that exists:

1. `.spec-workflows/rule-details/`
2. `.visionspec/rule-details/`
3. `.kiro/spec-workflow-details/`
4. `.amazonq/spec-workflow-details/`

## Workflow Overview

```
OpportunitySpec (12-Box Evaluation)
 ↓
PRD (Product Requirements)
 ↓
UXD (User Experience Design)
 ↓
TRD (Technical Requirements) ← LLM Synthesized
 ↓
spec.md (Reconciled Execution Spec)
```

## Why OpportunitySpec Instead of MRD?

| Document | Level | Purpose |
|----------|-------|---------|
| MRD | Product | Market entry, new product, major initiative |
| OpportunitySpec | Feature | Feature opportunity evaluation, enhancement |

OpportunitySpec combines:

- **Jeff Patton's Opportunity Canvas** (discovery-focused)
- **Marty Cagan's Opportunity Assessment** (business case-focused)

Into a unified 12-box framework that serves as the feature-level "narrative."

## Phase 1: Opportunity Evaluation (OpportunitySpec)

### Purpose

Evaluate the feature opportunity using the 12-box framework.

### The 12 Boxes

**Row 1: Discovery**

| Box 1 | Box 2 | Box 3 |
|-------|-------|-------|
| Users & Problem | Current Solutions | Solution Ideas |

**Row 2: Value**

| Box 4 | Box 5 | Box 6 |
|-------|-------|-------|
| User Value | Business Value | Competitive Edge |

**Row 3: Market**

| Box 7 | Box 8 | Box 9 |
|-------|-------|-------|
| Market & Timing | Go-to-Market | Success Metrics |

**Row 4: Validation**

| Box 10 | Box 11 | Box 12 |
|--------|--------|--------|
| Critical Requirements | Risks & Assumptions | Recommendation |

### Process

1. **Load OpportunitySpec template** from `templates/aws-working-backwards/opportunity-spec.md`
2. **Work through each box** following `rule-details/source-specs/opportunity-spec-authoring.md`
3. **For each box, ask**:
   - What do we know? (evidence)
   - What are we assuming? (hypothesis)
   - What do we need to validate? (risk)
4. **Complete Box 12: Recommendation**:
   - **Go**: Proceed to PRD
   - **No-Go**: Document learnings, stop
   - **Conditional**: Identify what must be true, validate first
5. **Evaluate** using `rubrics/aws-working-backwards/opportunity-spec.yaml`
6. **Finalize** to `docs/specs/{project}/source/opportunity-spec.md`

### Gate

OpportunitySpec must have a "Go" or "Conditional (validated)" recommendation before proceeding.

## Phase 2: Requirements (PRD)

### Purpose

Define functional requirements and user stories for the feature.

### Process

1. **Load PRD template** from `templates/aws-working-backwards/prd.md`
2. **Author** following `rule-details/source-specs/prd-authoring.md`
3. **Reference OpportunitySpec** for:
   - Problem statement (Box 1)
   - User value (Box 4)
   - Success metrics (Box 9)
4. **Key sections**:
   - Problem Statement
   - User Stories (INVEST criteria)
   - Functional Requirements
   - Non-Functional Requirements
   - Acceptance Criteria
   - Out of Scope
5. **Evaluate** using `rubrics/aws-working-backwards/prd.yaml`
6. **Finalize** to `docs/specs/{project}/source/prd.md`

## Phase 3: User Experience (UXD)

### Purpose

Define user journeys and interaction flows for the feature.

### Process

1. **Load UXD template** from `templates/aws-working-backwards/uxd.md`
2. **Author** following `rule-details/source-specs/uxd-authoring.md`
3. **Key sections**:
   - User Journeys (from PRD user stories)
   - Key Screens/Views
   - Interaction Flows
   - Error States
   - Accessibility
4. **Evaluate** using `rubrics/aws-working-backwards/uxd.yaml`
5. **Finalize** to `docs/specs/{project}/source/uxd.md`

## Phase 4: Technical Design (TRD)

### Purpose

Define architecture and implementation approach.

### Process

1. **Load TRD template** from `templates/aws-working-backwards/trd.md`
2. **Synthesize** from PRD + UXD:
   ```bash
   visionspec synthesize trd -p {project}
   ```
3. **Engineering reviews** OpportunitySpec for full context
4. **Key sections**:
   - Architecture Overview
   - Component Design
   - API Specifications
   - Data Models
   - Security Considerations
5. **Evaluate** using `rubrics/aws-working-backwards/trd.yaml`
6. **Finalize** to `docs/specs/{project}/technical/trd.md`

## Phase 5: Reconciliation

### Purpose

Combine specs into execution specification.

### Process

1. **Run reconciliation**:
   ```bash
   visionspec reconcile -p {project}
   ```
2. **Review** for consistency
3. **Generate** `docs/specs/{project}/spec.md`

## Output Structure

```
docs/specs/{project}/
├── source/
│   ├── opportunity-spec.md  # 12-Box Opportunity Evaluation
│   ├── prd.md               # Product Requirements
│   └── uxd.md               # User Experience Design
├── technical/
│   └── trd.md               # Technical Requirements
├── eval/
│   ├── opportunity-spec.eval.json
│   ├── prd.eval.json
│   └── ...
├── spec.md                  # Reconciled execution spec
└── visionspec.yaml          # Project configuration
```

## Feature vs Product: When to Escalate

Escalate to **Product Level** workflow if:

- Feature requires significant investment (> 1 quarter)
- Feature affects multiple teams
- Feature has strategic importance
- Stakeholders need 6-pager narrative for approval

To escalate:
```bash
visionspec init {project} --workflow aws-working-backwards/product
```

## Session Continuity

If the session is interrupted:

1. Check `visionspec status -p {project}`
2. Review OpportunitySpec recommendation status
3. Resume from last incomplete phase
4. Load draft files if present

## Binary Commands Reference

| Command | Purpose |
|---------|---------|
| `visionspec init {project} --workflow aws-working-backwards/feature` | Initialize feature project |
| `visionspec create opportunity-spec -p {project}` | Create OpportunitySpec |
| `visionspec eval opportunity-spec -p {project}` | Evaluate OpportunitySpec |
| `visionspec synthesize trd -p {project}` | Generate TRD |
| `visionspec reconcile -p {project}` | Generate spec.md |
| `visionspec status -p {project}` | Check status |
