// /*
//  * @Description: 路由配置
//  * @Author: hai-27
//  * @Date: 2020-02-07 16:23:00
//  * @LastEditors: hai-27
//  * @LastEditTime: 2020-02-27 13:58:48
//  */
// import Vue from 'vue'
// import Router from 'vue-router'
//
// Vue.use(Router)
//
// const routes = [
//
//   {
//     path: '/',
//     name: 'Home',
//     component: () => import('../views/Home.vue')
//   },
//   {
//     path: '/collect',
//     name: 'Collect',
//     component: () => import('../views/Collect.vue'),
//     meta: {
//       requireAuth: true // 需要验证登录状态
//     }
//   },
//   {
//     path: '/error',
//     name: 'Error',
//     component: () => import('../components/Error.vue')
//   },
//   {
//     path: '/xinwentongzhidetail/:id',
//     name: 'xinwentongzhidetail',
//     component: () => import('../views/xinwentongzhidetail.vue')
//   },
//   {
//     path: '/xinwentongzhi/:lb',
//     name: 'xinwentongzhi',
//     component: () => import('../views/xinwentongzhi.vue')
//   },
//
//   {
// path: '/yonghuxinxidetail/:id',
// name: 'yonghuxinxidetail',
// component: () => import('../views/yonghuxinxidetail.vue')
// },
// {
// path: '/yonghuxinxilisttp',
// name: 'yonghuxinxilisttp',
// component: () => import('../views/yonghuxinxilisttp.vue')
// },
// {
// path: '/gangweixinxidetail/:id',
// name: 'gangweixinxidetail',
// component: () => import('../views/gangweixinxidetail.vue')
// },
// {
// path: '/gangweixinxilisttp',
// name: 'gangweixinxilisttp',
// component: () => import('../views/gangweixinxilisttp.vue')
// },
// {
// path: '/qiyexinxidetail/:id',
// name: 'qiyexinxidetail',
// component: () => import('../views/qiyexinxidetail.vue')
// },
// {
// path: '/qiyexinxilisttp',
// name: 'qiyexinxilisttp',
// component: () => import('../views/qiyexinxilisttp.vue')
// },
// {
// path: '/jianlixinxidetail/:id',
// name: 'jianlixinxidetail',
// component: () => import('../views/jianlixinxidetail.vue')
// },
// {
// path: '/jianlixinxi',
// name: 'jianlixinxi',
// component: () => import('../views/jianlixinxi.vue'),
// },
// {
// path: '/jianlitoudidetail/:id',
// name: 'jianlitoudidetail',
// component: () => import('../views/jianlitoudidetail.vue')
// },
// {
// path: '/jianlitoudiadd/:id',
// name: 'jianlitoudiadd',
// component: () => import('../views/jianlitoudiadd.vue'),
// meta: {
// requireAuth: true // 需要验证登录状态
// }
// },
//
//
//   {
//     path: '/liuyan',
//     name: 'Liuyan',
//     component: () => import('../views/Liuyan.vue')
//   },
//
//   // 新增：智能岗位推荐页面
//   {
//     path: '/smartrecommendation',
//     name: 'SmartRecommendation',
//     component: () => import('../views/SmartRecommendation.vue')
//   },
//   {
//     path: '/userprofile',
//     name: 'UserProfile',
//     component: () => import('../views/UserProfile.vue'),
//     meta: {
//       requireAuth: true // 需要验证登录状态
//     }
//   },
//
//   //   AIpage
//   {
//     path: '/DoctorPage', // 与代码中跳转的路由一致
//     name: 'DoctorPage',
//     component: () => import('../views/ai/DoctorPage.vue'),
//   }
//
// ]
//
// const router = new Router({
//   // base: '/dist',
//   // mode: 'history',
//   routes
// })
//
// /* 由于Vue-router在3.1之后把$router.push()方法改为了Promise。所以假如没有回调函数，错误信息就会交给全局的路由错误处理。
// vue-router先报了一个Uncaught(in promise)的错误(因为push没加回调) ，然后再点击路由的时候才会触发NavigationDuplicated的错误(路由出现的错误，全局错误处理打印了出来)。*/
// // 禁止全局路由错误处理打印
// const originalPush = Router.prototype.push;
// Router.prototype.push = function push (location, onResolve, onReject) {
//   if (onResolve || onReject)
//     return originalPush.call(this, location, onResolve, onReject)
//   return originalPush.call(this, location).catch(err => err)
// }
//
// export default router





/*
 * @Description: 路由配置
 * @Author: hai-27
 * @Date: 2020-02-07 16:23:00
 * @LastEditors: hai-27
 * @LastEditTime: 2024-04-18 14:00:00
 */
