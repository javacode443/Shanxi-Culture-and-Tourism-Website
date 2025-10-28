import { createRouter, createWebHashHistory } from 'vue-router'
import index from '../views'
import home from '../views/pages/home.vue'
import login from '../views/pages/login.vue'
import yonghuList from '@/views/pages/yonghu/list'
import yonghuDetail from '@/views/pages/yonghu/formModel'
import yonghuAdd from '@/views/pages/yonghu/formAdd'
import yonghuRegister from '@/views/pages/yonghu/register'
import yonghuCenter from '@/views/pages/yonghu/center'
import jingdianleixingList from '@/views/pages/jingdianleixing/list'
import jingdianleixingDetail from '@/views/pages/jingdianleixing/formModel'
import jingdianleixingAdd from '@/views/pages/jingdianleixing/formAdd'
import jingdianxinxiList from '@/views/pages/jingdianxinxi/list'
import jingdianxinxiDetail from '@/views/pages/jingdianxinxi/formModel'
import jingdianxinxiAdd from '@/views/pages/jingdianxinxi/formAdd'
import storeupList from '@/views/pages/storeup/list'
import jiudianleixingList from '@/views/pages/jiudianleixing/list'
import jiudianleixingDetail from '@/views/pages/jiudianleixing/formModel'
import jiudianleixingAdd from '@/views/pages/jiudianleixing/formAdd'
import jiudianxinxiList from '@/views/pages/jiudianxinxi/list'
import jiudianxinxiDetail from '@/views/pages/jiudianxinxi/formModel'
import jiudianxinxiAdd from '@/views/pages/jiudianxinxi/formAdd'
import jiudianyudingList from '@/views/pages/jiudianyuding/list'
import jiudianyudingDetail from '@/views/pages/jiudianyuding/formModel'
import jiudianyudingAdd from '@/views/pages/jiudianyuding/formAdd'
import lvyougonglveList from '@/views/pages/lvyougonglve/list'
import lvyougonglveDetail from '@/views/pages/lvyougonglve/formModel'
import lvyougonglveAdd from '@/views/pages/lvyougonglve/formAdd'
import gonglveleixingList from '@/views/pages/gonglveleixing/list'
import gonglveleixingDetail from '@/views/pages/gonglveleixing/formModel'
import gonglveleixingAdd from '@/views/pages/gonglveleixing/formAdd'
import yunyingshangList from '@/views/pages/yunyingshang/list'
import yunyingshangDetail from '@/views/pages/yunyingshang/formModel'
import yunyingshangAdd from '@/views/pages/yunyingshang/formAdd'
import menpiaogoumaiList from '@/views/pages/menpiaogoumai/list'
import menpiaogoumaiDetail from '@/views/pages/menpiaogoumai/formModel'
import menpiaogoumaiAdd from '@/views/pages/menpiaogoumai/formAdd'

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
			path: 'yonghuList',
			component: yonghuList
		}, {
			path: 'yonghuDetail',
			component: yonghuDetail
		}, {
			path: 'yonghuAdd',
			component: yonghuAdd
		}
		, {
			path: 'yonghuCenter',
			component: yonghuCenter
		}
		, {
			path: 'jingdianleixingList',
			component: jingdianleixingList
		}, {
			path: 'jingdianleixingDetail',
			component: jingdianleixingDetail
		}, {
			path: 'jingdianleixingAdd',
			component: jingdianleixingAdd
		}
		, {
			path: 'jingdianxinxiList',
			component: jingdianxinxiList
		}, {
			path: 'jingdianxinxiDetail',
			component: jingdianxinxiDetail
		}, {
			path: 'jingdianxinxiAdd',
			component: jingdianxinxiAdd
		}
		, {
			path: 'storeupList',
			component: storeupList
		}
		, {
			path: 'jiudianleixingList',
			component: jiudianleixingList
		}, {
			path: 'jiudianleixingDetail',
			component: jiudianleixingDetail
		}, {
			path: 'jiudianleixingAdd',
			component: jiudianleixingAdd
		}
		, {
			path: 'jiudianxinxiList',
			component: jiudianxinxiList
		}, {
			path: 'jiudianxinxiDetail',
			component: jiudianxinxiDetail
		}, {
			path: 'jiudianxinxiAdd',
			component: jiudianxinxiAdd
		}
		, {
			path: 'jiudianyudingList',
			component: jiudianyudingList
		}, {
			path: 'jiudianyudingDetail',
			component: jiudianyudingDetail
		}, {
			path: 'jiudianyudingAdd',
			component: jiudianyudingAdd
		}
		, {
			path: 'lvyougonglveList',
			component: lvyougonglveList
		}, {
			path: 'lvyougonglveDetail',
			component: lvyougonglveDetail
		}, {
			path: 'lvyougonglveAdd',
			component: lvyougonglveAdd
		}
		, {
			path: 'gonglveleixingList',
			component: gonglveleixingList
		}, {
			path: 'gonglveleixingDetail',
			component: gonglveleixingDetail
		}, {
			path: 'gonglveleixingAdd',
			component: gonglveleixingAdd
		}
		, {
			path: 'yunyingshangList',
			component: yunyingshangList
		}, {
			path: 'yunyingshangDetail',
			component: yunyingshangDetail
		}, {
			path: 'yunyingshangAdd',
			component: yunyingshangAdd
		}
		, {
			path: 'menpiaogoumaiList',
			component: menpiaogoumaiList
		}, {
			path: 'menpiaogoumaiDetail',
			component: menpiaogoumaiDetail
		}, {
			path: 'menpiaogoumaiAdd',
			component: menpiaogoumaiAdd
		}
		]
	},
	{
		path: '/login',
		component: login
	}
	,{
		path: '/yonghuRegister',
		component: yonghuRegister
	}
]

const router = createRouter({
  history: createWebHashHistory(process.env.BASE_URL),
  routes
})

export default router
