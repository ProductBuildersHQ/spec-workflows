# Session Continuity

This document describes how to maintain continuity across sessions and handle interruptions.

## Context Preservation

### Project State

The project state is preserved in:

1. **visionspec.yaml** - Project configuration and spec status
2. **Draft files** - In-progress spec content
3. **Eval files** - Evaluation history

### Resuming a Session

When starting a new session:

1. **Check project status**:
   ```bash
   visionspec status -p {project}
   ```

2. **Review output** to understand:
   - Which phase is current
   - Which specs are complete
   - Which specs are in progress
   - Any blocking issues

3. **Load context**:
   - Read completed specs for reference
   - Load any draft files
   - Review recent evaluations

### State File Structure

```
docs/specs/{project}/
├── visionspec.yaml              # Project state
├── source/
│   ├── mrd.md                   # Completed
│   ├── prd.draft.md             # In progress
│   └── prd.draft.json           # Draft metadata
├── eval/
│   ├── mrd.eval.json            # Evaluation history
│   └── prd.eval.json            # May have multiple evals
```

## Handling Interruptions

### Mid-Authoring Interruption

If interrupted while authoring a spec:

1. **Save progress** - Content is in `{type}.draft.md`
2. **On resume**:
   ```
   "Using VisionSpec, continue working on the PRD for {project}"
   ```
3. **Load draft** and continue from where you left off

### Mid-Evaluation Interruption

If interrupted during evaluation:

1. **Re-run evaluation**:
   ```bash
   visionspec eval {type} -p {project}
   ```
2. **Review findings**
3. **Continue iteration**

### Mid-Synthesis Interruption

If interrupted during synthesis:

1. **Re-run synthesis**:
   ```bash
   visionspec synthesize {type} -p {project}
   ```
2. **Review generated content**
3. **Continue refinement**

## Multi-Session Workflows

### Long-Running Projects

For projects spanning multiple sessions:

1. **End each session** with status check
2. **Document** current phase and next steps
3. **Start next session** with status review

### Handoff Between Users

When handing off to another user:

1. **Update project status**:
   ```bash
   visionspec status -p {project} --format markdown > STATUS.md
   ```
2. **Share STATUS.md** with incoming user
3. **Incoming user reviews** before continuing

## Recovery Procedures

### Corrupted Draft

If a draft file is corrupted:

1. **Check git history** for previous version
2. **Restore from backup** if available
3. **Restart authoring** from template if necessary

### Missing Evaluation

If evaluation file is missing:

1. **Re-run evaluation**:
   ```bash
   visionspec eval {type} -p {project}
   ```
2. **Results regenerated** from current spec content

### Inconsistent State

If project state seems inconsistent:

1. **Run lint**:
   ```bash
   visionspec lint -p {project}
   ```
2. **Review findings**
3. **Address inconsistencies**
4. **Re-run status**

## Best Practices

### 1. Frequent Saves

- Save drafts regularly during authoring
- Use `visionspec status` to verify state

### 2. Clear Stopping Points

- Complete a logical phase before stopping
- Document next steps in session notes

### 3. Evaluation Checkpoints

- Evaluate drafts before major transitions
- Address critical findings before proceeding

### 4. Version Control

- Commit completed specs to git
- Use meaningful commit messages
- Tag major milestones

## Session Start Template

When resuming, use this pattern:

```
"Using VisionSpec, let's continue work on {project}.

Current status:
- [Review visionspec status output]

Last session we:
- [What was accomplished]

This session let's:
- [What to work on next]"
```

This provides context for the AI assistant to continue effectively.
