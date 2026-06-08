# OpportunitySpec Authoring Guide

This guide helps you complete the 12-box OpportunitySpec framework for feature evaluation.

## Purpose

OpportunitySpec combines Jeff Patton's Opportunity Canvas (discovery) with Marty Cagan's Opportunity Assessment (business case) into a unified framework for evaluating feature opportunities.

## When to Use

Use OpportunitySpec when:

- Evaluating a new feature opportunity
- Assessing an enhancement or capability
- Need to decide go/no-go before investing in full PRD

Do NOT use for:

- New products (use MRD instead)
- Bug fixes
- Technical debt

## The 12-Box Framework

### Row 1: Discovery

#### Box 1: Users & Problem

**Goal:** Identify WHO has the problem and WHAT it is.

**Questions to answer:**

- Who specifically experiences this problem?
- How do we know they have this problem?
- How often do they experience it?
- How severe is it?

**Template:**

```markdown
**Target Users:**
- Segment: {description}
- Estimated count: {number}

**Problem Statement:**
{One clear statement of the problem}

**Evidence:**
- {Evidence 1 - source}
- {Evidence 2 - source}

**Frequency:** {Daily/Weekly/Monthly/Rarely}
**Severity:** {Low/Medium/High/Critical}
```

**Tips:**

- Be specific about user segments
- Quantify where possible
- Cite sources for evidence

#### Box 2: Current Solutions

**Goal:** Understand how users solve this today.

**Questions to answer:**

- What do users do today?
- What tools/workarounds do they use?
- What do they like/dislike about current solutions?
- What would make them switch?

**Template:**

| Solution | Adoption % | Strengths | Weaknesses |
|----------|------------|-----------|------------|
| {Solution 1} | {%} | {strengths} | {weaknesses} |
| Do nothing | {%} | Low effort | Problem persists |

#### Box 3: Solution Ideas

**Goal:** Define what we might build.

**Questions to answer:**

- What's our proposed approach?
- What alternatives did we consider?
- Why this approach?

**Template:**

```markdown
**Proposed Solution:**
{High-level description}

**Key Capabilities:**
1. {Capability 1}
2. {Capability 2}

**Alternatives Considered:**
| Approach | Pros | Cons | Why Not |
|----------|------|------|---------|
```

### Row 2: Value

#### Box 4: User Value

**Goal:** Articulate the benefit to users.

**Questions to answer:**

- What can users do that they couldn't before?
- How much time/effort does this save?
- How will we measure user value?

**Template:**

```markdown
**Value Statement:**
Users will be able to {action} which will {benefit}.

**Before:** {Current state}
**After:** {Future state}

**Measurement:**
- Metric: {metric}
- Method: {how measured}
```

#### Box 5: Business Value

**Goal:** Quantify business impact.

**Questions to answer:**

- How does this generate revenue?
- How does this reduce costs?
- What's the estimated impact?

**Template:**

```markdown
**Revenue Impact:**
- Type: {New revenue / Retention / Upsell}
- Estimate: {$X over Y period}
- Assumptions: {key assumptions}

**Cost Impact:**
- Type: {Cost reduction / Efficiency}
- Estimate: {$X over Y period}
```

**Tips:**

- Even rough estimates are valuable
- State your assumptions clearly
- Include timeline

#### Box 6: Competitive Edge

**Goal:** Explain why we're positioned to win.

**Questions to answer:**

- What advantages do we have?
- Can competitors copy this?
- What's our defensibility?

**Template:**

| Advantage | Description | Defensibility |
|-----------|-------------|---------------|
| {Advantage 1} | {description} | {Low/Medium/High} |

### Row 3: Market

#### Box 7: Market & Timing

**Goal:** Define the market and explain timing.

**Questions to answer:**

- What's the market size?
- Why is NOW the right time?
- What happens if we wait?

**Template:**

```markdown
**Market Size:**
- TAM: {size} - {description}
- SAM: {size} - {description}
- SOM: {size} - {description}

**Why Now:**
- {Reason 1}
- {Reason 2}

**Cost of Delay:**
{What we lose by waiting}
```

#### Box 8: Go-to-Market

**Goal:** Define how we'll reach users.

**Questions to answer:**

- How will users discover this?
- What's our adoption strategy?
- How will we price this?

**Template:**

| Channel | Strategy | Expected Impact |
|---------|----------|-----------------|
| {Channel 1} | {strategy} | {impact} |

#### Box 9: Success Metrics

**Goal:** Define how we'll measure success.

**Questions to answer:**

- What metrics indicate success?
- What are our targets?
- When will we evaluate?

**Template:**

| Metric | Current | Target | Timeline | Type |
|--------|---------|--------|----------|------|
| {metric} | {value} | {target} | {when} | Leading/Lagging |

### Row 4: Validation

#### Box 10: Critical Requirements

**Goal:** Identify what MUST be true.

**Questions to answer:**

- What technical capabilities do we need?
- What resources are required?
- What dependencies exist?

**Template:**

| Requirement | Status | Validation Method |
|-------------|--------|-------------------|
| {requirement} | Validated/Assumed/Unknown | {how to validate} |

#### Box 11: Risks & Assumptions

**Goal:** Surface what could go wrong.

**Questions to answer:**

- What are we assuming?
- What could derail us?
- How will we mitigate risks?

**Template:**

**Assumptions:**

| Assumption | Confidence | Validation Plan |
|------------|------------|-----------------|
| {assumption} | Low/Medium/High | {plan} |

**Risks:**

| Risk | Likelihood | Impact | Mitigation |
|------|------------|--------|------------|
| {risk} | L/M/H | L/M/H | {mitigation} |

#### Box 12: Recommendation

**Goal:** Make a clear decision.

**Options:**

- **Go:** Proceed to PRD
- **No-Go:** Do not pursue (document learnings)
- **Conditional:** Proceed if specific conditions are met

**Template:**

```markdown
**Decision:** Go / No-Go / Conditional

**Rationale:**
{Why this decision based on the analysis}

**If Conditional, Conditions Are:**
1. {Condition 1}
2. {Condition 2}

**Next Steps:**
1. {Next step}
2. {Next step}
```

## Time Investment

| Box Category | Target Time |
|--------------|-------------|
| Row 1: Discovery | 1-2 hours |
| Row 2: Value | 1-2 hours |
| Row 3: Market | 1-2 hours |
| Row 4: Validation | 1 hour |
| **Total** | **4-7 hours** |

## Review Checklist

- [ ] All 12 boxes completed substantively
- [ ] Evidence cited for key claims
- [ ] Business value quantified (even if estimated)
- [ ] Risks and assumptions identified
- [ ] Clear recommendation in Box 12
- [ ] Next steps defined

## Evaluation

Your OpportunitySpec will be evaluated using `rubrics/*/opportunity-spec.yaml` on:

- Discovery Clarity (20%)
- Value Proposition (25%)
- Market & Timing (20%)
- Validation Readiness (20%)
- Document Quality (15%)

Target score: ≥ 7.0 with no critical or high findings.
