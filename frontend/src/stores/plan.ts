import { defineStore } from 'pinia'
import { ref, computed } from 'vue'
import axios from 'axios'
import type { JSONContent } from '@tiptap/core'

const API_BASE = import.meta.env.VITE_API_BASE || '/api'

// 创建 axios 实例
const api = axios.create({
  baseURL: API_BASE,
  headers: {
    'Content-Type': 'application/json',
  },
})

// 请求拦截器 - 添加 JWT Token
api.interceptors.request.use((config) => {
  const token = localStorage.getItem('token')
  if (token) {
    config.headers.Authorization = `Bearer ${token}`
  }
  return config
})

// 响应拦截器 - 处理错误
api.interceptors.response.use(
  (response) => response,
  (error) => {
    if (error.response?.status === 401) {
      // Token 过期或无效，清除登录状态
      localStorage.removeItem('token')
      localStorage.removeItem('user')
      window.location.href = '/login'
    }
    return Promise.reject(error)
  }
)

export interface TeachingPlan {
  id?: string
  title: string
  courseName: string
  className: string
  duration: number
  objectives: string
  keyPoints: string
  process: string
  blackboard: string
  reflection: string
  methods: string
  resources: string
  htmlContent: string
  contentJson?: Partial<
    Record<'objectives' | 'keyPoints' | 'process' | 'blackboard' | 'reflection', JSONContent>
  >
  status?: 'DRAFT' | 'PUBLISHED' | 'ARCHIVED'
  courseOfferingId?: string | null
  deliveryPlanId?: string | null
  deliveryWeekNo?: number | null
  planBookId?: string | null
  createdAt?: string
  updatedAt?: string
  teacher?: {
    id: string
    username: string
    department: string
  }
}

export type PlanBatchAction = 'PUBLISH' | 'ARCHIVE' | 'DELETE'

export interface CourseOfferingStats {
  id: string
  semester: { id: string; name: string; status: string }
  className: string
  planCount: number
}

export interface CourseWithStats {
  courseId: string
  courseName: string
  courseCode: string
  department: string | null
  totalPlanCount: number
  legacyPlanCount: number
  offerings: CourseOfferingStats[]
  lastEdited: string | null
  activeSemester: {
    id: string
    name: string
    isActive: boolean
  } | null
}

export interface QuickCreatePlanInput {
  courseOfferingId: string
  title?: string
  courseName?: string
  className?: string
}

const RICH_TEXT_FIELDS = ['objectives', 'keyPoints', 'process', 'blackboard', 'reflection'] as const
const KNOWN_EDITOR_NODE_TYPES = new Set([
  'doc',
  'paragraph',
  'text',
  'heading',
  'bulletList',
  'orderedList',
  'listItem',
  'blockquote',
  'codeBlock',
  'hardBreak',
  'horizontalRule',
  'image',
  'table',
  'tableRow',
  'tableCell',
  'tableHeader',
  'lessonTimeline',
  'activityStepCard',
  'goalActivityAssessmentGrid',
  'unknownNodePlaceholder',
])

export const normalizeTeachingLayoutHtml = (html?: string) => {
  if (!html || !html.trim()) {
    return '<p></p>'
  }
  return html
}

const extractPlainText = (node: any): string => {
  if (!node) {
    return ''
  }
  if (typeof node.text === 'string') {
    return node.text
  }
  if (typeof node.attrs?.title === 'string') {
    return node.attrs.title
  }
  if (typeof node.attrs?.starter === 'string') {
    return node.attrs.starter
  }
  if (Array.isArray(node.content)) {
    return node.content.map(extractPlainText).join(' ').trim()
  }
  return ''
}

const safeStringifyNode = (node: any): string => {
  try {
    return JSON.stringify(node)
  } catch {
    return JSON.stringify({
      type: typeof node?.type === 'string' ? node.type : 'unknown',
      attrs: {},
      content: [],
    })
  }
}

const createUnknownNodePlaceholder = (node: any): any => ({
  type: 'unknownNodePlaceholder',
  attrs: {
    originalType: typeof node?.type === 'string' ? node.type : 'unknown',
    summary: extractPlainText(node) || '未识别内容',
    rawJson: safeStringifyNode(node),
    readonly: true,
  },
})

const downgradeUnknownNode = (node: any): any => ({
  type: 'paragraph',
  content: [{ type: 'text', text: extractPlainText(node) || '未识别内容' }],
})

