# VisionSpec: AWS Working Backwards (Product Level)

This workflow guides the creation of product specifications using Amazon's Working Backwards methodology.

## Trigger Pattern

Activate when user says: **"Using VisionSpec, [intent]"**

Examples:

- "Using VisionSpec, create specs for a new payment platform"
- "Using VisionSpec, help me write an MRD for our analytics product"

## Rule Details Location

Check these paths in order and use the first one that exists:

1. `.spec-workflows/rule-details/`
2. `.visionspec/rule-details/`
3. `.kiro/spec-workflow-details/`
4. `.amazonq/spec-workflow-details/`

## Workflow Overview

```
MRD (Market Requirements)
 ↓
Press Release (Customer Announcement)
 ↓
FAQ (Challenge Assumptions)
 ↓
Narrative (6-Pager for Stakeholder Review)
 ↓
PRD (Product Requirements)
 ↓
UXD (User Experience Design)
 ↓
TRD (Technical Requirements) ← LLM Synthesized
 ↓
IRD (Infrastructure Requirements) ← LLM Synthesized
 ↓
spec.md (Reconciled Execution Spec)
```

## Phase 1: Discovery (MRD)

### Purpose

Define the market problem, target audience, and business opportunity.

### Process

1. **Load MRD template** from `templates/aws-working-backwards/mrd.md`
2. **Ask discovery questions** following `rule-details/source-specs/mrd-authoring.md`
3. **Collaboratively fill sections**:
   - Market Problem
   - Target Audience
   - Business Goals
   - Success Metrics
   - Competitive Landscape
4. **Evaluate draft** using rubric from `rubrics/aws-working-backwards/mrd.yaml`
5. **Iterate** until evaluation passes (score >= 7.0, no critical findings)
6. **Finalize** MRD to `docs/specs/{project}/source/mrd.md`

### Gate

MRD must be approved before proceeding to Press Release.

## Phase 2: Working Backwards (Press Release)

### Purpose

Write the customer announcement as if the product already exists.

### Process

1. **Load Press template** from `templates/aws-working-backwards/press.md`
2. **Synthesize** from MRD following `rule-details/gtm-specs/press-authoring.md`
3. **Key sections**:
   - Headline (customer benefit)
   - Subheadline (what it does)
   - Problem paragraph
   - Solution paragraph
   - Customer quote
   - Call to action
4. **Evaluate** using `rubrics/aws-working-backwards/press.yaml`
5. **Finalize** to `docs/specs/{project}/gtm/press.md`

## Phase 3: Challenge Assumptions (FAQ)

### Purpose

Surface gaps, challenge claims, and identify risks.

### Process

1. **Load FAQ template** from `templates/aws-working-backwards/faq.md`
2. **Generate questions** that challenge MRD and Press Release
3. **Categories**:
   - Customer questions (skeptical)
   - Stakeholder questions (business viability)
   - Technical questions (feasibility)
   - Competitive questions (differentiation)
4. **Answer each question** with evidence or identify as risk
5. **Evaluate** using `rubrics/aws-working-backwards/faq.yaml`
6. **Finalize** to `docs/specs/{project}/gtm/faq.md`

## Phase 4: Stakeholder Alignment (Narrative)

### Purpose

Create the 6-pager narrative for broader team review and approval.

### Process

1. **Load Narrative template** from `templates/aws-working-backwards/narrative.md`
2. **Synthesize** from MRD, Press, FAQ following `rule-details/gtm-specs/narrative-authoring.md`
3. **Structure** (6 pages):
   - Page 1: Introduction and problem
   - Page 2: Current state and customer pain
   - Page 3: Solution and approach
   - Page 4: Business model and metrics
   - Page 5: Risks and mitigations
   - Page 6: Roadmap and ask
4. **Evaluate** using `rubrics/aws-working-backwards/narrative.yaml`
5. **Finalize** to `docs/specs/{project}/gtm/narrative.md`

### Gate

Narrative must be reviewed by stakeholders before proceeding to PRD.
This is the key decision point for resource commitment.

## Phase 5: Requirements (PRD)

### Purpose

Define functional requirements and user stories.

### Process

