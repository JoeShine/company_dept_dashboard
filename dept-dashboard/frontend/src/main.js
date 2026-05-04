/**
 * 应用入口文件
 * - 注册 Vue3、Pinia、Router、Ant Design Vue
 * - 引入全局样式
 */
import { createApp } from 'vue'
import { createPinia } from 'pinia'
import Antd from 'ant-design-vue'
import 'ant-design-vue/dist/reset.css'
import App from './App.vue'
import router from './router'
import './styles/global.css'

const app = createApp(App)

// 注册 Pinia 状态管理
app.use(createPinia())

// 注册路由
app.use(router)

// 注册 Ant Design Vue 组件库
app.use(Antd)

app.mount('#app')
