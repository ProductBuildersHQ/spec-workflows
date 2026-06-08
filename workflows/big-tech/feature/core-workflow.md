# VisionSpec: Big Tech (Feature Level)

This workflow guides feature specification using a synthesis of methodologies from leading technology companies, starting with OpportunitySpec for feature evaluation.

## Trigger Pattern

Activate when user says: **"Using VisionSpec, [intent]"**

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

## Phase 1: Opportunity Evaluation (OpportunitySpec)

### Purpose

Evaluate the feature opportunity using the 12-box framework combining Jeff Patton's Opportunity Canvas with Marty Cagan's Opportunity Assessment.

### The 12 Boxes

| Row | Box 1 | Box 2 | Box 3 |
|-----|-------|-------|-------|
| **Discovery** | Users & Problem | Current Solutions | Solution Ideas |
| **Value** | User Value | Business Value | Competitive Edge |
| **Market** | Market & Timing | Go-to-Market | Success Metrics |
| **Validation** | Critical Requirements | Risks & Assumptions | Recommendation |

### Process

1. **Load template** from `templates/big-tech/opportunity-spec.md`
2. **Work through each box** with data and evidence
3. **Apply Big Tech rigor**:
   - Quantify user impact
   - Calculate business value (revenue/cost)
   - Define measurable OKRs
4. **Complete Box 12: Recommendation**:
   - Go / No-Go / Conditional
5. **Evaluate** using `rubrics/big-tech/opportunity-spec.yaml`
6. **Finalize** to `docs/specs/{project}/source/opportunity-spec.md`

### Gate

Must have "Go" recommendation before proceeding.

## Phase 2: Product Requirements (PRD)

### Purpose

Define detailed requirements for the feature.

### Process

1. **Load PRD template** from `templates/big-tech/prd.md`
2. **Reference OpportunitySpec** for context
3. **Author with Big Tech standards**:
   - Clear problem statement with data
   - User stories with INVEST criteria
   - Detailed acceptance criteria
   - Edge cases enumerated
   - Performance requirements specified
4. **Evaluate** using `rubrics/big-tech/prd.yaml`
5. **Finalize** to `docs/specs/{project}/source/prd.md`

## Phase 3: User Experience Design (UXD)

### Purpose

Define user experience for the feature.

### Process

1. **Load UXD template** from `templates/big-tech/uxd.md`
2. **Author with focus on**:
   - User flows (happy path + edge cases)
   - Interaction patterns
   - Error handling
   - Accessibility (WCAG AA)
   - Mobile considerations
3. **Evaluate** using `rubrics/big-tech/uxd.yaml`
4. **Finalize** to `docs/specs/{project}/source/uxd.md`

## Phase 4: Technical Requirements (TRD)

### Purpose

Define technical implementation approach.

### Process

1. **Synthesize** from PRD + UXD:
   ```bash
   visionspec synthesize trd -p {project}
   ```
2. **Apply Big Tech standards**:
   - API design (versioned, documented)
   - Data model (with migrations)
   - Security review points
   - Performance budgets
   - Monitoring requirements
3. **Evaluate** using `rubrics/big-tech/trd.yaml`
4. **Finalize** to `docs/specs/{project}/technical/trd.md`

## Phase 5: Reconciliation

### Process

1. **Run reconciliation**:
   ```bash
   visionspec reconcile -p {project}
   ```
2. **Generate** `docs/specs/{project}/spec.md`

## Output Structure

```
docs/specs/{project}/
├── source/
│   ├── opportunity-spec.md
│   ├── prd.md
│   └── uxd.md
├── technical/
│   └── trd.md
├── eval/
│   └── *.eval.json
├── spec.md
└── visionspec.yaml
```

## Quality Checklist

- [ ] OpportunitySpec has quantified user impact
- [ ] OpportunitySpec has calculated business value
- [ ] PRD has measurable acceptance criteria
- [ ] UXD addresses accessibility
- [ ] TRD includes performance budgets
- [ ] All specs pass evaluation (score >= 7.0)
