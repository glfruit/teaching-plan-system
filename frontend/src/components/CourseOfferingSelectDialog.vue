<template>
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
        v-if="visible"
        class="fixed inset-0 z-50 flex items-center justify-center p-4"
      >
        <button
          class="absolute inset-0 bg-slate-900/40"
          @click="handleCancel"
          aria-label="关闭"
        ></button>

        <div
          class="relative w-[calc(100%-2rem)] sm:max-w-lg max-h-[85vh] overflow-y-auto rounded border border-slate-200 bg-white shadow-lg"
        >
          <!-- Header -->
          <div class="flex items-center justify-between gap-3 px-5 py-4 border-b border-slate-200">
            <div>
              <h3 class="text-base font-semibold text-slate-900">新建教案</h3>
              <p class="text-sm text-slate-500 mt-0.5">选择课程、学期和班级以创建教案</p>
            </div>
            <button
              @click="handleCancel"
              class="inline-flex h-9 w-9 items-center justify-center rounded border border-slate-300 bg-white text-slate-600 hover:bg-slate-50"
              title="关闭"
            >
              <svg class="h-4 w-4" fill="none" viewBox="0 0 24 24" stroke="currentColor">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M6 18L18 6M6 6l12 12" />
              </svg>
            </button>
          </div>

          <!-- Step Indicators -->
          <div class="px-5 pt-4">
            <div class="flex items-center gap-2">
              <button
                v-for="(step, index) in steps"
                :key="step.key"
                class="flex items-center gap-2"
                @click="goToStep(index)"
                :disabled="index > currentStep"
              >
                <span
                  class="inline-flex h-7 w-7 items-center justify-center rounded-full text-xs font-medium"
                  :class="getStepBadgeClass(index)"
                >
                  {{ index < currentStep ? '✓' : index + 1 }}
                </span>
                <span
                  class="text-sm"
                  :class="index <= currentStep ? 'font-medium text-slate-700' : 'text-slate-400'"
                >
                  {{ step.label }}
                </span>
                <svg
                  v-if="index < steps.length - 1"
                  class="h-4 w-4 text-slate-300 mx-1"
                  fill="none"
                  viewBox="0 0 24 24"
                  stroke="currentColor"
                >
                  <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5l7 7-7 7" />
                </svg>
              </button>
            </div>
          </div>

          <!-- Content -->
          <div class="px-5 py-4">
            <!-- Loading -->
            <div v-if="isLoading" class="flex items-center justify-center py-12">
              <div class="flex items-center gap-3 text-slate-600">
                <svg class="animate-spin h-5 w-5" xmlns="http://www.w3.org/2000/svg" fill="none" viewBox="0 0 24 24">
                  <circle class="opacity-25" cx="12" cy="12" r="10" stroke="currentColor" stroke-width="4"></circle>
                  <path class="opacity-75" fill="currentColor" d="M4 12a8 8 0 018-8V0C5.373 0 0 5.373 0 12h4zm2 5.291A7.962 7.962 0 014 12H0c0 3.042 1.135 5.824 3 7.938l3-2.647z"></path>
                </svg>
                <span class="text-sm">加载中...</span>
              </div>
            </div>

            <!-- Step 1: Course Selection -->
            <div v-else-if="currentStep === 0" class="space-y-3">
              <div class="flex gap-2">
                <input
                  v-model="courseSearch"
                  type="text"
                  placeholder="搜索课程名称或代码..."
                  class="flex-1 min-h-[44px] px-3 rounded border border-slate-200 bg-white text-sm text-slate-700 focus:outline-none focus:ring-2 focus:ring-[#647269]/20 focus:border-[#647269]"
                  @keyup.enter="handleSearchCourses"
                />
                <button
                  @click="handleSearchCourses"
                  class="min-h-[44px] px-3 rounded border border-slate-200 bg-white text-sm text-slate-600 hover:bg-slate-50"
                >
                  搜索
                </button>
              </div>

              <div
                v-if="courses.length === 0"
                class="py-8 text-center text-sm text-slate-500"
              >
                暂无课程，请先创建课程
              </div>

              <div v-else class="max-h-64 overflow-y-auto space-y-1 rounded border border-slate-200">
                <button
                  v-for="course in courses"
                  :key="course.id"
                  @click="selectCourse(course)"
                  class="w-full flex items-center gap-3 px-3 py-2.5 text-left transition-colors hover:bg-slate-50"
                  :class="selectedCourse?.id === course.id ? 'bg-[#f7faf8] border-l-2 border-l-[#647269]' : 'border-l-2 border-l-transparent'"
                >
                  <div class="min-w-0 flex-1">
                    <p class="text-sm font-medium text-slate-800">{{ course.name }}</p>
                    <p class="text-xs text-slate-500">{{ course.code }}</p>
                  </div>
                  <svg
                    v-if="selectedCourse?.id === course.id"
                    class="h-4 w-4 text-[#647269] shrink-0"
                    fill="none"
                    viewBox="0 0 24 24"
                    stroke="currentColor"
                  >
                    <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7" />
                  </svg>
                </button>
              </div>
            </div>

            <!-- Step 2: Semester Selection -->
            <div v-else-if="currentStep === 1" class="space-y-4">
              <div>
                <label class="block text-sm font-medium text-slate-700 mb-2">选择学期</label>
                <select
                  v-model="selectedSemesterId"
                  class="w-full min-h-[44px] px-3 rounded border border-slate-200 bg-white text-sm text-slate-700 focus:outline-none focus:ring-2 focus:ring-[#647269]/20 focus:border-[#647269]"
                >
                  <option value="">请选择学期</option>
                  <option
                    v-for="semester in semesters"
                    :key="semester.id"
                    :value="semester.id"
                  >
                    {{ semester.name }}
                  </option>
                </select>
              </div>

              <div v-if="selectedCourse" class="rounded border border-slate-200 bg-slate-50 p-3">
                <p class="text-xs text-slate-500">已选课程</p>
                <p class="text-sm font-medium text-slate-800 mt-0.5">{{ selectedCourse.name }}</p>
                <p class="text-xs text-slate-500">{{ selectedCourse.code }}</p>
              </div>
            </div>

            <!-- Step 3: Class Name Input -->
            <div v-else-if="currentStep === 2" class="space-y-4">
              <div>
                <label class="block text-sm font-medium text-slate-700 mb-2">授课班级</label>
                <input
                  v-model="className"
                  type="text"
                  placeholder="例如：计算机2301班"
                  class="w-full min-h-[44px] px-3 rounded border border-slate-200 bg-white text-sm text-slate-700 focus:outline-none focus:ring-2 focus:ring-[#647269]/20 focus:border-[#647269]"
                />
              </div>

              <div v-if="selectedCourse" class="rounded border border-slate-200 bg-slate-50 p-3">
                <p class="text-xs text-slate-500">已选课程</p>
                <p class="text-sm font-medium text-slate-800 mt-0.5">{{ selectedCourse.name }}</p>
              </div>
              <div v-if="selectedSemester" class="rounded border border-slate-200 bg-slate-50 p-3">
                <p class="text-xs text-slate-500">已选学期</p>
                <p class="text-sm font-medium text-slate-800 mt-0.5">{{ selectedSemester.name }}</p>
              </div>
            </div>
          </div>

          <!-- Footer -->
          <div class="px-5 py-4 border-t border-slate-200 flex flex-col-reverse sm:flex-row sm:items-center sm:justify-between gap-2">
            <div class="flex gap-2">
              <button
                v-if="currentStep > 0"
                @click="currentStep--"
                class="min-h-[44px] px-4 rounded border border-slate-300 bg-white text-sm text-slate-600 hover:bg-slate-50"
              >
                上一步
              </button>
              <button
                v-if="currentStep < steps.length - 1"
                @click="handleNext"
                :disabled="!canGoNext"
                class="min-h-[44px] px-4 rounded bg-[#647269] text-sm text-white hover:bg-[#55645b] disabled:opacity-50 disabled:cursor-not-allowed"
              >
                下一步
              </button>
            </div>
            <div class="flex gap-2">
              <button
                @click="handleCancel"
                class="min-h-[44px] px-4 rounded border border-slate-300 bg-white text-sm text-slate-600 hover:bg-slate-50"
              >
                取消
              </button>
              <button
                v-if="currentStep === steps.length - 1"
                @click="handleConfirm"
                :disabled="!canConfirm || isSubmitting"
                class="min-h-[44px] px-4 rounded bg-[#647269] text-sm text-white hover:bg-[#55645b] disabled:opacity-50 disabled:cursor-not-allowed"
              >
                {{ isSubmitting ? '处理中...' : '确认' }}
              </button>
            </div>
          </div>
        </div>
      </div>
    </Transition>
  </Teleport>