1. **Load PRD template** from `templates/aws-working-backwards/prd.md`
2. **Author** following `rule-details/source-specs/prd-authoring.md`
3. **Key sections**:
   - Problem Statement (from MRD)
   - User Personas
   - User Stories (INVEST criteria)
   - Functional Requirements
   - Non-Functional Requirements
   - Success Metrics
   - Out of Scope
4. **Evaluate** using `rubrics/aws-working-backwards/prd.yaml`
5. **Finalize** to `docs/specs/{project}/source/prd.md`

## Phase 6: User Experience (UXD)

### Purpose

Define user journeys and interaction flows.

### Process

1. **Load UXD template** from `templates/aws-working-backwards/uxd.md`
2. **Author** following `rule-details/source-specs/uxd-authoring.md`
3. **Key sections**:
   - User Journeys
   - Key Screens/Views
   - Interaction Flows
   - Accessibility Requirements
   - Error States
4. **Evaluate** using `rubrics/aws-working-backwards/uxd.yaml`
5. **Finalize** to `docs/specs/{project}/source/uxd.md`

## Phase 7: Technical Design (TRD)

### Purpose

Define architecture, APIs, and data models.

### Process

1. **Load TRD template** from `templates/aws-working-backwards/trd.md`
2. **Synthesize** from PRD + UXD following `rule-details/technical-specs/trd-synthesis.md`
3. **Use visionspec CLI** for synthesis:
   ```bash
   visionspec synthesize trd -p {project}
   ```
4. **Key sections**:
   - Architecture Overview
   - Component Design
   - API Specifications
   - Data Models
   - Security Design
   - Performance Requirements
5. **Review with engineering** (they read the 6-pager first)
6. **Evaluate** using `rubrics/aws-working-backwards/trd.yaml`
7. **Finalize** to `docs/specs/{project}/technical/trd.md`

## Phase 8: Infrastructure (IRD)

### Purpose

Define deployment, scaling, and operations.

### Process

1. **Load IRD template** from `templates/aws-working-backwards/ird.md`
2. **Synthesize** from TRD following `rule-details/technical-specs/ird-synthesis.md`
3. **Use visionspec CLI**:
   ```bash
   visionspec synthesize ird -p {project}
   ```
4. **Key sections**:
   - Deployment Architecture
   - Scaling Strategy
   - Monitoring & Alerting
   - Disaster Recovery
   - Cost Estimates
5. **Evaluate** using `rubrics/aws-working-backwards/ird.yaml`
6. **Finalize** to `docs/specs/{project}/technical/ird.md`

## Phase 9: Reconciliation

### Purpose

Combine all specs into unified execution specification.

### Process

1. **Run reconciliation**:
   ```bash
   visionspec reconcile -p {project}
   ```
2. **Review conflicts** identified during reconciliation
3. **Resolve conflicts** with stakeholder input
4. **Generate** `docs/specs/{project}/spec.md`

## Output Structure

```
docs/specs/{project}/
├── source/
│   ├── mrd.md              # Market Requirements
│   ├── prd.md              # Product Requirements
│   └── uxd.md              # User Experience Design
├── gtm/
│   ├── press.md            # Press Release
│   ├── faq.md              # FAQ
│   └── narrative.md        # 6-Pager Narrative
├── technical/
│   ├── trd.md              # Technical Requirements
│   └── ird.md              # Infrastructure Requirements
├── eval/
│   ├── mrd.eval.json       # Evaluation results
│   ├── prd.eval.json
│   └── ...
├── spec.md                 # Reconciled execution spec
└── visionspec.yaml         # Project configuration
```

## Session Continuity

If the session is interrupted:

1. Check `visionspec status -p {project}` to see current state
2. Review which specs are complete vs in-progress
3. Resume from the last incomplete phase
4. Load any draft files (`*.draft.md`) to continue editing

## Binary Commands Reference

| Command | Purpose |
|---------|---------|
| `visionspec init {project}` | Initialize project |
| `visionspec create {type} -p {project}` | Create spec from template |
| `visionspec eval {type} -p {project}` | Evaluate spec |
| `visionspec synthesize {type} -p {project}` | Generate technical spec |
| `visionspec reconcile -p {project}` | Generate spec.md |
| `visionspec status -p {project}` | Check project status |
| `visionspec approve {type} -p {project}` | Approve spec |
