# Organization Constraints

This document defines constraints that apply to all specs created using this extension.

## Purpose

These constraints ensure that all specifications meet organizational standards and policies. The AI assistant should enforce these constraints during authoring and evaluation.

## General Constraints

### GC-01: Language and Tone

**Constraint:** All specs must use clear, professional language accessible to non-technical stakeholders.

**Verification:**

- No unexplained jargon or acronyms
- Executive summary readable by any stakeholder
- Technical details in appropriate sections only

### GC-02: Evidence-Based Claims

**Constraint:** All market claims and projections must cite sources.

**Verification:**

- Market size claims include source
- Competitor information is dated
- Customer quotes are attributed (or marked as composite)

### GC-03: Metrics Definition

**Constraint:** All success metrics must be measurable and have defined measurement methods.

**Verification:**

- Each metric has a measurement method
- Baseline values are provided or planned
- Targets are specific and time-bound

## Security Constraints

### SC-01: Data Classification

**Constraint:** All specs involving data must classify data types.

**Verification:**

- Data types are listed
- Classification (public, internal, confidential, restricted) is assigned
- Handling requirements are noted

### SC-02: Authentication Requirements

**Constraint:** All user-facing features must specify authentication requirements.

**Verification:**

- Authentication method specified
- Authorization model described
- Session handling addressed

### SC-03: Security Review Trigger

**Constraint:** PRDs with security implications must trigger security review.

**Triggers:**

- Handles PII or sensitive data
- External API integrations
- Authentication/authorization changes
- New attack surface

## Compliance Constraints

### CC-01: Privacy Considerations

**Constraint:** All specs must address privacy implications.

**Verification:**

- Data collection is justified
- Retention periods are specified
- User consent mechanisms described (if applicable)

### CC-02: Accessibility Requirements

**Constraint:** All user-facing features must meet accessibility standards.

**Verification:**

- WCAG level specified (minimum AA)
- Key accessibility considerations noted
- Testing approach described

## Process Constraints

### PC-01: Stakeholder Sign-off

**Constraint:** The following stakeholders must review and approve before proceeding:

| Spec Type | Required Reviewers |
|-----------|-------------------|
| MRD | Product Lead, Business Lead |
| Narrative | Executive Sponsor, Product Lead |
| PRD | Engineering Lead, Design Lead |
| TRD | Security, Architecture |

### PC-02: Documentation Completeness

**Constraint:** All template sections must be completed or explicitly marked N/A with rationale.

**Verification:**

- No empty sections without explanation
- N/A sections include brief rationale
- Open questions are tracked

## How Constraints Are Applied

1. **During Authoring:** AI assistant reminds authors of relevant constraints
2. **During Evaluation:** Rubric includes constraint compliance checks
3. **During Reconciliation:** Conflicts with constraints are flagged

## Updating Constraints

To update these constraints:

1. Propose changes via PR to the extension repository
2. Get approval from extension maintainers
3. Update version in config.yaml
4. Communicate changes to teams

## Exceptions

Exceptions to constraints require:

1. Written justification
2. Approval from constraint owner
3. Documentation in the spec's appendix
