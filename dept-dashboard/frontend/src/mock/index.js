/**
 * Mock 数据模块
 * - 开发阶段使用，后端就绪后切换到真实 API
 * - 所有数据结构与后端 API 响应格式一致
 * - 通过 VITE_USE_MOCK 环境变量控制开关
 */

/** 是否启用 Mock 数据 */
export const USE_MOCK = true

// ==================== 部门看板数据 ====================

/** KPI 卡片数据 */
export const mockDashboardKpi = {
  totalTasks: { value: 156, trend: 12.5, label: '开发任务总数' },
  completedTasks: { value: 89, trend: 8.3, label: '已完成任务' },
  inProgressTasks: { value: 42, trend: -3.2, label: '进行中任务' },
  overdueTasks: { value: 7, trend: -15.6, label: '逾期任务' },
  meetingCount: { value: 24, trend: 5.0, label: '本月例会数' },
  supervisionCount: { value: 18, trend: -2.1, label: '督办事项数' },
  processEfficiency: { value: 92.5, trend: 1.8, label: '流程效率(%)' },
  todoCount: { value: 31, trend: 10.7, label: '待办事项数' }
}

/** 月度任务趋势数据 */
export const mockMonthlyTrend = {
  months: ['1月', '2月', '3月', '4月', '5月', '6月', '7月', '8月', '9月', '10月', '11月', '12月'],
  completed: [12, 15, 11, 18, 14, 16, 20, 22, 19, 17, 21, 24],
  created: [18, 14, 16, 20, 15, 19, 22, 25, 21, 18, 23, 26],
  overdue: [2, 3, 1, 4, 2, 3, 1, 2, 3, 2, 1, 2]
}

/** 任务状态分布数据 */
export const mockTaskStatusDist = {
  statuses: ['已完成', '进行中', '待启动', '已暂停', '已取消'],
  values: [89, 42, 18, 5, 2]
}

/** 部门人员工作量分布 */
export const mockWorkloadDist = {
  members: ['张三', '李四', '王五', '赵六', '钱七', '孙八', '周九', '吴十'],
  tasks: [18, 15, 12, 10, 9, 8, 6, 4],
  hours: [160, 140, 120, 100, 90, 80, 60, 40]
}

/** 预警信息列表 */
export const mockAlertList = [
  { id: 1, type: 'overdue', level: 'high', title: 'XX系统接口开发任务逾期3天', source: '开发任务', time: '2024-12-18 09:30' },
  { id: 2, type: 'supervision', level: 'high', title: '公司督办：信息安全整改需12月20日前完成', source: '督办事项', time: '2024-12-17 14:20' },
  { id: 3, type: 'meeting', level: 'medium', title: '周例会待确认议题3项', source: '例会管理', time: '2024-12-17 10:00' },
  { id: 4, type: 'process', level: 'medium', title: 'OA审批流程超时2项', source: '流程绩效', time: '2024-12-16 16:45' },
  { id: 5, type: 'overdue', level: 'low', title: '月度报告提交截止还剩2天', source: '日常工作', time: '2024-12-16 09:00' }
]

// ==================== 公司例会看板数据 ====================

export const mockMeetingList = [
  {
    id: 1, name: '第48周公司例会', date: '2024-12-02', status: 'completed',
    issues: 12, decisions: 8, followups: 5,
    deptIssues: [
      { id: 101, title: '系统上线准备情况汇报', type: '汇报', status: '已完成', owner: '张三' },
      { id: 102, title: '数据迁移方案确认', type: '讨论', status: '已完成', owner: '李四' }
    ]
  },
  {
    id: 2, name: '第49周公司例会', date: '2024-12-09', status: 'completed',
    issues: 15, decisions: 10, followups: 7,
    deptIssues: [
      { id: 201, title: '新项目需求评审', type: '评审', status: '已完成', owner: '王五' },
      { id: 202, title: '人员调整方案', type: '讨论', status: '进行中', owner: '赵六' }
    ]
  },
  {
    id: 3, name: '第50周公司例会', date: '2024-12-16', status: 'in_progress',
    issues: 10, decisions: 6, followups: 4,
    deptIssues: [
      { id: 301, title: '年终总结报告', type: '汇报', status: '待确认', owner: '张三' },
      { id: 302, title: '明年规划讨论', type: '讨论', status: '待提交', owner: '李四' }
    ]
  }
]

export const mockMeetingStats = {
  totalMeetings: 48,
  totalIssues: 520,
  totalDecisions: 380,
  totalFollowups: 150,
  completionRate: 87.5,
  monthlyTrend: {
    months: ['7月', '8月', '9月', '10月', '11月', '12月'],
    issues: [35, 42, 38, 45, 40, 48],
    decisions: [25, 30, 28, 35, 32, 38]
  }
}

// ==================== 开发任务看板数据 ====================

