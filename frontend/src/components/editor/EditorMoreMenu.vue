<script setup lang="ts">
import { ref, onMounted, onUnmounted } from 'vue'

defineProps<{
  isFocusMode: boolean
  showTemplatePanel: boolean
  isEditing: boolean
  canPublish: boolean
  isSaving: boolean
  publishButtonText: string
}>()

const emit = defineEmits<{
  toggleFocusMode: []
  toggleTemplatePanel: []
  exportWord: []
  publish: []
  openDraftDialog: []
  openShortcutDialog: []
}>()

const isOpen = ref(false)
const menuRef = ref<HTMLElement | null>(null)

function toggle() {
  isOpen.value = !isOpen.value
}

function close() {
  isOpen.value = false
}

function handleAction(fn: () => void) {
  fn()
  close()
}

function onClickOutside(e: MouseEvent) {
  if (menuRef.value && !menuRef.value.contains(e.target as Node)) {
    close()
  }
}

onMounted(() => document.addEventListener('click', onClickOutside))
onUnmounted(() => document.removeEventListener('click', onClickOutside))
</script>

<template>
  <div ref="menuRef" class="relative">
    <button
      @click.stop="toggle"
      class="inline-flex items-center gap-1.5 px-4 py-2 text-slate-700 bg-white border border-slate-300 rounded hover:bg-slate-50 transition-colors font-medium"
    >
      <svg class="h-4 w-4" fill="none" viewBox="0 0 24 24" stroke="currentColor">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 6h16M4 12h16M4 18h10" />
      </svg>
      <span>更多</span>
      <svg class="h-3 w-3 transition-transform" :class="isOpen ? 'rotate-180' : ''" fill="none" viewBox="0 0 24 24" stroke="currentColor">
        <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 9l-7 7-7-7" />
      </svg>
    </button>

    <div
      v-if="isOpen"
      class="absolute right-0 mt-2 w-52 rounded border border-[#d1ddd5] bg-white shadow-lg py-1 z-50"
    >
      <button
        @click="handleAction(() => emit('toggleFocusMode'))"
        class="w-full text-left px-4 py-2.5 text-sm hover:bg-[#f4f7f5] transition-colors"
        :class="isFocusMode ? 'text-emerald-700 font-medium' : 'text-[#33463c]'"
      >
        {{ isFocusMode ? '✓ 专注模式' : '专注模式' }}
      </button>
      <button
        @click="handleAction(() => emit('toggleTemplatePanel'))"
        :disabled="isFocusMode"
        class="w-full text-left px-4 py-2.5 text-sm hover:bg-[#f4f7f5] transition-colors"
        :class="[
          showTemplatePanel ? 'text-emerald-700 font-medium' : 'text-[#33463c]',
          isFocusMode ? 'opacity-50 cursor-not-allowed' : ''
        ]"
      >
        {{ showTemplatePanel ? '✓ 模板库' : '模板库' }}
      </button>
      <button
        @click="handleAction(() => emit('openDraftDialog'))"
        class="w-full text-left px-4 py-2.5 text-sm text-[#33463c] hover:bg-[#f4f7f5] transition-colors"
      >
        草稿箱
      </button>
      <button
        @click="handleAction(() => emit('openShortcutDialog'))"
        class="w-full text-left px-4 py-2.5 text-sm text-[#33463c] hover:bg-[#f4f7f5] transition-colors"
      >
        快捷键帮助
      </button>
      <div v-if="isEditing || canPublish" class="my-1 border-t border-[#e8efeb]"></div>
      <button
        v-if="isEditing"
        @click="handleAction(() => emit('exportWord'))"
        class="w-full text-left px-4 py-2.5 text-sm text-[#33463c] hover:bg-[#f4f7f5] transition-colors"
      >
        导出 Word
      </button>
      <button
        v-if="canPublish"
        @click="handleAction(() => emit('publish'))"
        :disabled="isSaving"
        class="w-full text-left px-4 py-2.5 text-sm text-emerald-700 hover:bg-emerald-50 transition-colors font-medium disabled:opacity-50"
      >
        {{ publishButtonText }}
      </button>
    </div>
  </div>
</template>
