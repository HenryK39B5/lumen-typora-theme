# Repository Working Agreement

## Visual Acceptance Gate

- Changes to Typora UI, theme rendering, or PDF export must remain uncommitted until the user verifies them in Typora and explicitly approves committing.
- Passing static checks means only that the change is ready for manual visual review. It does not prove that the visual issue is fixed.
- After implementation, report the changed files, verification evidence, and exact manual checks. Keep the working-tree diff available for further iteration.
- If manual review finds a problem, continue from the uncommitted diff and rerun verification. Do not create a checkpoint or WIP commit unless the user explicitly asks for one.
- Create a commit only after the user says the result meets expectations or directly requests a commit.
- Do not amend, squash, rebase, or otherwise rewrite existing commits without separate user approval.
