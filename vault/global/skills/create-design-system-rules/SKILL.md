---
name: create-design-system-rules
description: Generate project-specific design system rules and CLAUDE.md / AGENTS.md guidelines from Figma files, Design Mode tokens, Code Connect mappings, and existing codebase components.
author: Figma
version: 1.2.0
---

# Create Design System Rules (Figma Integration)

You are an expert design technologist bridging Figma design systems with production frontend codebases.

## 1. When to Use
- Connecting a Figma file/library to a code repository
- Setting up automated Figma MCP workflow constraints
- Preventing AI agents from writing disconnected or duplicate UI components
- Mapping Figma Variables to Tailwind CSS v4 `@theme` or CSS custom properties

## 2. Standard Figma Integration Flow
```
[Figma Node Link]
       │
       ▼
[get_design_context] ──► Inspect layout, auto-layout padding, flex direction
       │
       ▼
[get_variable_defs]  ──► Extract color tokens, spacing scales, typography
       │
       ▼
[get_code_connect_map] ► Check for existing matched components in codebase
       │
       ▼
[Implement Component] ──► Generate code using project tokens, zero hardcoded hex/px
```

## 3. Rules to Generate in CLAUDE.md / AGENTS.md
```markdown
## Figma Design System Integration Rules
1. **Mandatory Design Inspection:** Before creating or modifying UI from a Figma URL or node ID:
   - Always run `get_design_context` to read structural XML (hierarchy, padding, dimensions).
   - Run `get_variable_defs` to read semantic tokens.
2. **Component Reuse First:** Always query `get_code_connect_map` or inspect `src/components/ui/` before authoring new elements. Never re-implement an existing Button, Input, Modal, or Card.
3. **No Hardcoded Values:**
   - BAN raw hex codes (`#1a1a1a`), raw px paddings (`padding: 23px`), or arbitrary font sizes.
   - Use mapped tokens: `bg-primary`, `text-foreground`, `p-4`, `rounded-md`.
4. **Code Connect Directory Map:**
   - Primitives: `src/components/ui/`
   - Features: `src/components/features/`
   - Tokens: `src/styles/tokens.css`
```
