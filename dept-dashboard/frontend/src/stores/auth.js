/**
 * 认证状态管理
 * - 管理用户登录状态、Token、用户信息
 * - 持久化到 localStorage
 */
import { defineStore } from 'pinia'
import { ref, computed } from 'vue'
import { login as loginApi } from '@/api'
import { mockLogin } from '@/mock'

export const useAuthStore = defineStore('auth', () => {
  // 状态
  const token = ref(localStorage.getItem('token') || '')
  const userInfo = ref(JSON.parse(localStorage.getItem('userInfo') || 'null'))

  // 计算属性
  const isLoggedIn = computed(() => !!token.value)
  const userName = computed(() => userInfo.value?.name || '')
  const deptName = computed(() => userInfo.value?.deptName || '')
  const roles = computed(() => userInfo.value?.roles || [])

  /**
   * 登录
   * @param {string} username - 用户名
   * @param {string} password - 密码
   */
  async function login(username, password) {
    try {
      const res = await loginApi({ username, password })
      const { token: newToken, userInfo: info } = res.data
      token.value = newToken
      userInfo.value = info
      localStorage.setItem('token', newToken)
      localStorage.setItem('userInfo', JSON.stringify(info))
      return { success: true }
    } catch (e) {
      return { success: false, message: e.message }
    }
  }

  /**
   * 退出登录
   */
  function logout() {
    token.value = ''
    userInfo.value = null
    localStorage.removeItem('token')
    localStorage.removeItem('userInfo')
  }

  return {
    token,
    userInfo,
    isLoggedIn,
    userName,
    deptName,
    roles,
    login,
    logout
  }
})
