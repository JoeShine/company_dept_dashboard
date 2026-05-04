/**
 * 部门看板状态管理
 * - 管理看板首页所有数据
 * - KPI卡片、图表数据、预警信息
 */
import { defineStore } from 'pinia'
import { ref } from 'vue'
import {
  getDashboardKpi,
  getMonthlyTrend,
  getTaskStatusDist,
  getWorkloadDist,
  getAlerts
} from '@/api'

export const useDashboardStore = defineStore('dashboard', () => {
  // KPI 数据
  const kpiData = ref(null)
  // 月度趋势
  const monthlyTrend = ref(null)
  // 任务状态分布
  const taskStatusDist = ref(null)
  // 工作量分布
  const workloadDist = ref(null)
  // 预警列表
  const alertList = ref([])
  // 加载状态
  const loading = ref(false)

  /**
   * 加载看板所有数据
   */
  async function fetchAll() {
    loading.value = true
    try {
      const [kpiRes, trendRes, statusRes, workloadRes, alertRes] = await Promise.all([
        getDashboardKpi(),
        getMonthlyTrend(),
        getTaskStatusDist(),
        getWorkloadDist(),
        getAlerts()
      ])
      kpiData.value = kpiRes.data
      monthlyTrend.value = trendRes.data
      taskStatusDist.value = statusRes.data
      workloadDist.value = workloadRes.data
      alertList.value = alertRes.data
    } catch (e) {
      console.error('加载看板数据失败:', e)
    } finally {
      loading.value = false
    }
  }

  return {
    kpiData,
    monthlyTrend,
    taskStatusDist,
    workloadDist,
    alertList,
    loading,
    fetchAll
  }
})
