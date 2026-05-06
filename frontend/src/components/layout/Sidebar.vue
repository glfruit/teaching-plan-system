<template>
  <!-- Desktop Sidebar -->
  <aside
    class="hidden md:flex flex-col h-screen fixed left-0 top-0 z-[var(--z-fixed)] bg-white border-r border-[var(--border-light)] transition-all duration-[var(--duration-normal)] ease-[var(--easing-default)]"
    :class="isCollapsed ? 'w-16' : 'w-64'"
  >
    <!-- Logo / Toggle Area -->
    <div class="flex items-center h-16 px-4 border-b border-[var(--border-light)]">
      <div
        class="h-10 w-10 rounded flex items-center justify-center shrink-0"
        style="background: linear-gradient(135deg, var(--color-primary-500), var(--color-primary-700));"
      >
        <svg class="h-5 w-5 text-white" fill="none" viewBox="0 0 24 24" stroke="currentColor">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z" />
        </svg>
      </div>
      <div v-if="!isCollapsed" class="ml-3 overflow-hidden">
        <p class="font-serif text-lg font-semibold text-[var(--text-primary)] leading-none truncate">教案系统</p>
        <p class="text-xs text-[var(--text-muted)] mt-1">教师工作台</p>
      </div>
      <button
        v-if="!isCollapsed"
        @click="toggleCollapse"
        class="ml-auto h-8 w-8 rounded flex items-center justify-center text-[var(--text-muted)] hover:text-[var(--text-secondary)] hover:bg-[var(--bg-hover)] transition-colors"
        title="收起侧边栏"
        aria-label="收起侧边栏"
      >
        <svg class="h-4 w-4" fill="none" viewBox="0 0 24 24" stroke="currentColor">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 19l-7-7 7-7m8 14l-7-7 7-7" />
        </svg>
      </button>
      <button
        v-else
        @click="toggleCollapse"
        class="ml-auto h-8 w-8 rounded flex items-center justify-center text-[var(--text-muted)] hover:text-[var(--text-secondary)] hover:bg-[var(--bg-hover)] transition-colors"
        title="展开侧边栏"
        aria-label="展开侧边栏"
      >
        <svg class="h-4 w-4" fill="none" viewBox="0 0 24 24" stroke="currentColor">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M13 5l7 7-7 7M5 5l7 7-7 7" />
        </svg>
      </button>
    </div>

    <!-- Navigation -->
    <nav class="flex-1 py-4 px-2 space-y-1 overflow-y-auto">
      <router-link
        v-for="item in visibleNavItems"
        :key="item.path"
        :to="item.path"
        class="flex items-center rounded px-2 py-2.5 text-sm font-medium transition-colors min-h-[44px]"
        :class="isActiveRoute(item.path)
          ? 'bg-[var(--color-primary-50)] text-[var(--color-primary-700)]'
          : 'text-[var(--text-secondary)] hover:bg-[var(--bg-hover)] hover:text-[var(--text-primary)]'
        "
        :title="isCollapsed ? item.label : undefined"
      >
        <component :is="item.icon" class="h-5 w-5 shrink-0" :class="isCollapsed ? '' : 'mr-3'" />
        <span v-if="!isCollapsed" class="truncate">{{ item.label }}</span>
      </router-link>
    </nav>

    <!-- User Info -->
    <div class="border-t border-[var(--border-light)] p-4" :class="isCollapsed ? 'px-2' : 'px-4'">
      <div class="flex items-center" :class="isCollapsed ? 'justify-center' : 'gap-3'">
        <div
          class="h-8 w-8 rounded-full shrink-0 flex items-center justify-center text-xs font-semibold text-[var(--text-primary)]"
          style="background-color: var(--color-primary-100);"
        >
          {{ userInitial }}
        </div>
        <div v-if="!isCollapsed" class="overflow-hidden">
          <p class="text-sm font-medium text-[var(--text-primary)] truncate">{{ username }}</p>
          <p class="text-xs text-[var(--text-muted)] truncate">{{ roleLabel }}</p>
        </div>
      </div>
    </div>
  </aside>

  <!-- Mobile: Overlay Drawer -->
  <Teleport to="body">
    <Transition
      enter-active-class="transition-opacity duration-200"
      enter-from-class="opacity-0"
      enter-to-class="opacity-100"
      leave-active-class="transition-opacity duration-200"
      leave-from-class="opacity-100"
      leave-to-class="opacity-0"
    >
      <div
        v-if="showMobileDrawer"
        class="md:hidden fixed inset-0 z-[var(--z-modal)] bg-black/50 backdrop-blur-sm"
        @click="showMobileDrawer = false"
      />
    </Transition>

    <Transition
      enter-active-class="transition-transform duration-300 ease-[var(--easing-bounce)]"
      enter-from-class="-translate-x-full"
      enter-to-class="translate-x-0"
      leave-active-class="transition-transform duration-200 ease-[var(--easing-ease-in)]"
      leave-from-class="translate-x-0"
      leave-to-class="-translate-x-full"
    >
      <aside
        v-if="showMobileDrawer"
        class="md:hidden fixed left-0 top-0 h-full w-64 bg-white z-[var(--z-modal)] flex flex-col shadow-[var(--shadow-xl)]"
      >
        <!-- Mobile Header -->
        <div class="flex items-center justify-between h-16 px-4 border-b border-[var(--border-light)]">
          <div class="flex items-center gap-3">
            <div
              class="h-10 w-10 rounded flex items-center justify-center"
              style="background: linear-gradient(135deg, var(--color-primary-500), var(--color-primary-700));"
            >
              <svg class="h-5 w-5 text-white" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z" />
              </svg>
            </div>
            <div>
              <p class="font-serif text-lg font-semibold text-[var(--text-primary)] leading-none">教案系统</p>
              <p class="text-xs text-[var(--text-muted)] mt-1">教师工作台</p>
            </div>
          </div>
          <button
            @click="showMobileDrawer = false"
            class="h-8 w-8 rounded flex items-center justify-center text-[var(--text-muted)] hover:text-[var(--text-secondary)] hover:bg-[var(--bg-hover)] transition-colors"
            title="关闭菜单"
            aria-label="关闭菜单"
          >
            <svg class="h-4 w-4" fill="none" viewBox="0 0 24 24" stroke="currentColor">
              <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
            </svg>
          </button>
        </div>

        <!-- Mobile Navigation -->
        <nav class="flex-1 py-4 px-3 space-y-1">
          <router-link
            v-for="item in visibleNavItems"
            :key="item.path"
            :to="item.path"
            class="flex items-center rounded px-3 py-2.5 text-sm font-medium transition-colors min-h-[44px]"
            :class="isActiveRoute(item.path)
              ? 'bg-[var(--color-primary-50)] text-[var(--color-primary-700)]'
              : 'text-[var(--text-secondary)] hover:bg-[var(--bg-hover)] hover:text-[var(--text-primary)]'
            "
            @click="showMobileDrawer = false"
          >
            <component :is="item.icon" class="h-5 w-5 shrink-0 mr-3" />
            <span>{{ item.label }}</span>
          </router-link>
        </nav>

        <!-- Mobile User Info -->
        <div class="border-t border-[var(--border-light)] p-4">
          <div class="flex items-center gap-3">
            <div
              class="h-8 w-8 rounded-full shrink-0 flex items-center justify-center text-xs font-semibold text-[var(--text-primary)]"
              style="background-color: var(--color-primary-100);"
            >
              {{ userInitial }}
            </div>
            <div class="overflow-hidden">
              <p class="text-sm font-medium text-[var(--text-primary)] truncate">{{ username }}</p>
              <p class="text-xs text-[var(--text-muted)] truncate">{{ roleLabel }}</p>
            </div>
          </div>
        </div>
      </aside>
    </Transition>
  </Teleport>