const normalizeContentJsonNode = (node: any): any => {
  if (!node || typeof node !== 'object') {
    return downgradeUnknownNode(node)
  }

  if (typeof node.type !== 'string') {
    return downgradeUnknownNode(node)
  }

  if (!KNOWN_EDITOR_NODE_TYPES.has(node.type)) {
    return createUnknownNodePlaceholder(node)
  }

   if (!Array.isArray(node.content)) {
     return node
   }

   return {
    ...node,
    content: node.content.map(normalizeContentJsonNode),
  }
}

const normalizeContentJson = (contentJson?: TeachingPlan['contentJson']) => {
  if (!contentJson || typeof contentJson !== 'object') {
    return {}
  }

  return Object.fromEntries(
    Object.entries(contentJson).map(([key, value]) => [key, normalizeContentJsonNode(value)])
  )
}

export const normalizeTeachingPlanContent = <T extends Partial<TeachingPlan>>(data: T): T => {
  const normalized = { ...data } as T

  for (const field of RICH_TEXT_FIELDS) {
    const value = data[field]
    if (typeof value === 'string' || value === undefined) {
      ;(normalized[field] as string | undefined) = normalizeTeachingLayoutHtml(value)
    }
  }

  if (data.contentJson && typeof data.contentJson === 'object') {
    normalized.contentJson = normalizeContentJson(data.contentJson)
  }

  return normalized
}

export interface Pagination {
  page: number
  limit: number
  total: number
  totalPages: number
}

/**
 * 教案状态管理 Store
 */
