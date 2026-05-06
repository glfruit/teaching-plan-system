<template>
  <div class="flex">
    <!-- Sidebar -->
    <Sidebar
      ref="sidebarRef"
      @collapse-change="handleCollapseChange"
    />

    <!-- Main Content Area -->
    <div
      class="flex-1 min-h-screen bg-[var(--bg-cream)] transition-all duration-[var(--duration-normal)] ease-[var(--easing-default)]"
      :class="mainContentClass"
    >
      <!-- Mobile Top Bar -->
      <div class="md:hidden sticky top-0 z-[var(--z-sticky)] bg-white border-b border-[var(--border-light)] px-4 h-14 flex items-center">
        <button
          @click="openMobileSidebar"
          class="h-9 w-9 rounded flex items-center justify-center text-[var(--text-secondary)] hover:bg-[var(--bg-hover)] transition-colors"
          title="打开菜单"
          aria-label="打开菜单"
        >
          <svg class="h-5 w-5" fill="none" viewBox="0 0 24 24" stroke="currentColor">
            <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M4 6h16M4 12h16M4 18h10" />
          </svg>
        </button>
        <span class="ml-3 font-serif text-base font-semibold text-[var(--text-primary)]">教案系统</span>
      </div>

      <!-- Page Content -->
      <div class="p-4 md:p-6">
        <slot />
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { computed, ref } from 'vue'
import Sidebar from './Sidebar.vue'

const sidebarRef = ref<InstanceType<typeof Sidebar> | null>(null)
const sidebarCollapsed = ref(false)

const handleCollapseChange = (collapsed: boolean) => {
  sidebarCollapsed.value = collapsed
}

const openMobileSidebar = () => {
  sidebarRef.value?.openMobileDrawer()
}

const mainContentClass = computed(() => {
  // Mobile: no left margin (sidebar is overlay)
  // Desktop: left margin matches sidebar width
  if (sidebarCollapsed.value) {
    return 'md:ml-16'
  }
  return 'md:ml-64'
})
</script>