export const mockDevTasks = [
  { id: 1, name: '用户认证模块开发', system: '统一认证平台', priority: 'high', status: 'in_progress', assignee: '张三', startDate: '2024-11-01', dueDate: '2024-12-15', progress: 75, description: '实现SSO单点登录和OAuth2.0集成' },
  { id: 2, name: '数据迁移工具开发', system: '数据中心', priority: 'high', status: 'overdue', assignee: '李四', startDate: '2024-10-15', dueDate: '2024-12-10', progress: 90, description: 'Oracle到DM8数据迁移工具' },
  { id: 3, name: '报表导出功能', system: '报表平台', priority: 'medium', status: 'todo', assignee: '王五', startDate: '2024-12-01', dueDate: '2024-12-30', progress: 10, description: '支持Excel/PDF/Word多格式导出' },
  { id: 4, name: '消息通知服务', system: '消息中心', priority: 'medium', status: 'in_progress', assignee: '赵六', startDate: '2024-11-15', dueDate: '2024-12-25', progress: 45, description: '企微/邮件/短信多渠道通知' },
  { id: 5, name: '权限管理优化', system: '统一认证平台', priority: 'low', status: 'completed', assignee: '钱七', startDate: '2024-10-01', dueDate: '2024-11-30', progress: 100, description: '细粒度权限控制和角色管理' },
  { id: 6, name: 'API网关升级', system: 'API网关', priority: 'high', status: 'in_progress', assignee: '孙八', startDate: '2024-12-01', dueDate: '2025-01-15', progress: 30, description: '升级至Spring Cloud Gateway 4.x' },
  { id: 7, name: '监控告警平台', system: '运维平台', priority: 'medium', status: 'todo', assignee: '周九', startDate: '2024-12-10', dueDate: '2025-01-20', progress: 0, description: 'Prometheus + Grafana 集成' },
  { id: 8, name: '日志分析系统', system: '运维平台', priority: 'low', status: 'paused', assignee: '吴十', startDate: '2024-11-01', dueDate: '2025-01-31', progress: 20, description: 'ELK Stack 日志采集与分析' }
]

export const mockDevTaskStats = {
  total: 156,
  byStatus: { todo: 18, inProgress: 42, completed: 89, overdue: 7 },
  byPriority: { high: 35, medium: 68, low: 53 },
  bySystem: [
    { name: '统一认证平台', value: 28 },
    { name: '数据中心', value: 22 },
    { name: '报表平台', value: 18 },
    { name: '消息中心', value: 15 },
    { name: 'API网关', value: 12 },
    { name: '运维平台', value: 10 },
    { name: '其他', value: 51 }
  ]
}

// ==================== 流程绩效数据 ====================

export const mockProcessList = [
  { id: 1, name: '需求审批流程', system: 'OA系统', avgDuration: 3.2, targetDuration: 5, timeoutRate: 5.2, monthlyVolume: 120, status: 'normal' },
  { id: 2, name: '变更审批流程', system: 'OA系统', avgDuration: 4.8, targetDuration: 5, timeoutRate: 12.5, monthlyVolume: 85, status: 'warning' },
  { id: 3, name: '发布审批流程', system: 'DevOps平台', avgDuration: 2.1, targetDuration: 3, timeoutRate: 2.8, monthlyVolume: 45, status: 'normal' },
  { id: 4, name: '采购审批流程', system: 'ERP系统', avgDuration: 7.5, targetDuration: 5, timeoutRate: 28.6, monthlyVolume: 60, status: 'error' },
  { id: 5, name: '合同审批流程', system: 'OA系统', avgDuration: 5.3, targetDuration: 7, timeoutRate: 8.1, monthlyVolume: 35, status: 'normal' },
  { id: 6, name: '报销审批流程', system: '财务系统', avgDuration: 2.8, targetDuration: 3, timeoutRate: 4.5, monthlyVolume: 200, status: 'normal' }
]

export const mockProcessStats = {
  totalProcesses: 24,
  avgEfficiency: 92.5,
  timeoutRate: 8.3,
  monthlyTrend: {
    months: ['7月', '8月', '9月', '10月', '11月', '12月'],
    efficiency: [89.2, 90.5, 91.8, 90.2, 92.1, 92.5],
    timeoutRate: [10.5, 9.8, 8.9, 9.5, 8.7, 8.3]
  }
}

// ==================== 督办管理数据 ====================

export const mockSupervisionList = [
  { id: 1, title: '信息安全整改', source: '公司督办', level: 'high', status: 'in_progress', assignee: '张三', dueDate: '2024-12-20', progress: 70, description: '按集团要求完成信息安全整改工作' },
  { id: 2, title: '数据治理专项', source: '公司督办', level: 'high', status: 'in_progress', assignee: '李四', dueDate: '2024-12-31', progress: 45, description: '完成数据资产目录梳理和数据标准制定' },
  { id: 3, title: '信创替代推进', source: '公司督办', level: 'medium', status: 'todo', assignee: '王五', dueDate: '2025-03-31', progress: 10, description: '完成OA/ERP系统信创替代方案' },
  { id: 4, title: '云原生架构迁移', source: '部门自建', level: 'medium', status: 'in_progress', assignee: '赵六', dueDate: '2025-06-30', progress: 25, description: '核心系统容器化改造和K8s部署' },
  { id: 5, title: '技术文档规范化', source: '部门自建', level: 'low', status: 'completed', assignee: '钱七', dueDate: '2024-11-30', progress: 100, description: '统一技术文档模板和评审流程' }
]