export const usePlanStore = defineStore('plan', () => {
   // State
   const plans = ref<TeachingPlan[]>([])
   const currentPlan = ref<TeachingPlan | null>(null)
   const pagination = ref<Pagination>({
     page: 1,
     limit: 10,
     total: 0,
     totalPages: 0,
   })
   const isLoading = ref(false)
   const isSaving = ref(false)
   const error = ref<string | null>(null)
   const coursesWithStats = ref<CourseWithStats[]>([])
   const coursesLoading = ref(false)

  // Getters
  const hasPlans = computed(() => plans.value.length > 0)
  const isDraft = computed(() => currentPlan.value?.status === 'DRAFT')
  const isPublished = computed(() => currentPlan.value?.status === 'PUBLISHED')

  // Actions

  /**
   * 获取教案列表
   */
  const fetchPlans = async (params?: {
    page?: number
    limit?: number
    search?: string
    status?: string
    courseName?: string
  }) => {
    isLoading.value = true
    error.value = null

    try {
      const queryParams = new URLSearchParams()
      if (params?.page) queryParams.append('page', String(params.page))
      if (params?.limit) queryParams.append('limit', String(params.limit))
      if (params?.search) queryParams.append('search', params.search)
      if (params?.status) queryParams.append('status', params.status)
      if (params?.courseName) queryParams.append('courseName', params.courseName)

      const response = await api.get(`/teaching-plans?${queryParams.toString()}`)
      
      if (response.data.success) {
        plans.value = response.data.data.items
        pagination.value = response.data.data.pagination
      }
      
      return response.data.data
    } catch (err: any) {
      error.value = err.response?.data?.message || '获取教案列表失败'
      throw error.value
    } finally {
      isLoading.value = false
    }
  }

  /**
   * 获取单个教案
   */
  const fetchPlan = async (id: string) => {
    isLoading.value = true
    error.value = null

    try {
      const response = await api.get(`/teaching-plans/${id}`)
      
      if (response.data.success) {
        currentPlan.value = normalizeTeachingPlanContent(response.data.data)
      }
      
      return response.data.data
    } catch (err: any) {
      error.value = err.response?.data?.message || '获取教案失败'
      throw error.value
    } finally {
      isLoading.value = false
    }
  }

  /**
   * 创建教案
   */
  const createPlan = async (data: Partial<TeachingPlan>) => {
    isSaving.value = true
    error.value = null

    try {
      const normalizedData = normalizeTeachingPlanContent(data)
      const response = await api.post('/teaching-plans', normalizedData)
      
      if (response.data.success) {
        currentPlan.value = response.data.data
        return response.data.data
      }
    } catch (err: any) {
      error.value = err.response?.data?.message || '创建教案失败'
      throw error.value
    } finally {
      isSaving.value = false
    }
  }

  /**
   * 更新教案
   */
  const updatePlan = async (id: string, data: Partial<TeachingPlan>) => {
    isSaving.value = true
    error.value = null

    try {
      const normalizedData = normalizeTeachingPlanContent(data)
      const response = await api.put(`/teaching-plans/${id}`, normalizedData)
      
      if (response.data.success) {
        currentPlan.value = response.data.data
        return response.data.data
      }
    } catch (err: any) {
      error.value = err.response?.data?.message || '更新教案失败'
      throw error.value
    } finally {
      isSaving.value = false
    }
  }

  /**
   * 删除教案
   */
  const deletePlan = async (id: string) => {
    try {
      const response = await api.delete(`/teaching-plans/${id}`)
      
      if (response.data.success) {
        // 从列表中移除
        const index = plans.value.findIndex(p => p.id === id)
        if (index > -1) {
          plans.value.splice(index, 1)
        }
      }
      
      return response.data
    } catch (err: any) {
      error.value = err.response?.data?.message || '删除教案失败'
      throw error.value
    }
  }

  /**
   * 发布教案
   */
  const publishPlan = async (id: string) => {
    try {
      const response = await api.patch(`/teaching-plans/${id}/publish`)
      
      if (response.data.success) {
        if (currentPlan.value?.id === id) {
          currentPlan.value.status = 'PUBLISHED'
        }
      }
      
      return response.data.data
    } catch (err: any) {
      error.value = err.response?.data?.message || '发布教案失败'
      throw error.value
    }
  }

  /**
   * 归档教案
   */
  const archivePlan = async (id: string) => {
    try {
      const response = await api.patch(`/teaching-plans/${id}/archive`)
      
      if (response.data.success) {
        if (currentPlan.value?.id === id) {
          currentPlan.value.status = 'ARCHIVED'
        }
      }
      
      return response.data.data
    } catch (err: any) {
      error.value = err.response?.data?.message || '归档教案失败'
      throw error.value
    }
  }

  /**
   * 复制教案
   */
  const duplicatePlan = async (id: string) => {
    try {
      const response = await api.post(`/teaching-plans/${id}/duplicate`)

      if (response.data.success) {
        return response.data.data
      }
    } catch (err: any) {
      error.value = err.response?.data?.message || '复制教案失败'
      throw error.value
    }
  }

   /**
    * 批量操作教案
    */
   const batchPlanAction = async (action: PlanBatchAction, ids: string[]) => {
     try {
       const response = await api.post('/teaching-plans/batch', {
         action,
         ids,
       })
       return response.data.data
     } catch (err: unknown) {
       const message = err instanceof Error ? err.message : '批量操作失败'
       error.value = message
       throw message
     }
   }

    /**
     * 获取课程列表（带统计信息）
     */
    const fetchCoursesWithStats = async () => {
      coursesLoading.value = true
      error.value = null

      try {
        const response = await api.get('/teaching-plans/courses-with-stats')

        if (response.data.success) {
          coursesWithStats.value = response.data.data
        }

        return response.data.data
      } catch (err: unknown) {
        const message = err instanceof Error ? err.message : '获取课程统计失败'
        error.value = message
        throw message
      } finally {
        coursesLoading.value = false
      }
    }

    /**
     * 快速创建教案
     */
    const quickCreatePlan = async (data: QuickCreatePlanInput) => {
      isSaving.value = true
      error.value = null

      try {
        const response = await api.post('/teaching-plans/quick-create', data)

        if (response.data.success) {
          currentPlan.value = response.data.data
          return response.data.data
        }
      } catch (err: unknown) {
        const message = err instanceof Error ? err.message : '快速创建教案失败'
        error.value = message
        throw message
      } finally {
        isSaving.value = false
      }
    }

   return {
     // State
     plans,
     currentPlan,
     pagination,
     isLoading,
     isSaving,
     error,
     coursesWithStats,
     coursesLoading,
     // Getters
     hasPlans,
     isDraft,
     isPublished,
     // Actions
     fetchPlans,
     fetchPlan,
     createPlan,
     updatePlan,
     deletePlan,
     publishPlan,
     archivePlan,
      duplicatePlan,
      batchPlanAction,
      fetchCoursesWithStats,
      quickCreatePlan,
   }
 })
