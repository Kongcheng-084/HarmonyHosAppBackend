---
name: update-memory-sync
description: 用户要求更新记忆时，同时同步修改 CLAUDE.md 和 .claude/memory/ 两个文件
metadata:
  type: feedback
---

**规则**: 当用户说"更新记忆"/"更新记忆到 CLAUDE.md"/"更新到记忆"时，同时修改 `CLAUDE.md`（项目根目录）和 `.claude/memory/` 下的对应记忆文件，保持内容同步。

**Why**: 用户希望两个记忆源保持一致，CLAUDE.md 用于公开的项目上下文，memory 用于持久化个人工作记忆。

**How to apply**: 任何涉及"更新记忆"的操作，先写/改 `.claude/memory/project_overview.md`（或其他记忆文件），再同步更新根目录的 `CLAUDE.md`。