import Vue from 'vue'
import Router from 'vue-router'
// 导入布局组件（核心新增）
import CommonLayout from '../components/CommonLayout.vue'
import BlankLayout from '../components/BlankLayout.vue'

Vue.use(Router)

const routes = [
  // 原有所有页面：挂载到公共布局下（保留原有样式/元素）
  {
    path: '/',
    component: CommonLayout, // 公共布局（显示原有元素）
    children: [
      {
        path: '',
        name: 'Home',
        component: () => import('../views/Home.vue')
      },
      {
        path: '/collect',
        name: 'Collect',
        component: () => import('../views/Collect.vue'),
        meta: {
          requireAuth: true // 需要验证登录状态
        }
      },
      {
        path: '/error',
        name: 'Error',
        component: () => import('../components/Error.vue')
      },
      {
        path: '/xinwentongzhidetail/:id',
        name: 'xinwentongzhidetail',
        component: () => import('../views/xinwentongzhidetail.vue')
      },
      {
        path: '/xinwentongzhi/:lb',
        name: 'xinwentongzhi',
        component: () => import('../views/xinwentongzhi.vue')
      },
      {
        path: '/yonghuxinxidetail/:id',
        name: 'yonghuxinxidetail',
        component: () => import('../views/yonghuxinxidetail.vue')
      },
      {
        path: '/yonghuxinxilisttp',
        name: 'yonghuxinxilisttp',
        component: () => import('../views/yonghuxinxilisttp.vue')
      },
      {
        path: '/gangweixinxidetail/:id',
        name: 'gangweixinxidetail',
        component: () => import('../views/gangweixinxidetail.vue')
      },
      {
        path: '/gangweixinxilisttp',
        name: 'gangweixinxilisttp',
        component: () => import('../views/gangweixinxilisttp.vue')
      },
      {
        path: '/qiyexinxidetail/:id',
        name: 'qiyexinxidetail',
        component: () => import('../views/qiyexinxidetail.vue')
      },
      {
        path: '/qiyexinxilisttp',
        name: 'qiyexinxilisttp',
        component: () => import('../views/qiyexinxilisttp.vue')
      },
      {
        path: '/jianlixinxidetail/:id',
        name: 'jianlixinxidetail',
        component: () => import('../views/jianlixinxidetail.vue')
      },
      {
        path: '/jianlixinxi',
        name: 'jianlixinxi',
        component: () => import('../views/jianlixinxi.vue'),
      },
      {
        path: '/jianlitoudidetail/:id',
        name: 'jianlitoudidetail',
        component: () => import('../views/jianlitoudidetail.vue')
      },
      {
        path: '/jianlitoudiadd/:id',
        name: 'jianlitoudiadd',
        component: () => import('../views/jianlitoudiadd.vue'),
        meta: {
          requireAuth: true // 需要验证登录状态
        }
      },
      {
        path: '/liuyan',
        name: 'Liuyan',
        component: () => import('../views/Liuyan.vue')
      },
      // 新增：智能岗位推荐页面（保留在公共布局）
      {
        path: '/smartrecommendation',
        name: 'SmartRecommendation',
        component: () => import('../views/SmartRecommendation.vue')
      },
      {
        path: '/userprofile',
        name: 'UserProfile',
        component: () => import('../views/UserProfile.vue'),
        meta: {
          requireAuth: true // 需要验证登录状态
        }
      }
    ]
  },
  // AI页面：单独挂载到空白布局（无任何原有元素）
  {
    path: '/DoctorPage',
    component: BlankLayout, // 空白布局（核心修改）
    children: [
      {
        path: '',
        name: 'DoctorPage',
        component: () => import('../views/ai/DoctorPage.vue'),
      }
    ]
  }
]

const router = new Router({
  // base: '/dist',
  // mode: 'history',
  routes
})

/* 由于Vue-router在3.1之后把$router.push()方法改为了Promise。所以假如没有回调函数，错误信息就会交给全局的路由错误处理。
vue-router先报了一个Uncaught(in promise)的错误(因为push没加回调) ，然后再点击路由的时候才会触发NavigationDuplicated的错误(路由出现的错误，全局错误处理打印了出来)。*/
// 禁止全局路由错误处理打印
const originalPush = Router.prototype.push;
Router.prototype.push = function push (location, onResolve, onReject) {
  if (onResolve || onReject)
    return originalPush.call(this, location, onResolve, onReject)
  return originalPush.call(this, location).catch(err => err)
}

export default router