</template>

<script setup lang="ts">
import { ref, computed, watch } from 'vue'
import { useAuthStore } from '../stores/auth'
import { listCourses, listSemesters, listCourseOfferings, createCourseOffering } from '../api/academic'
import type { Course, Semester, CourseOffering } from '../api/academic'

interface Props {
  visible: boolean
}

const props = defineProps<Props>()

const emit = defineEmits<{
  confirm: [courseOfferingId: string]
  cancel: []
}>()

const authStore = useAuthStore()

const steps = [
  { key: 'course', label: '选择课程' },
  { key: 'semester', label: '选择学期' },
  { key: 'class', label: '输入班级' },
] as const

const currentStep = ref(0)
const isLoading = ref(false)
const isSubmitting = ref(false)
const courses = ref<Course[]>([])
const semesters = ref<Semester[]>([])
const courseSearch = ref('')
const selectedCourse = ref<Course | null>(null)
const selectedSemesterId = ref('')
const className = ref('')

const selectedSemester = computed(() =>
  semesters.value.find((s) => s.id === selectedSemesterId.value) || null
)

const canGoNext = computed(() => {
  if (currentStep.value === 0) return !!selectedCourse.value
  if (currentStep.value === 1) return !!selectedSemesterId.value
  return false
})

const canConfirm = computed(() => {
  return !!selectedCourse.value && !!selectedSemesterId.value && className.value.trim().length > 0
})

