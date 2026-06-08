# VisionSpec: Lean Startup (Product Level)

This workflow guides product specification using Lean Startup methodology - focusing on validated learning, rapid experimentation, and minimum viable products.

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
Hypothesis Document
 ↓
PRD (Lean - MVP Focused)
 ↓
TRD (Minimal Technical Design)
 ↓
spec.md (Execution Spec for MVP)
```

## Lean Startup Principles

| Principle | Application |
|-----------|-------------|
| **Build-Measure-Learn** | Every spec includes learning metrics |
| **Validated Learning** | Hypotheses over assumptions |
| **MVP** | Smallest thing to test hypothesis |
| **Pivot or Persevere** | Clear decision criteria |
| **Innovation Accounting** | Measurable progress metrics |

## Phase 1: Hypothesis Document

### Purpose

Define the core hypotheses to be tested with the MVP.

### Template Structure

```markdown
# Hypothesis Document

## Problem Hypothesis
We believe [target customer] has a problem with [problem description].

### Evidence
- [Evidence 1]
- [Evidence 2]

### How We'll Validate
- [Validation method]
- [Success criteria]

## Solution Hypothesis
We believe [solution approach] will solve [problem] for [customer].

### MVP Definition
The minimum we need to build to test this hypothesis:
- [Feature 1]
- [Feature 2]

### How We'll Validate
- [Metric to track]
- [Success threshold]

## Business Model Hypothesis
We believe [customer segment] will [pay/engage] because [value proposition].

### How We'll Validate
- [Metric]
- [Threshold]

## Riskiest Assumption
The assumption that, if wrong, would invalidate everything:
[Assumption]

### How We'll Test First
[Experiment design]
```

### Process

1. **Create Hypothesis Document**
2. **Identify riskiest assumption**
3. **Design MVP to test riskiest assumption first**
4. **Define success/failure criteria**
5. **Save to** `docs/specs/{project}/source/hypothesis.md`

### Gate

Riskiest assumption must be identified before proceeding.

## Phase 2: Lean PRD

### Purpose

Define MVP requirements focused on hypothesis validation.

### Key Differences from Standard PRD

| Standard PRD | Lean PRD |
|--------------|----------|
| Complete feature set | MVP feature set only |
| Detailed requirements | Just enough to build |
| Polish and edge cases | Happy path first |
| Long-term vision | 2-week sprint scope |

### Process

1. **Load template** from `templates/lean-startup/prd.md`
2. **Focus on**:
   - MVP scope (what's the smallest test?)
   - Learning metrics (what will we measure?)
   - Success criteria (when do we pivot/persevere?)
   - Time-boxed delivery (2-4 weeks max)
3. **Explicitly exclude**:
   - Nice-to-haves
   - Edge cases (document for later)
   - Premature optimization
4. **Evaluate** using `rubrics/lean-startup/prd.yaml`
5. **Finalize** to `docs/specs/{project}/source/prd.md`

### Lean PRD Sections

- Problem Summary (from hypothesis)
- MVP Scope (minimum features)
- User Story (singular, focused)
- Success Metrics (learning metrics)
- Pivot Criteria (when to change direction)
- Out of Scope (explicit list for MVP)

## Phase 3: Minimal TRD

### Purpose

Define just enough technical design to build the MVP.

### Key Differences from Standard TRD

| Standard TRD | Minimal TRD |
|--------------|-------------|
| Scalable architecture | Works for MVP scale |
| Production-ready | Demo-ready |
| Complete API design | MVP endpoints only |
| Full security | Basic security |

### Process

1. **Load template** from `templates/lean-startup/trd.md`
2. **Focus on**:
   - Fastest path to working MVP
   - Technical debt is acceptable
   - Monitoring for learning metrics
3. **Document**:
   - What we're skipping and why
   - What we'll need if hypothesis validates
4. **Evaluate** using `rubrics/lean-startup/trd.yaml`
5. **Finalize** to `docs/specs/{project}/technical/trd.md`

## Phase 4: Reconciliation

### Process

1. **Run reconciliation**:
   ```bash
   visionspec reconcile -p {project}
   ```
2. **Generate MVP-focused** `docs/specs/{project}/spec.md`

## Output Structure

```
docs/specs/{project}/
├── source/
│   ├── hypothesis.md     # Core hypotheses
│   └── prd.md            # Lean PRD
├── technical/
│   └── trd.md            # Minimal TRD
├── eval/
├── spec.md               # MVP execution spec
└── visionspec.yaml
```

## Post-MVP: Learn Phase

After MVP is built and deployed:

1. **Collect metrics** defined in hypothesis
2. **Analyze results** against success criteria
3. **Document learnings** in `docs/specs/{project}/learnings.md`
4. **Decide**: Pivot, Persevere, or Kill

### If Persevere

Iterate with another cycle, expanding scope:

```bash
visionspec init {project}-v2 --workflow lean-startup/product
```

### If Pivot

Start fresh with new hypothesis:

```bash
visionspec init {project}-pivot --workflow lean-startup/product
```

## Time Constraints

| Phase | Target Duration |
|-------|-----------------|
| Hypothesis | 1-2 days |
| Lean PRD | 1-2 days |
| Minimal TRD | 1 day |
| Build MVP | 2-4 weeks |
| Learn | 1-2 weeks |

**Total cycle: 4-8 weeks**

## Anti-Patterns to Avoid

- Over-specifying before validation
- Building for scale before product-market fit
- Skipping learning metrics
- Ignoring pivot signals
- Premature optimization
