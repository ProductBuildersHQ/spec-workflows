# PRD Authoring Guide

This guide helps you author high-quality Product Requirements Documents.

## Purpose

A PRD defines WHAT we're building and WHY, without specifying HOW (that's the TRD's job).

## Before You Start

Ensure you have:

- [ ] Approved MRD or OpportunitySpec
- [ ] Access to user research or customer feedback
- [ ] Understanding of technical constraints (high-level)
- [ ] Stakeholder alignment on scope

## Section-by-Section Guidance

### Problem Statement

**Goal:** Make readers feel the user's pain.

**Questions to answer:**

- What problem are users facing?
- How severe is this problem?
- What's the cost of not solving it?

**Good example:**

> Users spend an average of 45 minutes per day manually reconciling data between System A and System B. This error-prone process leads to 12% of reports containing incorrect data, resulting in an estimated $2M in annual rework costs.

**Bad example:**

> Users need a better way to sync data.

### User Personas

**Goal:** Make abstract "users" concrete.

**For each persona, define:**

1. **Name and role** - Give them a name
2. **Goals** - What are they trying to accomplish?
3. **Pain points** - What frustrates them?
4. **Context** - When/where do they work?
5. **Quote** - A representative statement

**Template:**

```markdown
### {Name}, {Role}

**Goals:**
- {Goal 1}
- {Goal 2}

**Pain Points:**
- {Pain 1}
- {Pain 2}

**Context:** {When and where they work}

**Quote:** "{Something they might say}"
```

### User Stories

**Goal:** Capture requirements from user perspective.

**INVEST criteria:**

- **I**ndependent - Can be delivered separately
- **N**egotiable - Details can be discussed
- **V**aluable - Delivers user value
- **E**stimable - Can be sized
- **S**mall - Fits in a sprint
- **T**estable - Has clear acceptance criteria

**Format:**

```markdown
As a {persona}
I want to {action}
So that {benefit}

**Acceptance Criteria:**
- [ ] Given {context}, when {action}, then {outcome}
- [ ] Given {context}, when {action}, then {outcome}
```

**Good example:**

```markdown
As a Finance Manager
I want to see a real-time dashboard of outstanding invoices
So that I can prioritize collection calls

**Acceptance Criteria:**
- [ ] Given I'm logged in, when I navigate to the dashboard, then I see invoices sorted by days overdue
- [ ] Given invoices exist, when I click an invoice, then I see customer contact details
- [ ] Given no invoices exist, when I view the dashboard, then I see "No outstanding invoices"
```

### Functional Requirements

**Goal:** Specify what the system must do.

**Categorize by priority:**

- **P0 (Must Have):** Launch blocker if missing
- **P1 (Should Have):** Important but can launch without
- **P2 (Nice to Have):** Valuable if time permits

**Format:**

| ID | Requirement | Priority | Notes |
|----|-------------|----------|-------|
| FR-1 | System shall... | P0 | |
| FR-2 | System shall... | P1 | |

**Tips:**

- Use "shall" for requirements, "should" for recommendations
- Be specific and measurable
- Include one requirement per row

### Non-Functional Requirements

**Goal:** Specify quality attributes.

**Categories to consider:**

- **Performance:** Response times, throughput
- **Scalability:** Users, data volume
- **Security:** Authentication, authorization, data protection
- **Reliability:** Uptime, error rates
- **Accessibility:** WCAG level
- **Compliance:** Regulations, standards

**Format:**

| Category | Requirement | Target | Measurement |
|----------|-------------|--------|-------------|
| Performance | Page load time | < 2s (p95) | Synthetic monitoring |

### Success Metrics

**Goal:** Define how we'll know if this succeeds.

**Types of metrics:**

- **Adoption:** Are users using it?
- **Engagement:** How much are they using it?
- **Satisfaction:** Do they like it?
- **Business impact:** Is it moving business metrics?

**Format:**

| Metric | Current | Target | Timeline |
|--------|---------|--------|----------|
| {metric} | {baseline or N/A} | {target} | {when} |

### Out of Scope

**Goal:** Prevent scope creep by being explicit.

**Include:**

- Features explicitly NOT in this release
- Use cases we're NOT supporting
- Platforms/devices we're NOT targeting

**Format:**

> The following are explicitly out of scope for this release:
>
> - {Item 1}: {Why not now}
> - {Item 2}: {Why not now}

## Common Pitfalls

### Too Vague

❌ "The system should be fast"
✅ "Page load time should be < 2 seconds at p95"

### Too Prescriptive

❌ "Use a Redis cache with 5-minute TTL"
✅ "Frequently accessed data should load within 100ms"

### Missing Edge Cases

❌ "Users can upload files"
✅ "Users can upload files up to 50MB. Files over 50MB show an error message. Supported formats: PDF, DOCX, XLSX."

### No Acceptance Criteria

❌ "As a user, I want to search"
✅ "As a user, I want to search... Given I enter 'foo', when I click search, then I see results containing 'foo' within 2 seconds"

## Review Checklist

Before finalizing, verify:

- [ ] Problem statement is clear and compelling
- [ ] All user stories have acceptance criteria
- [ ] Requirements are prioritized (P0/P1/P2)
- [ ] NFRs have specific, measurable targets
- [ ] Success metrics are defined with baselines and targets
- [ ] Out of scope is explicit
- [ ] No technical implementation details (save for TRD)
- [ ] Reviewed with stakeholders

## Evaluation

Your PRD will be evaluated using `rubrics/*/prd.yaml` on:

- Problem Definition (20%)
- User Stories (25%)
- Requirements Completeness (25%)
- Success Metrics (15%)
- Document Quality (15%)

Target score: ≥ 7.0 with no critical or high findings.