</template>

<script setup lang="ts">
import { computed, h, ref, watch } from 'vue'
import { useRoute } from 'vue-router'
import { useAuthStore } from '../../stores/auth'

// Icons as inline SVG components using h()
const BookOpenIcon = {
  render() {
    return h('svg', {
      fill: 'none',
      viewBox: '0 0 24 24',
      stroke: 'currentColor',
      'stroke-width': '2',
      'stroke-linecap': 'round',
      'stroke-linejoin': 'round'
    }, [
      h('path', { d: 'M2 3h6a4 4 0 0 1 4 4v14a3 3 0 0 0-3-3H2z' }),
      h('path', { d: 'M22 3h-6a4 4 0 0 0-4 4v14a3 3 0 0 1 3-3h7z' })
    ])
  }
}

const ChartBarIcon = {
  render() {
    return h('svg', {
      fill: 'none',
      viewBox: '0 0 24 24',
      stroke: 'currentColor',
      'stroke-width': '2',
      'stroke-linecap': 'round',
      'stroke-linejoin': 'round'
    }, [
      h('line', { x1: '12', y1: '20', x2: '12', y2: '10' }),
      h('line', { x1: '18', y1: '20', x2: '18', y2: '4' }),
      h('line', { x1: '6', y1: '20', x2: '6', y2: '16' })
    ])
  }
}

