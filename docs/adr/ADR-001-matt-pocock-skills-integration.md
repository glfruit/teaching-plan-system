# ADR-001: Integrate Matt Pocock Skills System

## Status

Accepted

## Context

The teaching-plan-system project uses an AI-assisted development workflow with an existing skill ecosystem comprising:

- **150+ ECC skills** in `~/.claude/skills/`, including `security-review`, `docker-patterns`, `tdd-workflow`, `frontend-patterns`, and `springboot-patterns`.
- **16 OpenCode superpowers** in `~/.config/opencode/skills/`, including `brainstorming`, `test-driven-development`, `executing-plans`, and `finishing-a-development-branch`.

These skills cover broad domains and follow a comprehensive, encyclopedic approach. However, AI coding assistants still fail in four predictable ways when working on this Vue 3 + TypeScript + Tailwind CSS project:

1. **Stub filling**: AI generates placeholder implementations (e.g., empty function bodies, `// TODO` comments) instead of real code, leaving the developer to finish the work.
2. **Wrong abstractions**: AI creates premature abstractions, over-engineering simple features with unnecessary layers of indirection that complicate the codebase.
3. **Yak shaving**: AI gets lost in tangential concerns (e.g., optimizing build config when asked to fix a UI bug), burning context tokens on irrelevant work.
4. **Giving up**: AI encounters a complex bug or architectural challenge and surrenders, suggesting the user "research this further" rather than solving the problem.

Matt Pocock's skills system addresses these failure modes directly. His skills are small, composable, and focused on specific behavioral changes rather than broad domain knowledge. Each skill targets a single discipline (TDD, debugging, code review, architecture) and provides concrete, actionable workflows that prevent the four failure modes above.

## Decision

We will integrate Matt Pocock's skills system into the teaching-plan-system project as a supplementary layer to the existing ECC and OpenCode skill ecosystems.

### Selected Skills

From the 23 available skills in the [mattpocock/skills](https://github.com/mattpocock/skills) repository, we selected the following 6 based on their relevance to our Vue 3 + TypeScript + Tailwind CSS frontend work:

| Skill | Purpose | Maps to Failure Mode |
|-------|---------|---------------------|
| `mattpocock-tdd` | Enforces real implementation via red-green-refactor, bans stub filling | Stub filling |
| `mattpocock-diagnose` | Systematic debugging workflow that maintains focus on the root cause | Yak shaving |
| `mattpocock-architecture` | Guides design decisions with deep module principles | Wrong abstractions |
| `mattpocock-grill-me` | Interactive code review that prevents surrender on complex issues | Giving up |
| `mattpocock-grill-with-docs` | Documentation-driven review for API and component contracts | Giving up |
| `mattpocock-zoom-out` | Forces big-picture thinking before diving into implementation | Wrong abstractions |

### Selection Criteria

1. **Relevance to frontend work**: All 6 skills are applicable to Vue 3, TypeScript, and Tailwind CSS development. They do not assume a backend or framework-specific context.
2. **Composability**: Each skill is independent and can be invoked in isolation. They do not depend on each other, allowing selective use based on the task at hand.
3. **Small size**: Matt Pocock skills are intentionally concise (typically 50-150 lines), making them fast to load and easy to understand. This contrasts with ECC skills, which often exceed 500 lines.
4. **Behavioral focus**: Unlike domain skills (e.g., "how to use Docker"), these skills target *how* the AI behaves (e.g., "don't give up", "test behavior not implementation").

### Installation Method

We use a manual installation approach:

```bash
git clone https://github.com/mattpocock/skills.git /tmp/mattpocock-skills
cp -r /tmp/mattpocock-skills/skills/* ~/.claude/skills/
```

We chose `git clone + cp` over `npx skills@latest add` because:
- The `npx` installer requires an interactive terminal for skill selection, which is unavailable in non-interactive AI environments.
- Manual copying gives us precise control over which skills are installed and where they reside.
- It allows version pinning by checking out a specific commit before copying.

### Coexistence Strategy

Matt Pocock skills **supplement** rather than replace existing skills:

- **ECC skills** remain the primary source for domain knowledge (e.g., `docker-patterns`, `postgres-patterns`, `security-review`).
- **OpenCode superpowers** remain the primary workflow orchestration layer (e.g., `brainstorming` before feature work, `executing-plans` for multi-step tasks).
- **Matt Pocock skills** fill the behavioral gaps: when ECC skills say *what* to do, Matt Pocock skills ensure the AI actually does it correctly (no stubs, no wrong abstractions, no yak shaving, no giving up).

The invocation priority is:
1. OpenCode superpowers for workflow entry points (e.g., `/superpowers/test-driven-development`).
2. Matt Pocock skills for behavioral guardrails during implementation (e.g., `mattpocock-tdd` after planning).
3. ECC skills for domain-specific knowledge (e.g., `docker-patterns` when writing `Dockerfile`).

## Consequences

### Positive

- **Better TDD discipline**: `mattpocock-tdd` enforces vertical slicing (one test → one implementation → repeat) and bans horizontal slicing (writing all tests first). This produces tests that describe behavior rather than implementation shape.
- **Systematic debugging**: `mattpocock-diagnose` provides a structured root-cause analysis workflow, preventing the AI from wandering into irrelevant optimizations when asked to fix bugs.
- **Improved code review quality**: `mattpocock-grill-me` and `mattpocock-grill-with-docs` force the AI to review its own code critically rather than declaring victory prematurely.
- **Better architecture decisions**: `mattpocock-architecture` and `mattpocock-zoom-out` reduce premature abstraction by requiring deep module thinking before implementation.
- **Small skill footprint**: At ~100 lines each, Matt Pocock skills add minimal context overhead compared to 500+ line ECC skills.

### Negative

- **Additional skill maintenance**: We now maintain three skill ecosystems (ECC, OpenCode, Matt Pocock) instead of two. Updates to any ecosystem require manual syncing.
- **Potential overlap**: Some Matt Pocock skills overlap with existing ECC skills. For example, `mattpocock-tdd` and ECC's `tdd-workflow` both cover test-driven development, which may cause conflicting guidance if both are loaded.
- **Manual installation overhead**: Without `npx skills@latest add`, installing updates requires re-cloning and copying, which is more error-prone than a package manager workflow.
- **Narrow scope**: Matt Pocock skills are frontend-agnostic. They do not provide Vue 3, TipTap, or Elysia.js specific knowledge, which still requires ECC skills.

### Future Work

- **Extract project-specific patterns**: As we develop more features for the teaching-plan-system, we should extract recurring patterns (e.g., "how to add a TipTap custom node", "how to add an Elysia.js route") into custom skills for reuse in new projects.
- **Automate installation**: Investigate whether `npx skills@latest add` can be scripted non-interactively, or create a custom install script that clones and copies specific skills by name.
- **Monitor overlap**: Track conflicts between Matt Pocock skills and ECC skills. If `mattpocock-tdd` proves more effective than `tdd-workflow`, consider deprecating the ECC variant.

## References

- [Matt Pocock Skills Repository](https://github.com/mattpocock/skills)
- [Project Context](./CONTEXT.md)
- [AI Agent Development Guide](./AGENTS.md)
- [Michael Nygard: Documenting Architecture Decisions](https://cognitect.com/blog/2011/11/15/documenting-architecture-decisions)

---

*Decision Date: 2026-04-30*
*Decision Author: OpenClaw AI Agent Team*
