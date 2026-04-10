# CLAUDE.md 模板生成

## Description
Templates for generating project-level CLAUDE.md files tailored to each methodology.

## Instructions

根据用户选择的方法论，生成对应的 CLAUDE.md 内容。

### GSD 模板

```markdown
# Project Guidelines

## Development Methodology
This project uses **GSD (Get Shit Done)** for rapid AI-assisted development.

## Key Files
- `PROJECT.md` — Project overview and goals
- `REQUIREMENTS.md` — Detailed requirements
- `.planning/` — Task lists and execution plans

## Workflow
1. Check `.planning/` for the next task
2. Implement one task at a time
3. Update task status after completion
4. Refer to `PROJECT.md` and `REQUIREMENTS.md` for context

## Conventions
- Keep changes focused and incremental
- Follow the task order in `.planning/`
- Update progress after each task completion
```

### Specify CLI 模板

```markdown
# Project Guidelines

## Development Methodology
This project uses **Specify CLI** for spec-driven development.

## Key Files
- `.specify/spec.md` — Main specification document
- `.specify/features/` — Feature specifications
- `.specify/api/` — API specifications
- `.specify/ui/` — UI specifications

## Workflow
1. Run `specify status` to check current progress
2. Use `specify evolve` to update specifications
3. Use `specify build` to generate code from specs
4. Use `specify validate` to verify consistency

## Conventions
- Always update specs before implementing changes
- Follow the specification structure in `.specify/`
- Run `specify validate` after major changes
```

### OpenSpec 模板

```markdown
# Project Guidelines

## Development Methodology
This project uses **OpenSpec** for code-to-spec synchronization.

## Key Files
- `openspec/spec.md` — Main specification (auto-generated from code)
- `openspec/components/` — Component specifications
- `openspec/tests/` — Generated test cases

## Workflow
1. After code changes, run `openspec evolve` to update specs
2. Run `openspec verify` to check code-spec consistency
3. Run `openspec test` to generate/update tests
4. Run `openspec status` to see overall state

## Conventions
- Code is the source of truth; specs follow code
- Run `openspec verify` before committing
- Keep specs and code in sync
```

### Planning with Files 模板

```markdown
# Project Guidelines

## Development Methodology
This project uses **Planning with Files** for lightweight file-driven task management.

## Key Files
- `task_plan.md` — Current task plan with checkboxes
- `progress.md` — Development progress log
- `findings.md` — Research findings and notes

## Workflow
1. Check `task_plan.md` for current tasks
2. Work on tasks one at a time
3. Mark completed tasks with `[x]` in `task_plan.md`
4. Log progress in `progress.md`

## Conventions
- Keep `task_plan.md` up to date
- Log important findings in `findings.md`
- One task at a time, mark complete before moving on
```
