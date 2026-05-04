/**
 * 路由配置
 * - 8个主要页面路由
 * - 登录页无侧边栏布局
 * - 其余页面使用 MainLayout 布局
 */
import { createRouter, createWebHistory } from 'vue-router'
import MainLayout from '@/layouts/MainLayout.vue'

const routes = [
  {
    path: '/login',
    name: 'Login',
    component: () => import('@/views/login/index.vue'),
    meta: { title: '登录', requiresAuth: false }
  },
  {
    path: '/',
    component: MainLayout,
    redirect: '/dashboard',
    children: [
      {
        path: 'dashboard',
        name: 'Dashboard',
        component: () => import('@/views/dashboard/index.vue'),
        meta: { title: '部门看板', icon: 'DashboardOutlined', requiresAuth: true }
      },
      {
        path: 'meeting',
        name: 'Meeting',
        component: () => import('@/views/meeting/index.vue'),
        meta: { title: '公司例会看板', icon: 'TeamOutlined', requiresAuth: true }
      },
      {
        path: 'dev-task',
        name: 'DevTask',
        component: () => import('@/views/devTask/index.vue'),
        meta: { title: '开发任务看板', icon: 'CodeOutlined', requiresAuth: true }
      },
      {
        path: 'process',
        name: 'Process',
        component: () => import('@/views/process/index.vue'),
        meta: { title: '流程绩效', icon: 'ApartmentOutlined', requiresAuth: true }
      },
      {
        path: 'supervision',
        name: 'Supervision',
        component: () => import('@/views/supervision/index.vue'),
        meta: { title: '督办管理', icon: 'FlagOutlined', requiresAuth: true }
      },
      {
        path: 'routine',
        name: 'Routine',
        component: () => import('@/views/routine/index.vue'),
        meta: { title: '日常工作', icon: 'ScheduleOutlined', requiresAuth: true }
      },
      {
        path: 'todo',
        name: 'Todo',
        component: () => import('@/views/todo/index.vue'),
        meta: { title: '待办中心', icon: 'CheckSquareOutlined', requiresAuth: true }
      }
    ]
  }
]

const router = createRouter({
  history: createWebHistory(),
  routes
})

/**
 * 路由守卫
 * - 未登录时重定向到登录页
 * - 登录后记录来源页面
 */
router.beforeEach((to, from, next) => {
  const token = localStorage.getItem('token')
  if (to.meta.requiresAuth && !token) {
    next({ name: 'Login', query: { redirect: to.fullPath } })
  } else if (to.name === 'Login' && token) {
    next({ name: 'Dashboard' })
  } else {
    // 设置页面标题
    document.title = to.meta.title ? `${to.meta.title} - 部门数字看板` : '部门数字看板'
    next()
  }
})

export default router
