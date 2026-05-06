# v1.0-rc2 Performance Optimization - Learnings & Decisions

## Project Context
- Vue 3 + TipTap editor performance optimization
- Working directory: /Users/glfruit/projects/teaching-plan-system
- Current branch: main (ahead 21 commits)

## Existing Modifications (Uncommitted)
- TipTapEditor.vue: Removed `emit('update:modelValue', editor.getHTML())` — partial Task 2.1 work
- EditorView.vue: Added `diffFormFields()`, `applyFormDelta()`, incremental draft support — partial Task 2.3 work
- These changes are IN PROGRESS and need completion

## Key Technical Decisions
- Single source of truth: JSON (modelJson), HTML generated on-demand
- Incremental drafts: Store delta (changed fields only) to reduce localStorage size
- Lazy mounting: v-if + keep-alive for non-active editor tabs
- requestIdleCallback for draft persistence to avoid blocking main thread

## Patterns to Follow
- Use existing Vue 3 composition API patterns (<script setup>)
- No new npm dependencies
- No `any` types
- Maintain backward compatibility for modelValue prop

## Files Involved
- frontend/src/components/TipTapEditor.vue (Task 2.1)
- frontend/src/views/EditorView.vue (Tasks 2.2, 2.3, 2.4, 2.5)

## Verification Commands
- cd frontend && npm run build (or vite build)
- Chrome DevTools Performance for input latency
- Chrome DevTools Memory for memory usage

## Started At
2026-05-01
