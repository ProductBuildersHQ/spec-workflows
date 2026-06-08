# VisionSpec: Lean Startup (Feature Level)

This workflow guides feature specification using Lean Startup methodology - focusing on validated learning through rapid experimentation.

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
OpportunitySpec (Lean Version)
 ↓
PRD (MVP Focused)
 ↓
TRD (Minimal Design)
 ↓
spec.md (Execution Spec)
```

## Phase 1: Lean OpportunitySpec

### Purpose

Quickly evaluate feature opportunity with focus on testable hypotheses.

### Simplified 12-Box (Lean Version)

Focus on 6 essential boxes:

| Box | Question | Lean Focus |
|-----|----------|------------|
| Users & Problem | Who has the problem? | Specific, reachable users |
| Solution Ideas | What's the MVP? | Smallest testable solution |
| User Value | What's the benefit? | One clear benefit |
| Success Metrics | How do we measure? | One key metric |
| Risks & Assumptions | What could be wrong? | Riskiest assumption |
| Recommendation | Build or not? | Go/No-Go for experiment |

### Process

1. **Load template** from `templates/lean-startup/opportunity-spec.md`
2. **Time-box to 2-4 hours**
3. **Focus on**:
   - Identifying riskiest assumption
   - Defining smallest experiment
   - Setting clear success/failure criteria
4. **Evaluate** using `rubrics/lean-startup/opportunity-spec.yaml`
5. **Finalize** to `docs/specs/{project}/source/opportunity-spec.md`

### Gate

Must answer: "What's the riskiest assumption and how will we test it?"

## Phase 2: MVP PRD

### Purpose

Define the minimum feature set to test the hypothesis.

### Process

1. **Load template** from `templates/lean-startup/prd.md`
2. **Ruthlessly scope down**:
   - One user story
   - Happy path only
   - No edge cases in MVP
   - No nice-to-haves
3. **Define clearly**:
   - What we're building
   - What we're NOT building (explicit)
   - How we'll measure success
   - When we'll evaluate (time-box)
4. **Evaluate** using `rubrics/lean-startup/prd.yaml`
5. **Finalize** to `docs/specs/{project}/source/prd.md`

### Time Constraint

PRD should take < 1 day to write.

## Phase 3: Minimal TRD

### Purpose

Just enough technical design to build the MVP.

### Process

1. **Synthesize** from PRD:
   ```bash
   visionspec synthesize trd -p {project}
   ```
2. **Accept shortcuts**:
   - Technical debt is OK
   - Manual processes are OK
   - Fake backends are OK
3. **Document trade-offs**:
   - What we're skipping
   - What we'd need for production
4. **Evaluate** using `rubrics/lean-startup/trd.yaml`
5. **Finalize** to `docs/specs/{project}/technical/trd.md`

## Phase 4: Reconciliation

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
│   ├── opportunity-spec.md  # Lean evaluation
│   └── prd.md               # MVP PRD
├── technical/
│   └── trd.md               # Minimal TRD
├── spec.md
└── visionspec.yaml
```

## Experiment Tracking

After implementation, track results:

```markdown
# Experiment Results

## Hypothesis
[What we believed]

## Experiment
[What we built/tested]

## Results
- Metric: [value]
- Target: [threshold]
- Outcome: [Met/Not Met]

## Learnings
[What we learned]

## Decision
- [ ] Persevere (expand feature)
- [ ] Pivot (change approach)
- [ ] Kill (abandon feature)

## Next Steps
[If persevere or pivot]
```

## Timeline

| Phase | Duration |
|-------|----------|
| Lean OpportunitySpec | 2-4 hours |
| MVP PRD | 4-8 hours |
| Minimal TRD | 2-4 hours |
| **Total Spec Time** | **1-2 days** |
| Build MVP | 1-2 weeks |
| Measure & Learn | 1 week |

## When to Use This Workflow

- New feature with uncertain value
- Exploring new user segment
- Testing new technology
- High uncertainty, need validation

## When NOT to Use This Workflow

- Feature with known, proven value
- Compliance/regulatory requirements
- Core platform infrastructure
- Customer commitments with SLAs
