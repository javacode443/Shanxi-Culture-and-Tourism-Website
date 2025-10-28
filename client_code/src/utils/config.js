const config = {
    get() {
        return {
            url : process.env.VUE_APP_BASE_API_URL + process.env.VUE_APP_BASE_API + '/',
            name: process.env.VUE_APP_BASE_API,
			menuList:[
				{
					name: '景点信息管理',
					icon: '${frontMenu.fontClass}',
					child:[
						{
							name:'景点信息',
							url:'/index/jingdianxinxiList'
						},
					]
				},
				{
					name: '酒店信息管理',
					icon: '${frontMenu.fontClass}',
					child:[
						{
							name:'酒店信息',
							url:'/index/jiudianxinxiList'
						},
					]
				},
				{
					name: '旅游路线管理',
					icon: '${frontMenu.fontClass}',
					child:[
						{
							name:'旅游攻略',
							url:'/index/lvyougonglveList'
						},
					]
				},
			]
        }
    },
    getProjectName(){
        return {
            projectName: "基于SpringBoot的山西文旅网"
        } 
    }
}
export default config
