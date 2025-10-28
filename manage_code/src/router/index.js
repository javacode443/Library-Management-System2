	import {
		createRouter,
		createWebHashHistory
	} from 'vue-router'
	import news from '@/views/news/list'
	import tushuguanliyuan from '@/views/tushuguanliyuan/list'
	import tushufenlei from '@/views/tushufenlei/list'
	import tushujieyue from '@/views/tushujieyue/list'
	import tushuguihai from '@/views/tushuguihai/list'
	import storeup from '@/views/storeup/list'
	import config from '@/views/config/list'
	import duzhe from '@/views/duzhe/list'
	import discusstushuxinxi from '@/views/discusstushuxinxi/list'
	import tushuxinxi from '@/views/tushuxinxi/list'
	import tushuguanliyuanRegister from '@/views/tushuguanliyuan/register'
	import tushuguanliyuanCenter from '@/views/tushuguanliyuan/center'

export const routes = [{
		path: '/login',
		name: 'login',
		component: () => import('../views/login.vue')
	},{
		path: '/',
		name: '首页',
		component: () => import('../views/index'),
		children: [{
			path: '/',
			name: '首页',
			component: () => import('../views/HomeView.vue'),
			meta: {
				affix: true
			}
		}, {
			path: '/updatepassword',
			name: '修改密码',
			component: () => import('../views/updatepassword.vue')
		}
		
		,{
			path: '/tushuguanliyuanCenter',
			name: '图书管理员个人中心',
			component: tushuguanliyuanCenter
		}
		,{
			path: '/news',
			name: '图书资讯',
			component: news
		}
		,{
			path: '/tushuguanliyuan',
			name: '图书管理员',
			component: tushuguanliyuan
		}
		,{
			path: '/tushufenlei',
			name: '图书分类',
			component: tushufenlei
		}
		,{
			path: '/tushujieyue',
			name: '图书借阅',
			component: tushujieyue
		}
		,{
			path: '/tushuguihai',
			name: '图书归还',
			component: tushuguihai
		}
		,{
			path: '/storeup',
			name: '我的收藏',
			component: storeup
		}
		,{
			path: '/config',
			name: '轮播图',
			component: config
		}
		,{
			path: '/duzhe',
			name: '读者',
			component: duzhe
		}
		,{
			path: '/discusstushuxinxi',
			name: '图书信息评论',
			component: discusstushuxinxi
		}
		,{
			path: '/tushuxinxi',
			name: '图书信息',
			component: tushuxinxi
		}
		]
	},
	{
		path: '/tushuguanliyuanRegister',
		name: '图书管理员注册',
		component: tushuguanliyuanRegister
	},
]

const router = createRouter({
	history: createWebHashHistory(process.env.BASE_URL),
	routes
})

export default router
