import { createRouter, createWebHashHistory } from 'vue-router'
import index from '../views'
import home from '../views/pages/home.vue'
import login from '../views/pages/login.vue'
import duzheList from '@/views/pages/duzhe/list'
import duzheDetail from '@/views/pages/duzhe/formModel'
import duzheAdd from '@/views/pages/duzhe/formAdd'
import duzheRegister from '@/views/pages/duzhe/register'
import duzheCenter from '@/views/pages/duzhe/center'
import tushufenleiList from '@/views/pages/tushufenlei/list'
import tushufenleiDetail from '@/views/pages/tushufenlei/formModel'
import tushufenleiAdd from '@/views/pages/tushufenlei/formAdd'
import tushuxinxiList from '@/views/pages/tushuxinxi/list'
import tushuxinxiDetail from '@/views/pages/tushuxinxi/formModel'
import tushuxinxiAdd from '@/views/pages/tushuxinxi/formAdd'
import storeupList from '@/views/pages/storeup/list'
import tushujieyueList from '@/views/pages/tushujieyue/list'
import tushujieyueDetail from '@/views/pages/tushujieyue/formModel'
import tushujieyueAdd from '@/views/pages/tushujieyue/formAdd'
import tushuguihaiList from '@/views/pages/tushuguihai/list'
import tushuguihaiDetail from '@/views/pages/tushuguihai/formModel'
import tushuguihaiAdd from '@/views/pages/tushuguihai/formAdd'
import tushuguanliyuanList from '@/views/pages/tushuguanliyuan/list'
import tushuguanliyuanDetail from '@/views/pages/tushuguanliyuan/formModel'
import tushuguanliyuanAdd from '@/views/pages/tushuguanliyuan/formAdd'
import newsList from '@/views/pages/news/list'

const routes = [{
		path: '/',
		redirect: '/index/home'
	},
	{
		path: '/index',
		component: index,
		children: [{
			path: 'home',
			component: home
		}
		, {
			path: 'duzheList',
			component: duzheList
		}, {
			path: 'duzheDetail',
			component: duzheDetail
		}, {
			path: 'duzheAdd',
			component: duzheAdd
		}
		, {
			path: 'duzheCenter',
			component: duzheCenter
		}
		, {
			path: 'tushufenleiList',
			component: tushufenleiList
		}, {
			path: 'tushufenleiDetail',
			component: tushufenleiDetail
		}, {
			path: 'tushufenleiAdd',
			component: tushufenleiAdd
		}
		, {
			path: 'tushuxinxiList',
			component: tushuxinxiList
		}, {
			path: 'tushuxinxiDetail',
			component: tushuxinxiDetail
		}, {
			path: 'tushuxinxiAdd',
			component: tushuxinxiAdd
		}
		, {
			path: 'storeupList',
			component: storeupList
		}
		, {
			path: 'tushujieyueList',
			component: tushujieyueList
		}, {
			path: 'tushujieyueDetail',
			component: tushujieyueDetail
		}, {
			path: 'tushujieyueAdd',
			component: tushujieyueAdd
		}
		, {
			path: 'tushuguihaiList',
			component: tushuguihaiList
		}, {
			path: 'tushuguihaiDetail',
			component: tushuguihaiDetail
		}, {
			path: 'tushuguihaiAdd',
			component: tushuguihaiAdd
		}
		, {
			path: 'tushuguanliyuanList',
			component: tushuguanliyuanList
		}, {
			path: 'tushuguanliyuanDetail',
			component: tushuguanliyuanDetail
		}, {
			path: 'tushuguanliyuanAdd',
			component: tushuguanliyuanAdd
		}
		, {
			path: 'newsList',
			component: newsList
		}
		]
	},
	{
		path: '/login',
		component: login
	}
	,{
		path: '/duzheRegister',
		component: duzheRegister
	}
]

const router = createRouter({
  history: createWebHashHistory(process.env.BASE_URL),
  routes
})

export default router
