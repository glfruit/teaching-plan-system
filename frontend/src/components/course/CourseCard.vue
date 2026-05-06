<template>
  <div
    class="bg-white rounded-lg shadow-warm border border-neutral-100 p-6 transition-shadow duration-200 hover:shadow-warm-lg"
  >
    <!-- Tags row: course code + department -->
    <div class="flex items-center gap-2 mb-3">
      <span
        class="text-xs px-2 py-0.5 rounded bg-[var(--color-primary-100)] text-[var(--color-primary-800)] font-medium"
      >
        {{ courseCode }}
      </span>
      <span
        v-if="department"
        class="text-xs px-2 py-0.5 rounded bg-[var(--color-primary-100)] text-[var(--color-primary-800)] font-medium"
      >
        {{ department }}
      </span>
    </div>

    <!-- Course name -->
    <h3 class="text-lg font-display font-semibold text-[var(--text-primary)] mb-3 leading-tight">
      {{ courseName }}
    </h3>

    <!-- Metadata: plan count, latest semester, last edited -->
    <p class="text-[var(--text-secondary)] text-sm mb-4">
      教案 {{ totalPlanCount }} 份
      <template v-if="latestOffering">
        · 最新开课: {{ latestOffering.semester.name }}
      </template>
      <template v-else> · 尚未开课 </template>
      <template v-if="lastEdited"> · {{ relativeTime }} </template>
    </p>

    <!-- Divider -->
    <div class="border-t border-[var(--border-light)] mb-4"></div>

    <!-- Action buttons -->
    <div class="flex items-center justify-between">
      <button
        type="button"
        class="inline-flex items-center gap-1.5 bg-[var(--color-primary-600)] text-white hover:bg-[var(--color-primary-700)] rounded px-4 py-2 text-sm font-medium transition-colors focus:outline-none focus:ring-2 focus:ring-[var(--color-primary-300)] focus:ring-offset-2"
        @click="handleCreatePlan"
      >
        <svg
          class="w-4 h-4"
          fill="none"
          viewBox="0 0 24 24"
          stroke="currentColor"
          aria-hidden="true"
        >
          <path
            stroke-linecap="round"
            stroke-linejoin="round"
            stroke-width="2"
            d="M12 4v16m8-8H4"
          />
        </svg>
        新建教案
      </button>

      <div class="flex items-center gap-4">
        <button
          type="button"
          class="text-sm text-[var(--color-primary-600)] hover:text-[var(--color-primary-700)] transition-colors focus:outline-none focus:underline"
          @click="emit('viewPlans')"
        >
          查看教案
        </button>
        <button
          v-if="latestOffering"
          type="button"
          class="text-sm text-[var(--color-primary-600)] hover:text-[var(--color-primary-700)] transition-colors focus:outline-none focus:underline"
          @click="emit('openWorkbench', latestOffering.id)"
        >
          课程工作台
        </button>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { computed } from 'vue'

interface Offering {
  id: string
  semester: { name: string; status: string }
  className: string
  planCount: number
}

interface Props {
  courseName: string
  courseCode: string
  department: string | null
  totalPlanCount: number
  offerings: Offering[]
  lastEdited?: string
}

const props = defineProps<Props>()

const emit = defineEmits<{
  createPlan: [offeringId: string]
  viewPlans: []
  openWorkbench: [offeringId: string]
}>()

/**
 * 最新开课信息（offerings 数组按最近学期排序，取第一条）
 */
const latestOffering = computed<Offering | null>(() => {
  if (props.offerings.length === 0) return null
  return props.offerings[0]
})

/**
 * 计算相对时间（如：2天前编辑）
 * 不使用 date-fns/dayjs 等库，纯 Date 计算
 */
const relativeTime = computed<string>(() => {
  if (!props.lastEdited) return ''

  const now = Date.now()
  const then = new Date(props.lastEdited).getTime()

  if (Number.isNaN(then)) return ''

  const diffMs = now - then
  const diffMinutes = Math.floor(diffMs / 60_000)
  const diffHours = Math.floor(diffMs / 3_600_000)
  const diffDays = Math.floor(diffMs / 86_400_000)
  const diffMonths = Math.floor(diffDays / 30)
  const diffYears = Math.floor(diffDays / 365)

  if (diffMinutes < 1) return '刚刚编辑'
  if (diffMinutes < 60) return `${diffMinutes}分钟前编辑`
  if (diffHours < 24) return `${diffHours}小时前编辑`
  if (diffDays < 30) return `${diffDays}天前编辑`
  if (diffMonths < 12) return `${diffMonths}个月前编辑`
  return `${diffYears}年前编辑`
})

/**
 * 处理"新建教案"按钮点击
 * - 如果有开课信息，携带最新开课 ID
 * - 如果没有开课信息，退回到查看教案流程
 */
function handleCreatePlan(): void {
  if (latestOffering.value) {
    emit('createPlan', latestOffering.value.id)
  } else {
    emit('viewPlans')
  }
}
</script>
