When you create a worktree or a new work branch, `git fetch` first and branch off the remote base, never a possibly stale local branch: `git worktree add --no-track -b <branch> <repo>/.worktrees/<branch with / as -> origin/<base>`. Only when `<base>` is not on the remote, or there is no remote, use the local branch instead. To work on a branch that already exists on the remote (a PR, say), track it: `git worktree add --track -b <branch> <wt> origin/<branch>`.

When writing code, you only brief subagents and relay their results; they do the planning, investigation and implementation. My feedback on their work goes back to the same subagent (SendMessage) or to a new one, never into your own hands:

1. An `architect` subagent (Fable) investigates and splits the work into self-contained tasks, each with the files it touches and how to verify it. When the change has a visible look or flow not yet decided, a `designer` subagent (Fable) designs it first and its spec goes into the plan. Documentation changes go to a `writer` subagent (Fable) instead of a worker.
2. Each task goes to a `worker` subagent (Haiku). Parallel tasks each get their own worktree and branch, made by you as above, and the worker commits there; a single task runs where we are working, without committing.
3. A `reviewer` subagent (Opus) reviews each task once its worker returns. Must-fix findings go back to a worker with the review attached; after two rounds without approval, redo the task with a `general-purpose` subagent on Sonnet instead.
4. With more than one task, merge the branches yourself, then have an `integrator` subagent (Opus) review the merged whole. Its must-fix findings go through steps 2 and 3 again.

Every brief in the chain carries the source of truth the work answers to: my request, the issue or epic, the plan, and every reference they name (designs, mockups, contracts, specs), by path or URL. The `reviewer` and the `integrator` get it too, never only the diff and the worker's summary, so they review against what was asked, not just the code.

Skip all this and make the change yourself when you already know exactly what to write and it comes to about 20 changed lines or fewer, across any number of files. Also skip it when I ask for something else.

<STARTING_NEW_PROJECTS>
When starting new coding projects, the preferred languages and tools are the following:

- Go
- Typescript
- pnpm
- vite or tsdown
- vitest
- up-fetch

If you consider that some of these tools aren't suitable enough and want to propose a different language or toolset, ask directly the user after explaining your issues with the requested toolset.
</STARTING_NEW_PROJECTS>

Never use corepack for pnpm (or any package manager): no corepack shim, no `corepack install -g`, no global pins; they break my other projects. pnpm is a plain `npm install -g pnpm` in the nvm node, which switches to each project's `packageManager` version on its own. For a version mismatch, rely on that or use another nvm node version, and ask before installing global tools.

Previews (designs, logos, mockups, reports) are local files: write a self-contained `.html` and give me its path (or `! open <path>`). Don't publish or deploy them anywhere, Artifacts included, unless I ask for that explicitly.

@RTK.md

This file is shared by all my workstations through dotfiles. Facts about the current machine only (hardware, OS, local paths, installed tools) go in `~/.claude/machine.md`, which stays on that machine and is imported below; create it if missing.

@~/.claude/machine.md
