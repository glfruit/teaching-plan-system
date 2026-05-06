<template>
  <div class="min-h-screen bg-[var(--bg-cream)]">
    <NavBar
      :username="authStore.user?.username || ''"
      :is-admin="authStore.isAdmin"
      @new="handleNewPlan"
      @logout="handleLogout"
    />

    <main class="max-w-7xl mx-auto px-[var(--space-4)] md:px-[var(--space-8)] py-[var(--space-8)]">
      <!-- Page header -->
      <div class="mb-8">
        <h1 class="text-2xl md:text-3xl font-display font-bold text-[var(--text-primary)] mb-2">
          我的课程
        </h1>
        <p class="text-[var(--text-secondary)] text-base">
          欢迎回来，{{ authStore.user?.username || '教师' }} — 管理您的课程与教案
        </p>
      </div>

      <!-- Loading state -->
      <div v-if="planStore.coursesLoading" class="flex flex-col items-center justify-center py-20">
        <svg
          class="animate-spin h-10 w-10 text-[var(--color-primary-600)] mb-4"
          xmlns="http://www.w3.org/2000/svg"
          fill="none"
          viewBox="0 0 24 24"
          aria-hidden="true"
        >
          <circle
            class="opacity-25"
            cx="12"
            cy="12"
            r="10"
            stroke="currentColor"
            stroke-width="4"
          />
          <path
            class="opacity-75"
            fill="currentColor"
            d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"
          />
        </svg>
        <p class="text-[var(--text-secondary)] text-sm">正在加载课程…</p>
      </div>

      <!-- Empty state -->
      <div
        v-else-if="planStore.coursesWithStats.length === 0"
        class="flex flex-col items-center justify-center py-20 text-center"
      >
        <div class="bg-white rounded-full p-6 shadow-[var(--shadow-sm)] mb-6">
          <svg
            class="h-12 w-12 text-[var(--color-primary-400)]"
            fill="none"
            viewBox="0 0 24 24"
            stroke="currentColor"
            aria-hidden="true"
          >
            <path
              stroke-linecap="round"
              stroke-linejoin="round"
              stroke-width="1.5"
              d="M12 6.253v13m0-13C10.832 5.477 9.246 5 7.5 5S4.168 5.477 3 6.253v13C4.168 18.477 5.754 18 7.5 18s3.332.477 4.5 1.253m0-13C13.168 5.477 14.754 5 16.5 5c1.747 0 3.332.477 4.5 1.253v13C19.832 18.477 18.247 18 16.5 18c-1.746 0-3.332.477-4.5 1.253"
            />
          </svg>
        </div>
        <h3 class="text-lg font-semibold text-[var(--text-primary)] mb-2">暂无课程</h3>
        <p class="text-[var(--text-secondary)] text-sm max-w-sm mb-6">
          您当前没有关联的课程。请联系管理员添加课程，或稍后返回查看。
        </p>
      </div>

      <!-- Course grid -->
      <div
        v-else
        class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-[var(--space-6)]"
      >
        <CourseCard
          v-for="course in planStore.coursesWithStats"
          :key="course.courseId"
          :course-name="course.courseName"
          :course-code="course.courseCode"
          :department="course.department"
          :total-plan-count="course.totalPlanCount"
          :offerings="course.offerings"
          :last-edited="course.lastEdited ?? undefined"
          @create-plan="(offeringId: string) => handleCreatePlan(offeringId, course.courseName)"
          @view-plans="handleViewPlans(course.courseId)"
          @open-workbench="handleOpenWorkbench"
        />
      </div>
    </main>
  </div>
</template>

<script setup lang="ts">
import { onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { usePlanStore } from '../stores/plan'
import { useAuthStore } from '../stores/auth'
import NavBar from '../components/layout/NavBar.vue'
import CourseCard from '../components/course/CourseCard.vue'

const router = useRouter()
const planStore = usePlanStore()
const authStore = useAuthStore()

/**
 * 页面挂载时获取课程列表
 */
onMounted(() => {
  planStore.fetchCoursesWithStats()
})

/**
 * 处理新建教案
 * - 调用 quickCreatePlan 快速创建
 * - 成功后跳转到编辑器
 */
async function handleCreatePlan(offeringId: string, courseName: string): Promise<void> {
  try {
    const newPlan = await planStore.quickCreatePlan({
      courseOfferingId: offeringId,
      title: `${courseName} - 新教案`,
    })

    if (newPlan?.id) {
      await router.push({ name: 'editor', params: { id: newPlan.id } })
    }
  } catch {
    // 错误已由 planStore 记录，无需额外处理
  }
}

/**
 * 查看课程下的所有教案
 * 跳转至工作台并带上课程筛选参数
 */
function handleViewPlans(courseId: string): void {
  router.push({
    name: 'workbench',
    query: { course: courseId },
  })
}

/**
 * 打开课程工作台
 */
function handleOpenWorkbench(offeringId: string): void {
  router.push({
    name: 'workbench',
    query: { offering: offeringId },
  })
}

/**
 * 从导航栏新建教案（无指定课程）
 * 跳转至工作台
 */
function handleNewPlan(): void {
  router.push({ name: 'workbench' })
}

/**
 * 退出登录
 */
function handleLogout(): void {
  authStore.logout()
  router.push({ name: 'login' })
}
</script>