const CogIcon = {
  render() {
    return h('svg', {
      fill: 'none',
      viewBox: '0 0 24 24',
      stroke: 'currentColor',
      'stroke-width': '2',
      'stroke-linecap': 'round',
      'stroke-linejoin': 'round'
    }, [
      h('circle', { cx: '12', cy: '12', r: '3' }),
      h('path', { d: 'M19.4 15a1.65 1.65 0 0 0 .33 1.82l.06.06a2 2 0 0 1 0 2.83 2 2 0 0 1-2.83 0l-.06-.06a1.65 1.65 0 0 0-1.82-.33 1.65 1.65 0 0 0-1 1.51V21a2 2 0 0 1-2 2 2 2 0 0 1-2-2v-.09A1.65 1.65 0 0 0 9 19.4a1.65 1.65 0 0 0-1.82.33l-.06.06a2 2 0 0 1-2.83 0 2 2 0 0 1 0-2.83l.06-.06a1.65 1.65 0 0 0 .33-1.82 1.65 1.65 0 0 0-1.51-1H3a2 2 0 0 1-2-2 2 2 0 0 1 2-2h.09A1.65 1.65 0 0 0 4.6 9a1.65 1.65 0 0 0-.33-1.82l-.06-.06a2 2 0 0 1 0-2.83 2 2 0 0 1 2.83 0l.06.06a1.65 1.65 0 0 0 1.82.33H9a1.65 1.65 0 0 0 1-1.51V3a2 2 0 0 1 2-2 2 2 0 0 1 2 2v.09a1.65 1.65 0 0 0 1 1.51 1.65 1.65 0 0 0 1.82-.33l.06-.06a2 2 0 0 1 2.83 0 2 2 0 0 1 0 2.83l-.06.06a1.65 1.65 0 0 0-.33 1.82V9a1.65 1.65 0 0 0 1.51 1H21a2 2 0 0 1 2 2 2 2 0 0 1-2 2h-.09a1.65 1.65 0 0 0-1.51 1z' })
    ])
  }
}

interface NavItem {
  path: string
  label: string
  icon: typeof BookOpenIcon
  adminOnly: boolean
}

const route = useRoute()
const authStore = useAuthStore()

// Collapse state: default collapsed on mobile, expanded on desktop
const isCollapsed = ref(false)
const showMobileDrawer = ref(false)

// Watch route changes to close mobile drawer
watch(() => route.path, () => {
  showMobileDrawer.value = false
})

const emit = defineEmits<{
  'collapse-change': [collapsed: boolean]
}>()

const toggleCollapse = () => {
  isCollapsed.value = !isCollapsed.value
  emit('collapse-change', isCollapsed.value)
}

const allNavItems: NavItem[] = [
  { path: '/', label: '课程', icon: BookOpenIcon, adminOnly: false },
  { path: '/analytics', label: '分析', icon: ChartBarIcon, adminOnly: false },
  { path: '/admin', label: '管理', icon: CogIcon, adminOnly: true },
]

const visibleNavItems = computed(() => {
  return allNavItems.filter(item => !item.adminOnly || authStore.isAdmin)
})

const isActiveRoute = (path: string): boolean => {
  if (path === '/') {
    return route.path === '/'
  }
  return route.path.startsWith(path)
}

const username = computed(() => authStore.user?.username || '教师账号')
const userInitial = computed(() => (username.value.trim().charAt(0) || '教').toUpperCase())
const roleLabel = computed(() => {
  if (authStore.isAdmin) return '管理员'
  if (authStore.isTeacher) return '教师'
  return ''
})

// Expose mobile drawer control for AppLayout
const openMobileDrawer = () => {
  showMobileDrawer.value = true
}

defineExpose({
  openMobileDrawer,
})
</script>
