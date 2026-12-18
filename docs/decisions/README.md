# Decisions

One record per decision about this community version: what was decided, why, what was set aside,
and when to look again. Read a decision's record before changing what it covers.

## Writing a record

- Name the file `NNNN-subject.md`, numbered in order, and title it `# NNNN: Name`.
- Give it these fields, in this order:
  - **Decision:** what was decided, in plain words.
  - **Decided:** who decided it and when, such as "the project owner, 2026-12-17". A design that
    the owner hasn't answered yet says "proposed, waiting on the project owner", and nothing
    builds on it until the owner answers.
  - **Built:** `yes`, `not yet`, or `partly`, with what's left.
  - **Why:** the reasons, linking the research they rest on.
  - **Options set aside:** each option weighed, and why it lost.
  - **Look again if:** what would reopen it.
- Mark evidence the way [the research](../research/README.md) does: what was checked, how, and
  when.
- To change a decision, edit its record and say what changed in the commit message. Start a new
  record only for a new subject.

## Records

| Record | Subject |
| --- | --- |
| [0001](0001-a-repository-of-its-own.md) | A repository of its own, apart from the owner's fork of the official project |
| [0002](0002-main-and-the-tags.md) | `main` for the work, the locked tag `v1.25.2` for the official base, a tag per release |
| [0003](0003-license.md) | GPLv3 with the official project's additional permissions, keeping the MIT notice |
| [0004](0004-what-gets-ported.md) | Fixes ported one commit at a time and judged by game 1.63, and what's left out |
| [0005](0005-libraries.md) | Each library pinned to its newest release without a bug in the way; ImGui stays at 1.88 |
| [0006](0006-the-community-sdk.md) | RED4ext.SDK from a community branch for game 1.63 |
| [0007](0007-source-only-for-now.md) | Source only for now: no built releases and no GitHub build until TiltedCore allows it |
