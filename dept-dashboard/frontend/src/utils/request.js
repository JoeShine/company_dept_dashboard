/**
 * Axios 请求封装
 * - 自动注入 JWT Token
 * - 统一错误处理
 * - 401 自动跳转登录页
 * - 开发环境使用 Mock 数据
 */
import axios from 'axios'
import { message } from 'ant-design-vue'

const request = axios.create({
  baseURL: '/api',
  timeout: 15000,
  headers: {
    'Content-Type': 'application/json'
  }
})

/**
 * 请求拦截器 - 自动注入 JWT Token
 */
request.interceptors.request.use(
  config => {
    const token = localStorage.getItem('token')
    if (token) {
      config.headers.Authorization = `Bearer ${token}`
    }
    return config
  },
  error => Promise.reject(error)
)

/**
 * 响应拦截器 - 统一错误处理
 * - 401: Token 过期，跳转登录
 * - 403: 无权限
 * - 500: 服务器错误
 */
request.interceptors.response.use(
  response => {
    const { code, data, message: msg } = response.data
    if (code === 200 || code === 0) {
      return data
    }
    message.error(msg || '请求失败')
    return Promise.reject(new Error(msg))
  },
  error => {
    if (error.response) {
      const { status } = error.response
      if (status === 401) {
        localStorage.removeItem('token')
        localStorage.removeItem('userInfo')
        window.location.href = '/login'
        message.error('登录已过期，请重新登录')
      } else if (status === 403) {
        message.error('无权限访问')
      } else if (status === 500) {
        message.error('服务器异常')
      } else {
        message.error(error.response.data?.message || '请求失败')
      }
    } else {
      message.error('网络异常，请检查网络连接')
    }
    return Promise.reject(error)
  }
)

export default request