export const mockSupervisionStats = {
  total: 18,
  byStatus: { todo: 3, inProgress: 10, completed: 4, overdue: 1 },
  byLevel: { high: 6, medium: 8, low: 4 },
  bySource: { companySupervision: 12, deptSelf: 6 }
}

// ==================== 日常工作数据 ====================

export const mockRoutineList = [
  { id: 1, title: '周报提交', type: 'report', frequency: 'weekly', nextDue: '2024-12-20', status: 'pending', assignee: '张三' },
  { id: 2, title: '服务器巡检', type: 'inspection', frequency: 'daily', nextDue: '2024-12-18', status: 'pending', assignee: '孙八' },
  { id: 3, title: '安全日志审计', type: 'audit', frequency: 'daily', nextDue: '2024-12-18', status: 'completed', assignee: '周九' },
  { id: 4, title: '月度数据备份验证', type: 'backup', frequency: 'monthly', nextDue: '2024-12-31', status: 'pending', assignee: '吴十' },
  { id: 5, title: '代码质量扫描', type: 'quality', frequency: 'weekly', nextDue: '2024-12-22', status: 'overdue', assignee: '李四' },
  { id: 6, title: '运维报告编写', type: 'report', frequency: 'monthly', nextDue: '2024-12-31', status: 'pending', assignee: '赵六' }
]

// ==================== 待办中心数据 ====================

export const mockTodoList = [
  { id: 1, title: '审批：XX系统上线申请', type: 'approval', source: 'OA系统', priority: 'high', dueDate: '2024-12-19', status: 'pending' },
  { id: 2, title: '填报：本周开发任务进度', type: 'fill', source: '开发任务', priority: 'high', dueDate: '2024-12-20', status: 'pending' },
  { id: 3, title: '确认：例会议题反馈', type: 'confirm', source: '例会管理', priority: 'medium', dueDate: '2024-12-22', status: 'pending' },
  { id: 4, title: '处理：督办事项-信息安全整改进度更新', type: 'process', source: '督办事项', priority: 'high', dueDate: '2024-12-20', status: 'pending' },
  { id: 5, title: '阅读：技术方案评审意见', type: 'read', source: '开发任务', priority: 'medium', dueDate: '2024-12-25', status: 'pending' },
  { id: 6, title: '提交：月度工作报告', type: 'submit', source: '日常工作', priority: 'medium', dueDate: '2024-12-31', status: 'pending' },
  { id: 7, title: '确认：数据迁移方案', type: 'confirm', source: '开发任务', priority: 'high', dueDate: '2024-12-18', status: 'completed' },
  { id: 8, title: '审批：测试环境申请', type: 'approval', source: 'DevOps', priority: 'low', dueDate: '2024-12-25', status: 'pending' }
]

export const mockTodoStats = {
  total: 31,
  byType: { approval: 8, fill: 6, confirm: 5, process: 4, read: 4, submit: 4 },
  byPriority: { high: 10, medium: 14, low: 7 },
  overdueCount: 2
}

// ==================== 登录相关 ====================

export const mockLogin = {
  token: 'eyJhbGciOiJIUzI1NiJ9.mock-token.dept-dashboard',
  userInfo: {
    id: 1,
    username: 'admin',
    name: '管理员',
    deptId: 1,
    deptName: '信息技术部',
    roles: ['admin']
  }
}

/**
 * 模拟 API 请求
 * @param {string} url - 请求路径
 * @param {object} data - 请求数据
 * @returns {Promise} 模拟响应
 */
export function mockRequest(url, data) {
  return new Promise(resolve => {
    setTimeout(() => {
      const mockDataMap = {
        '/api/auth/login': mockLogin,
        '/api/dashboard/kpi': mockDashboardKpi,
        '/api/dashboard/monthly-trend': mockMonthlyTrend,
        '/api/dashboard/task-status-dist': mockTaskStatusDist,
        '/api/dashboard/workload-dist': mockWorkloadDist,
        '/api/dashboard/alerts': mockAlertList,
        '/api/meeting/list': mockMeetingList,
        '/api/meeting/stats': mockMeetingStats,
        '/api/dev-task/list': mockDevTasks,
        '/api/dev-task/stats': mockDevTaskStats,
        '/api/process/list': mockProcessList,
        '/api/process/stats': mockProcessStats,
        '/api/supervision/list': mockSupervisionList,
        '/api/supervision/stats': mockSupervisionStats,
        '/api/routine/list': mockRoutineList,
        '/api/todo/list': mockTodoList,
        '/api/todo/stats': mockTodoStats
      }
      const result = mockDataMap[url] || {}
      resolve({ code: 200, data: result, message: 'success', timestamp: Date.now() })
    }, 300 + Math.random() * 500) // 模拟网络延迟
  })
}
