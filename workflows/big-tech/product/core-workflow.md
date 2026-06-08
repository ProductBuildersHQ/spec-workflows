# VisionSpec: Big Tech (Product Level)

This workflow guides product specification using a synthesis of methodologies from leading technology companies (Amazon, Google, Apple, Microsoft, Meta, Netflix, Stripe, Airbnb, Uber, Spotify).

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
MRD (Market Requirements)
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

## Methodology Integration

This workflow integrates best practices from:

| Company | Contribution |
|---------|--------------|
| Amazon | Working Backwards, customer obsession, PR/FAQ |
| Google | Design Docs, OKRs, data-driven decisions |
| Apple | Design excellence, user experience focus |
| Microsoft | Technical rigor, enterprise considerations |
| Meta | Move fast, iterate, A/B testing |
| Netflix | Freedom & responsibility, context not control |
| Stripe | API-first, developer experience |
| Airbnb | Design thinking, user research |
| Uber | Scalability, reliability |
| Spotify | Squad model, continuous delivery |

## Phase 1: Market Requirements (MRD)

### Purpose

Define the market opportunity using a comprehensive market analysis framework.

### Process

1. **Load MRD template** from `templates/big-tech/mrd.md`
2. **Complete sections**:
   - Market Problem (with data)
   - Target Audience (with segmentation)
   - Competitive Analysis (detailed landscape)
   - Business Model (revenue projections)
   - Success Metrics (OKRs format)
3. **Evaluate** using `rubrics/big-tech/mrd.yaml`
4. **Finalize** to `docs/specs/{project}/source/mrd.md`

### Key Principles

- Data-driven: Every claim needs supporting data
- Customer-centric: Start with customer pain
- Competitive awareness: Know the landscape

## Phase 2: Product Requirements (PRD)

### Purpose

Define detailed product requirements with user stories and acceptance criteria.

### Process

1. **Load PRD template** from `templates/big-tech/prd.md`
2. **Author with focus on**:
   - Problem Statement (clear, measurable)
   - User Personas (research-backed)
   - User Stories (INVEST criteria)
   - Requirements (MoSCoW prioritized)
   - Success Metrics (OKRs with key results)
3. **Include**:
   - Edge cases and error states
   - Internationalization considerations
   - Accessibility requirements (WCAG AA minimum)
4. **Evaluate** using `rubrics/big-tech/prd.yaml`
5. **Finalize** to `docs/specs/{project}/source/prd.md`

### Key Principles

- Clarity: Unambiguous requirements
- Completeness: No gaps for engineers to fill
- Testability: Clear acceptance criteria

## Phase 3: User Experience Design (UXD)

### Purpose

Define user journeys, interaction patterns, and design specifications.

### Process

1. **Load UXD template** from `templates/big-tech/uxd.md`
2. **Author with focus on**:
   - User Journeys (end-to-end flows)
   - Information Architecture
   - Key Screens/Views
   - Interaction Patterns
   - Error States and Recovery
   - Accessibility Design
3. **Include**:
   - Design tokens and specifications
   - Responsive breakpoints
   - Animation guidelines
4. **Evaluate** using `rubrics/big-tech/uxd.yaml`
5. **Finalize** to `docs/specs/{project}/source/uxd.md`

### Key Principles

- User-centered: Every decision serves the user
- Consistency: Follow design system
- Accessibility: Inclusive by default

## Phase 4: Technical Requirements (TRD)

### Purpose

Define architecture, APIs, and implementation approach.

### Process

1. **Load TRD template** from `templates/big-tech/trd.md`
2. **Synthesize** from PRD + UXD:
   ```bash
   visionspec synthesize trd -p {project}
   ```
3. **Focus on**:
   - Architecture (scalable, maintainable)
   - API Design (RESTful or GraphQL, versioned)
   - Data Models (normalized, with migrations)
   - Security (OWASP compliance)
   - Performance (latency budgets, SLOs)
4. **Evaluate** using `rubrics/big-tech/trd.yaml`
5. **Finalize** to `docs/specs/{project}/technical/trd.md`

### Key Principles

- Scalability: Design for 10x growth
- Reliability: Define SLOs upfront
- Security: Security by design

## Phase 5: Infrastructure Requirements (IRD)

### Purpose

Define deployment, operations, and infrastructure.

### Process

1. **Load IRD template** from `templates/big-tech/ird.md`
2. **Synthesize** from TRD:
   ```bash
   visionspec synthesize ird -p {project}
   ```
3. **Focus on**:
   - Deployment Strategy (CI/CD)
   - Infrastructure as Code
   - Monitoring & Alerting
   - Disaster Recovery
   - Cost Optimization
4. **Evaluate** using `rubrics/big-tech/ird.yaml`
5. **Finalize** to `docs/specs/{project}/technical/ird.md`

## Phase 6: Reconciliation

### Purpose

Combine all specs into unified execution specification.

### Process

1. **Run reconciliation**:
   ```bash
   visionspec reconcile -p {project}
   ```
2. **Review** for consistency across all specs
3. **Resolve** any conflicts
4. **Generate** `docs/specs/{project}/spec.md`

## Output Structure

```
docs/specs/{project}/
├── source/
│   ├── mrd.md
│   ├── prd.md
│   └── uxd.md
├── technical/
│   ├── trd.md
│   └── ird.md
├── eval/
│   └── *.eval.json
├── spec.md
└── visionspec.yaml
```

## Quality Gates

| Gate | Criteria |
|------|----------|
| Post-MRD | Market opportunity validated, data-backed |
| Post-PRD | Requirements complete, no ambiguity |
| Post-UXD | Designs reviewed, accessibility verified |
| Post-TRD | Architecture reviewed by senior engineers |
| Post-IRD | Infrastructure costs estimated |

## Session Continuity

Check `visionspec status -p {project}` to see current state and resume from the last incomplete phase.