const getStepBadgeClass = (index: number): string => {
  if (index < currentStep.value) {
    return 'bg-emerald-100 text-emerald-700'
  }
  if (index === currentStep.value) {
    return 'bg-[#647269] text-white'
  }
  return 'bg-slate-100 text-slate-400'
}

const goToStep = (index: number) => {
  if (index > currentStep.value) return
  currentStep.value = index
}

const handleNext = () => {
  if (!canGoNext.value) return
  currentStep.value++
}

const handleCancel = () => {
  resetForm()
  emit('cancel')
}

const resetForm = () => {
  currentStep.value = 0
  selectedCourse.value = null
  selectedSemesterId.value = ''
  className.value = ''
  courseSearch.value = ''
}

const handleSearchCourses = async () => {
  await loadCourses()
}

const selectCourse = (course: Course) => {
  selectedCourse.value = course
}

const loadCourses = async () => {
  isLoading.value = true
  try {
    const result = await listCourses({
      page: 1,
      limit: 50,
      search: courseSearch.value.trim() || undefined,
    })
    courses.value = result.items
  } catch (error) {
    console.error('加载课程失败:', error)
    alert('加载课程失败')
  } finally {
    isLoading.value = false
  }
}

const loadSemesters = async () => {
  isLoading.value = true
  try {
    const result = await listSemesters({
      page: 1,
      limit: 50,
    })
    semesters.value = result.items
  } catch (error) {
    console.error('加载学期失败:', error)
    alert('加载学期失败')
  } finally {
    isLoading.value = false
  }
}

const handleConfirm = async () => {
  if (!canConfirm.value || isSubmitting.value) return

  const courseId = selectedCourse.value!.id
  const semesterId = selectedSemesterId.value
  const classNameValue = className.value.trim()

  isSubmitting.value = true
  try {
    // 1. Query existing offerings
    const result = await listCourseOfferings({
      page: 1,
      limit: 50,
      courseId,
      semesterId,
    })

    const existingOffering = result.items.find(
      (item: CourseOffering) =>
        item.courseId === courseId &&
        item.semesterId === semesterId &&
        item.className === classNameValue
    )

    if (existingOffering) {
      emit('confirm', existingOffering.id)
      resetForm()
      return
    }

    // 2. Create new offering
    const teacherId = authStore.user?.id
    if (!teacherId) {
      alert('未获取到当前用户信息')
      return
    }

    const newOffering = await createCourseOffering({
      courseId,
      semesterId,
      className: classNameValue,
      teacherId,
    })

    emit('confirm', newOffering.id)
    resetForm()
  } catch (error) {
    console.error('创建课程安排失败:', error)
    alert('创建课程安排失败')
  } finally {
    isSubmitting.value = false
  }
}

// Watch visible to load initial data
watch(
  () => props.visible,
  (visible) => {
    if (visible) {
      resetForm()
      loadCourses()
      loadSemesters()
    }
  }
)
</script>
