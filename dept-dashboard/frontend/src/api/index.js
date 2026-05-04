/**
 * API 接口层
 * - 统一管理所有后端 API 调用
 * - 开发阶段使用 Mock 数据，生产环境切换为真实请求
 * - 所有接口返回 Promise
 */
import request from '@/utils/request'
import { USE_MOCK, mockRequest } from '@/mock'

/**
 * 通用请求方法
 * 开发阶段自动使用 Mock 数据
 */
function api(url, data = {}) {
  if (USE_MOCK) {
    return mockRequest(url, data)
  }
  return request.post(url, data)
}

// ==================== 认证接口 ====================

/** 登录 */
export function login(data) {
  if (USE_MOCK) return mockRequest('/api/auth/login', data)
  return request.post('/api/auth/login', data)
}

/** 获取当前用户信息 */
export function getUserInfo() {
  if (USE_MOCK) return mockRequest('/api/auth/user-info')
  return request.get('/api/auth/user-info')
}

// ==================== 部门看板接口 ====================

/** 获取 KPI 数据 */
export const getDashboardKpi = () => api('/api/dashboard/kpi')

/** 获取月度趋势 */
export const getMonthlyTrend = () => api('/api/dashboard/monthly-trend')

/** 获取任务状态分布 */
export const getTaskStatusDist = () => api('/api/dashboard/task-status-dist')

/** 获取工作量分布 */
export const getWorkloadDist = () => api('/api/dashboard/workload-dist')

/** 获取预警信息 */
export const getAlerts = () => api('/api/dashboard/alerts')

// ==================== 公司例会接口 ====================

/** 获取例会列表 */
export const getMeetingList = () => api('/api/meeting/list')

/** 获取例会统计 */
export const getMeetingStats = () => api('/api/meeting/stats')

// ==================== 开发任务接口 ====================

/** 获取开发任务列表 */
export const getDevTaskList = () => api('/api/dev-task/list')

/** 获取开发任务统计 */
export const getDevTaskStats = () => api('/api/dev-task/stats')

// ==================== 流程绩效接口 ====================

/** 获取流程列表 */
export const getProcessList = () => api('/api/process/list')

/** 获取流程统计 */
export const getProcessStats = () => api('/api/process/stats')

// ==================== 督办管理接口 ====================

/** 获取督办列表 */
export const getSupervisionList = () => api('/api/supervision/list')

/** 获取督办统计 */
export const getSupervisionStats = () => api('/api/supervision/stats')

// ==================== 日常工作接口 ====================

/** 获取日常工作列表 */
export const getRoutineList = () => api('/api/routine/list')

// ==================== 待办中心接口 ====================

/** 获取待办列表 */
export const getTodoList = () => api('/api/todo/list')

/** 获取待办统计 */
export const getTodoStats = () => api('/api/todo/stats')
