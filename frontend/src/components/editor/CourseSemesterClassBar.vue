<script setup lang="ts">
defineProps<{
  sourceLabel: string
  statusText: string
  draftMessage?: string
}>()
</script>

<template>
  <div class="min-w-0">
    <p class="hidden lg:block text-xs text-[#647269] truncate">
      {{ sourceLabel }}
      <span class="mx-1 text-[#b0c4b8]">·</span>
      {{ statusText }}
    </p>
    <p
      v-if="draftMessage"
      class="hidden xl:block text-[11px] text-emerald-600 truncate max-w-[24rem]"
    >
      {{ draftMessage }}
    </p>
  </div>
</template>
