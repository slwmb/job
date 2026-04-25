<!--<template id="page-top" data-spy="scroll" data-target=".navbar-fixed-top">-->
<!--  <div>-->
<!--    &lt;!&ndash; Navigation &ndash;&gt;-->
<!--    <nav class="jobsfactory-navbar" role="navigation">-->
<!--      <div class="nav-container">-->
<!--        <div class="nav-brand">-->
<!--          <a href="#page-top">网上求职招聘</a>-->
<!--        </div>-->

<!--        <div class="nav-menu">-->
<!--          <ul class="nav-links">-->
<!--            <li class="nav-item"><a href="/">网站首页</a></li>-->
<!--            <li class="nav-item dropdown">-->
<!--              <a>企业信息</a>-->
<!--              <ul class="dropdown-menu">-->
<!--                <li><router-link :to="`/qiyexinxilisttp/`">企业信息</router-link></li>-->
<!--              </ul>-->
<!--            </li>-->
<!--            <li class="nav-item dropdown">-->
<!--              <a>简历信息</a>-->
<!--              <ul class="dropdown-menu">-->
<!--                <li><router-link :to="`/jianlixinxi/`">简历信息</router-link></li>-->
<!--              </ul>-->
<!--            </li>-->
<!--            <li class="nav-item dropdown">-->
<!--              <a>岗位信息</a>-->
<!--              <ul class="dropdown-menu">-->
<!--                <li><router-link :to="`/gangweixinxilisttp/`">岗位信息</router-link></li>-->
<!--              </ul>-->
<!--            </li>-->
<!--            <li class="nav-item dropdown">-->
<!--              <a>站内信息</a>-->
<!--              <ul class="dropdown-menu">-->
<!--                <li><router-link :to="`/xinwentongzhi/就业指导/`">就业指导</router-link></li>-->
<!--                <li><router-link :to="`/xinwentongzhi/创新创业/`">创新创业</router-link></li>-->
<!--              </ul>-->
<!--            </li>-->
<!--            <li class="nav-item dropdown">-->
<!--              <a>交流中心</a>-->
<!--              <ul class="dropdown-menu">-->
<!--                <li><router-link :to="`/Liuyan/`">交流中心</router-link></li>-->
<!--              </ul>-->
<!--            </li>-->
<!--          </ul>-->
<!--        </div>-->

<!--        <div class="nav-auth">-->
<!--          <div v-if="!this.$store.getters.getUser">-->
<!--            <el-button type="text" @click="login" class="auth-btn login-btn">-->
<!--              <i class="fa fa-sign-in"></i> 登录-->
<!--            </el-button>-->
<!--            <el-button type="text" @click="register = true" class="auth-btn signup-btn">-->
<!--              <i class="fa fa-user-plus"></i> 注册-->
<!--            </el-button>-->
<!--          </div>-->
<!--          <div v-else class="user-info">-->
<!--            <span class="welcome-text">欢迎 {{ username }} [{{ cx }}]</span>-->
<!--            <el-button type="text" @click="goToCollect" class="auth-btn collect-btn">-->
<!--              <i class="fa fa-heart"></i> 我的收藏-->
<!--            </el-button>-->
<!--            <el-button type="text" @click="goToProfile" class="auth-btn profile-btn">-->
<!--              <i class="fa fa-user-circle"></i> 个人中心-->
<!--            </el-button>-->
<!--            <el-button type="text" @click="logout" class="auth-btn logout-btn">-->
<!--              <i class="fa fa-sign-out"></i> 退出-->
<!--            </el-button>-->
<!--          </div>-->
<!--        </div>-->
<!--      </div>-->
<!--    </nav>-->

<!--    &lt;!&ndash; Hero Section &ndash;&gt;-->
<!--    <header class="hero-section">-->
<!--      <div class="wave-divider"></div>-->
<!--      <div class="hero-container">-->
<!--        <div class="hero-content">-->
<!--          <div class="hero-left">-->
<!--            <h1 class="hero-title">开始构建您的职业生涯</h1>-->
<!--            <div class="search-section">-->
<!--              <div class="search-form">-->
<!--                <div class="search-input-group">-->
<!--                  <button class="smart-recommend-btn" @click="goToSmartRecommendation">-->
<!--                    <i class="fa fa-magic"></i>-->
<!--                    智能岗位推荐-->
<!--                  </button>-->
<!--                </div>-->
<!--              </div>-->
<!--              <p class="job-count">我们提供 <strong>2,989</strong> 个职位空缺！</p>-->
<!--            </div>-->
<!--          </div>-->
<!--          <div class="hero-right">-->
<!--            <img src="./assets/images/home-1.png" alt="团队协作" class="hero-image">-->
<!--          </div>-->
<!--        </div>-->
<!--      </div>-->
<!--    </header>-->

<!--    &lt;!&ndash; 定义波浪形裁剪路径的SVG &ndash;&gt;-->
<!--    <svg width="0" height="0" style="position: absolute;">-->
<!--      <defs>-->
<!--        &lt;!&ndash; 波浪形裁剪路径 &ndash;&gt;-->
<!--        <clipPath id="waveClip" clipPathUnits="objectBoundingBox">-->
<!--          <path d="M0,0 -->
<!--                   C0.2,0.3 0.4,0.1 0.6,0.4 -->
<!--                   C0.8,0.7 0.9,0.2 1,0.5 -->
<!--                   L1,1 L0,1 Z" -->
<!--                transform="scale(1, 1) translate(0, -0.1)" />-->
<!--        </clipPath>-->
<!--      </defs>-->
<!--    </svg>-->

<!--    &lt;!&ndash; 登录模块 &ndash;&gt;-->
<!--    <MyLogin></MyLogin>-->
<!--    &lt;!&ndash; 注册模块 &ndash;&gt;-->
<!--    <MyRegister :register="register" @fromChild="isRegister"></MyRegister>-->

<!--    &lt;!&ndash; 主要区域容器 &ndash;&gt;-->
<!--    <el-main>-->
<!--      <keep-alive>-->
<!--        <router-view></router-view>-->
<!--      </keep-alive>-->
<!--    </el-main>-->
<!--    &lt;!&ndash; 主要区域容器END &ndash;&gt;-->

<!--    <div id="contact" class="modern-footer">-->
<!--      <div class="footer-container">-->
<!--        <div class="footer-content">-->
<!--          <div class="footer-section">-->
<!--            <h2 class="footer-title">联系我们</h2>-->
<!--            <div class="contact-info">-->
<!--              <div class="contact-item">-->
<!--                <i class="fa fa-map-marker"></i>-->
<!--                <div class="contact-details">-->
<!--                  <h4>地址</h4>-->
<!--                  <p>XXxxxxxXXX弄XX号</p>-->
<!--                </div>-->
<!--              </div>-->
<!--              <div class="contact-item">-->
<!--                <i class="fa fa-envelope-o"></i>-->
<!--                <div class="contact-details">-->
<!--                  <h4>邮箱</h4>-->
<!--                  <p>xxxxxx@qq.com</p>-->
<!--                </div>-->
<!--              </div>-->
<!--              <div class="contact-item">-->
<!--                <i class="fa fa-phone"></i>-->
<!--                <div class="contact-details">-->
<!--                  <h4>QQ</h4>-->
<!--                  <p>xxxxx</p>-->
<!--                </div>-->
<!--              </div>-->
<!--            </div>-->
<!--          </div>-->
<!--        </div>-->
<!--        <div class="footer-bottom">-->
<!--          <p>&copy; 2024 网上求职招聘. 保留所有权利.</p>-->
<!--        </div>-->
<!--      </div>-->
<!--    </div>-->
<!--  </div>-->

<!--</template>-->

<!--<script>-->
<!--import {mapActions} from "vuex";-->
<!--import {mapGetters} from "vuex";-->

<!--export default {-->
<!--  beforeUpdate() {-->
<!--    this.activeIndex = this.$route.path;-->
<!--  },-->
<!--  data() {-->
<!--    return {-->
<!--      activeIndex: "", // 头部导航栏选中的标签-->
<!--      search: "", // 搜索条件-->
<!--      register: false, // 是否显示注册组件-->
<!--      visible: false, // 是否退出登录-->
<!--      username: '',-->
<!--      cx: '',-->
<!--    };-->
<!--  },-->
<!--  created() {-->
<!--    // 获取浏览器localStorage，判断用户是否已经登录-->
<!--    if (localStorage.getItem("user")) {-->
<!--      // 如果已经登录，设置vuex登录状态-->
<!--      this.setUser(JSON.parse(localStorage.getItem("user")));-->
<!--      this.username = localStorage.getItem("username");-->
<!--      this.cx = localStorage.getItem("cx");-->
<!--    }-->
<!--    console.log(this.$store.getters.getUser)-->
<!--  },-->
<!--  computed: {-->
<!--    ...mapGetters(["getUser", "getNum"])-->
<!--  },-->
<!--  watch: {},-->
<!--  methods: {-->
<!--    ...mapActions(["setUser", "setShowLogin", "setShoppingCart"]),-->
<!--    login() {-->
<!--      // 点击登录按钮, 通过更改vuex的showLogin值显示登录组件-->
<!--      this.setShowLogin(true);-->
<!--    },-->
<!--    hsghoutai() {-->
<!--      const w = window.open("about:blank");-->
<!--      w.location.href = 'http://localhost:9999/#/';-->
<!--    },-->
<!--    // 退出登录-->
<!--    logout() {-->
<!--      this.visible = false;-->
<!--      // 清空本地登录信息-->
<!--      localStorage.setItem("user", "");-->
<!--      // 清空vuex登录信息-->
<!--      this.setUser("");-->
<!--      this.notifySucceed("成功退出登录");-->
<!--    },-->
<!--    // 接收注册子组件传过来的数据-->
<!--    isRegister(val) {-->
<!--      this.register = val;-->
<!--    },-->
<!--    -->
<!--    // 跳转到岗位详情-->
<!--    goToJobDetail(jobId) {-->
<!--      this.$router.push(`/gangweixinxidetail/${jobId}`);-->
<!--    },-->
<!--    goToSmartRecommendation() {-->
<!--      this.$router.push('/smartrecommendation');-->
<!--    },-->
<!--    goToCollect() {-->
<!--      this.$router.push('/Collect');-->
<!--    },-->
<!--    goToProfile() {-->
<!--      this.$router.push('/userprofile');-->
<!--    }-->
<!--  }-->
<!--};-->
<!--</script>-->

<!--<style>-->
<!--/* 全局CSS */-->
<!--* {-->
<!--  padding: 0;-->
<!--  margin: 0;-->
<!--  list-style: none;-->
<!--  font-size: 14px;-->
<!--}-->

<!--#app .el-header {-->
<!--  padding: 0;-->
<!--}-->

<!--#app .el-main {-->
<!--  min-height: 300px;-->
<!--  padding: 20px 0;-->
<!--}-->

<!--#app .el-footer {-->
<!--  padding: 0;-->
<!--}-->

<!--a,-->
<!--a:hover {-->
<!--  text-decoration: none;-->
<!--}-->

<!--/* 导航栏样式 */-->
<!--.jobsfactory-navbar {-->
<!--  background: white;-->
<!--  box-shadow: 0 2px 10px rgba(0,0,0,0.1);-->
<!--  position: fixed;-->
<!--  top: 0;-->
<!--  left: 0;-->
<!--  right: 0;-->
<!--  z-index: 1000;-->
<!--  height: 70px;-->
<!--}-->

<!--.nav-container {-->
<!--  max-width: 1200px;-->
<!--  margin: 0 auto;-->
<!--  display: flex;-->
<!--  align-items: center;-->
<!--  justify-content: space-between;-->
<!--  height: 100%;-->
<!--  padding: 0 20px;-->
<!--}-->

<!--.nav-brand a {-->
<!--  font-size: 24px;-->
<!--  font-weight: bold;-->
<!--  color: #2563eb;-->
<!--  text-decoration: none;-->
<!--}-->

<!--.nav-menu {-->
<!--  flex: 1;-->
<!--  margin-left: 60px;-->
<!--}-->

<!--.nav-links {-->
<!--  display: flex;-->
<!--  list-style: none;-->
<!--  margin: 0;-->
<!--  padding: 0;-->
<!--}-->

<!--.nav-item {-->
<!--  position: relative;-->
<!--  margin: 0 20px;-->
<!--}-->

<!--.nav-item a {-->
<!--  color: #333;-->
<!--  font-weight: 500;-->
<!--  padding: 10px 0;-->
<!--  display: block;-->
<!--  transition: color 0.3s ease;-->
<!--}-->

<!--.nav-item a:hover {-->
<!--  color: #2563eb;-->
<!--}-->

<!--.dropdown-menu {-->
<!--  position: absolute;-->
<!--  top: 100%;-->
<!--  left: 0;-->
<!--  background: white;-->
<!--  box-shadow: 0 4px 12px rgba(0,0,0,0.15);-->
<!--  border-radius: 8px;-->
<!--  min-width: 150px;-->
<!--  opacity: 0;-->
<!--  visibility: hidden;-->
<!--  transform: translateY(-10px);-->
<!--  transition: all 0.3s ease;-->
<!--  list-style: none;-->
<!--  padding: 8px 0;-->
<!--}-->

<!--.nav-item:hover .dropdown-menu {-->
<!--  opacity: 1;-->
<!--  visibility: visible;-->
<!--  transform: translateY(0);-->
<!--}-->

<!--.dropdown-menu li a {-->
<!--  padding: 8px 20px;-->
<!--  color: #333;-->
<!--  font-size: 14px;-->
<!--}-->

<!--.dropdown-menu li a:hover {-->
<!--  background: #f8f9fa;-->
<!--  color: #2563eb;-->
<!--}-->

<!--.nav-auth {-->
<!--  display: flex;-->
<!--  align-items: center;-->
<!--  gap: 15px;-->
<!--}-->

<!--.auth-btn {-->
<!--  border: none;-->
<!--  padding: 8px 20px;-->
<!--  border-radius: 6px;-->
<!--  font-weight: 500;-->
<!--  cursor: pointer;-->
<!--  transition: all 0.3s ease;-->
<!--  text-decoration: none;-->
<!--  display: inline-flex;-->
<!--  align-items: center;-->
<!--  gap: 5px;-->
<!--}-->

<!--.login-btn {-->
<!--  background: white;-->
<!--  color: #333;-->
<!--  border: 1px solid #e5e7eb;-->
<!--}-->

<!--.login-btn:hover {-->
<!--  background: #f8f9fa;-->
<!--  color: #2563eb;-->
<!--}-->

<!--.signup-btn {-->
<!--  background: #2563eb;-->
<!--  color: white;-->
<!--}-->

<!--.signup-btn:hover {-->
<!--  background: #1d4ed8;-->
<!--}-->

<!--.collect-btn {-->
<!--  background: #ef4444;-->
<!--  color: white;-->
<!--}-->

<!--.collect-btn:hover {-->
<!--  background: #dc2626;-->
<!--}-->

<!--.profile-btn {-->
<!--  background: #ef4444;-->
<!--  color: white;-->
<!--}-->

<!--.profile-btn:hover {-->
<!--  background: #dc2626;-->
<!--}-->

<!--.logout-btn {-->
<!--  background: #ef4444;-->
<!--  color: white;-->
<!--}-->

<!--.logout-btn:hover {-->
<!--  background: #dc2626;-->
<!--}-->

<!--.user-info {-->
<!--  display: flex;-->
<!--  align-items: center;-->
<!--  gap: 15px;-->
<!--}-->

<!--.welcome-text {-->
<!--  color: #333;-->
<!--  font-size: 14px;-->
<!--}-->

<!--/* Hero Section 样式 */-->
<!--.hero-section {-->
<!--  position: relative;-->
<!--  padding: 120px 0 80px;-->
<!--  min-height: 600px;-->
<!--  display: flex;-->
<!--  align-items: center;-->
<!--  overflow: hidden;-->
<!--}-->

<!--.hero-section::before {-->
<!--  content: '';-->
<!--  position: absolute;-->
<!--  top: 0;-->
<!--  left: 0;-->
<!--  width: 50%;-->
<!--  height: 100%;-->
<!--  background: white;-->
<!--  z-index: 1;-->
<!--}-->

<!--.hero-section::after {-->
<!--  content: '';-->
<!--  position: absolute;-->
<!--  top: 0;-->
<!--  right: 0;-->
<!--  width: 50%;-->
<!--  height: 100%;-->
<!--  background: #2563eb;-->
<!--  z-index: 1;-->
<!--}-->

<!--/* 波浪分隔线 */-->
<!--.hero-section .wave-divider {-->
<!--  position: absolute;-->
<!--  top: 0;-->
<!--  left: 0;-->
<!--  width: 100%;-->
<!--  height: 100%;-->
<!--  background: white;-->
<!--  z-index: 2;-->
<!--  clip-path: url(#waveClip);-->
<!--}-->

<!--.hero-container {-->
<!--  max-width: 1200px;-->
<!--  margin: 0 auto;-->
<!--  padding: 0 20px;-->
<!--  position: relative;-->
<!--  z-index: 3;-->
<!--}-->

<!--.hero-content {-->
<!--  display: grid;-->
<!--  grid-template-columns: 1fr 1fr;-->
<!--  gap: 60px;-->
<!--  align-items: center;-->
<!--}-->

<!--.hero-left {-->
<!--  padding-right: 40px;-->
<!--}-->

<!--.hero-title {-->
<!--  font-size: 48px;-->
<!--  font-weight: bold;-->
<!--  color: #1e293b;-->
<!--  margin-bottom: 30px;-->
<!--  line-height: 1.2;-->
<!--}-->

<!--.search-section {-->
<!--  margin-top: 40px;-->
<!--}-->

<!--.search-form {-->
<!--  margin-bottom: 20px;-->
<!--}-->

<!--.search-input-group {-->
<!--  display: flex;-->
<!--  justify-content: center;-->
<!--  background: white;-->
<!--  border-radius: 12px;-->
<!--  padding: 8px;-->
<!--  box-shadow: 0 4px 12px rgba(0,0,0,0.1);-->
<!--}-->

<!--.smart-recommend-btn {-->
<!--  background: linear-gradient(135deg, #2563eb 0%, #3b82f6 100%);-->
<!--  color: white;-->
<!--  border: none;-->
<!--  padding: 16px 32px;-->
<!--  border-radius: 10px;-->
<!--  cursor: pointer;-->
<!--  transition: all 0.3s ease;-->
<!--  display: flex;-->
<!--  align-items: center;-->
<!--  justify-content: center;-->
<!--  gap: 10px;-->
<!--  font-size: 16px;-->
<!--  font-weight: 600;-->
<!--  box-shadow: 0 4px 15px rgba(37, 99, 235, 0.3);-->
<!--  min-width: 200px;-->
<!--}-->

<!--.smart-recommend-btn:hover {-->
<!--  background: linear-gradient(135deg, #1d4ed8 0%, #2563eb 100%);-->
<!--  transform: translateY(-2px);-->
<!--  box-shadow: 0 6px 20px rgba(37, 99, 235, 0.4);-->
<!--}-->

<!--.smart-recommend-btn i {-->
<!--  font-size: 18px;-->
<!--}-->

<!--.input-wrapper {-->
<!--  flex: 1;-->
<!--  position: relative;-->
<!--  display: flex;-->
<!--  align-items: center;-->
<!--}-->

<!--.input-wrapper i {-->
<!--  position: absolute;-->
<!--  left: 12px;-->
<!--  color: #6b7280;-->
<!--  font-size: 14px;-->
<!--}-->

<!--.search-input {-->
<!--  width: 100%;-->
<!--  padding: 12px 12px 12px 35px;-->
<!--  border: none;-->
<!--  outline: none;-->
<!--  font-size: 14px;-->
<!--  background: transparent;-->
<!--}-->

<!--.search-input::placeholder {-->
<!--  color: #9ca3af;-->
<!--}-->

<!--.input-wrapper:last-child i:last-child {-->
<!--  position: absolute;-->
<!--  right: 12px;-->
<!--  left: auto;-->
<!--  cursor: pointer;-->
<!--}-->

<!--.search-btn {-->
<!--  background: #2563eb;-->
<!--  color: white;-->
<!--  border: none;-->
<!--  padding: 12px 20px;-->
<!--  border-radius: 8px;-->
<!--  cursor: pointer;-->
<!--  transition: background 0.3s ease;-->
<!--  display: flex;-->
<!--  align-items: center;-->
<!--  justify-content: center;-->
<!--}-->

<!--.search-btn:hover {-->
<!--  background: #1d4ed8;-->
<!--}-->

<!--.job-count {-->
<!--  color: #6b7280;-->
<!--  font-size: 16px;-->
<!--  margin-top: 15px;-->
<!--}-->

<!--.job-count strong {-->
<!--  color: #2563eb;-->
<!--  font-weight: bold;-->
<!--}-->

<!--.hero-right {-->
<!--  display: flex;-->
<!--  justify-content: center;-->
<!--  align-items: center;-->
<!--}-->

<!--.hero-image {-->
<!--  max-width: 100%;-->
<!--  height: auto;-->
<!--}-->

<!--/* 响应式设计 */-->
<!--@media (max-width: 768px) {-->
<!--  .nav-container {-->
<!--    padding: 0 15px;-->
<!--  }-->
<!--  -->
<!--  .nav-menu {-->
<!--    display: none;-->
<!--  }-->
<!--  -->
<!--  .hero-content {-->
<!--    grid-template-columns: 1fr;-->
<!--    gap: 40px;-->
<!--  }-->
<!--  -->
<!--  .hero-left {-->
<!--    padding-right: 0;-->
<!--    text-align: center;-->
<!--  }-->
<!--  -->
<!--  .hero-title {-->
<!--    font-size: 36px;-->
<!--  }-->
<!--  -->
<!--  .search-input-group {-->
<!--    justify-content: center;-->
<!--  }-->
<!--  -->
<!--  .smart-recommend-btn {-->
<!--    min-width: 180px;-->
<!--    padding: 14px 28px;-->
<!--    font-size: 15px;-->
<!--  }-->
<!--}-->

<!--/* 保留原有的其他样式 */-->
<!--.newsline TD {-->
<!--  LINE-HEIGHT: 25px;-->
<!--  BORDER-BOTTOM: #c9c9c9 1px dashed;-->
<!--  text-align: left;-->
<!--}-->

<!--.newsline TD A:link {-->
<!--  COLOR: #000-->
<!--}-->

<!--.newsline TD A:visited {-->
<!--  COLOR: #000-->
<!--}-->

<!--.newsline TD A:hover {-->
<!--  COLOR: #000-->
<!--}-->

<!--.newsline TD A:active {-->
<!--  COLOR: #000-->
<!--}-->

<!--/* 现代页脚样式 */-->
<!--.modern-footer {-->
<!--  background: #1e293b;-->
<!--  color: white;-->
<!--  padding: 60px 0 20px;-->
<!--}-->

<!--.footer-container {-->
<!--  max-width: 1200px;-->
<!--  margin: 0 auto;-->
<!--  padding: 0 20px;-->
<!--}-->

<!--.footer-content {-->
<!--  display: flex;-->
<!--  justify-content: center;-->
<!--  margin-bottom: 40px;-->
<!--}-->

<!--.footer-section {-->
<!--  text-align: center;-->
<!--  width: 100%;-->
<!--}-->

<!--.footer-title {-->
<!--  font-size: 32px;-->
<!--  font-weight: bold;-->
<!--  margin-bottom: 30px;-->
<!--  color: white;-->
<!--}-->

<!--.contact-info {-->
<!--  display: flex;-->
<!--  justify-content: center;-->
<!--  gap: 30px;-->
<!--  margin-top: 30px;-->
<!--  flex-wrap: wrap;-->
<!--}-->

<!--.contact-item {-->
<!--  display: flex;-->
<!--  align-items: center;-->
<!--  justify-content: center;-->
<!--  gap: 15px;-->
<!--  padding: 20px;-->
<!--  background: rgba(255, 255, 255, 0.05);-->
<!--  border-radius: 12px;-->
<!--  transition: all 0.3s ease;-->
<!--  min-width: 200px;-->
<!--}-->

<!--.contact-item:hover {-->
<!--  background: rgba(255, 255, 255, 0.1);-->
<!--  transform: translateY(-2px);-->
<!--}-->

<!--.contact-item i {-->
<!--  font-size: 24px;-->
<!--  color: #2563eb;-->
<!--  width: 40px;-->
<!--  height: 40px;-->
<!--  display: flex;-->
<!--  align-items: center;-->
<!--  justify-content: center;-->
<!--  background: rgba(37, 99, 235, 0.1);-->
<!--  border-radius: 50%;-->
<!--}-->

<!--.contact-details h4 {-->
<!--  font-size: 16px;-->
<!--  font-weight: 600;-->
<!--  margin-bottom: 5px;-->
<!--  color: #e2e8f0;-->
<!--}-->

<!--.contact-details p {-->
<!--  font-size: 14px;-->
<!--  color: #94a3b8;-->
<!--  margin: 0;-->
<!--}-->

<!--.footer-bottom {-->
<!--  text-align: center;-->
<!--  padding-top: 30px;-->
<!--  border-top: 1px solid rgba(255, 255, 255, 0.1);-->
<!--}-->

<!--.footer-bottom p {-->
<!--  color: #64748b;-->
<!--  font-size: 14px;-->
<!--  margin: 0;-->
<!--}-->

<!--/* 响应式设计 */-->
<!--@media (max-width: 768px) {-->
<!--  .contact-info {-->
<!--    flex-direction: column;-->
<!--    align-items: center;-->
<!--    gap: 20px;-->
<!--  }-->
<!--  -->
<!--  .contact-item {-->
<!--    flex-direction: row;-->
<!--    text-align: left;-->
<!--    gap: 15px;-->
<!--    width: 100%;-->
<!--    max-width: 300px;-->
<!--  }-->
<!--  -->
<!--  .footer-title {-->
<!--    font-size: 28px;-->
<!--  }-->
<!--}-->
<!--</style>-->




<!--<template id="page-top" data-spy="scroll" data-target=".navbar-fixed-top">-->
<!--  <div>-->
<!--    &lt;!&ndash; Navigation &ndash;&gt;-->
<!--    <nav class="jobsfactory-navbar" role="navigation">-->
<!--      <div class="nav-container">-->
<!--        <div class="nav-brand">-->
<!--          <a href="#page-top">网上求职招聘</a>-->
<!--        </div>-->

<!--        <div class="nav-menu">-->
<!--          <ul class="nav-links">-->
<!--            <li class="nav-item"><a href="/">网站首页</a></li>-->
<!--            <li class="nav-item dropdown">-->
<!--              <a>企业信息</a>-->
<!--              <ul class="dropdown-menu">-->
<!--                <li><router-link :to="`/qiyexinxilisttp/`">企业信息</router-link></li>-->
<!--              </ul>-->
<!--            </li>-->
<!--            <li class="nav-item dropdown">-->
<!--              <a>简历信息</a>-->
<!--              <ul class="dropdown-menu">-->
<!--                <li><router-link :to="`/jianlixinxi/`">简历信息</router-link></li>-->
<!--              </ul>-->
<!--            </li>-->
<!--            <li class="nav-item dropdown">-->
<!--              <a>岗位信息</a>-->
<!--              <ul class="dropdown-menu">-->
<!--                <li><router-link :to="`/gangweixinxilisttp/`">岗位信息</router-link></li>-->
<!--              </ul>-->
<!--            </li>-->
<!--            <li class="nav-item dropdown">-->
<!--              <a>站内信息</a>-->
<!--              <ul class="dropdown-menu">-->
<!--                <li><router-link :to="`/xinwentongzhi/就业指导/`">就业指导</router-link></li>-->
<!--                <li><router-link :to="`/xinwentongzhi/创新创业/`">创新创业</router-link></li>-->
<!--              </ul>-->
<!--            </li>-->
<!--            <li class="nav-item dropdown">-->
<!--              <a>交流中心</a>-->
<!--              <ul class="dropdown-menu">-->
<!--                <li><router-link :to="`/Liuyan/`">交流中心</router-link></li>-->
<!--              </ul>-->
<!--            </li>-->
<!--            &lt;!&ndash; 新增AI导航项 &ndash;&gt;-->
<!--            <li class="nav-item">-->
<!--              <a @click="goToAIPage" class="ai-nav-btn">AI智能助手</a>-->
<!--            </li>-->
<!--          </ul>-->
<!--        </div>-->

<!--        <div class="nav-auth">-->
<!--          <div v-if="!this.$store.getters.getUser">-->
<!--            <el-button type="text" @click="login" class="auth-btn login-btn">-->
<!--              <i class="fa fa-sign-in"></i> 登录-->
<!--            </el-button>-->
<!--            <el-button type="text" @click="register = true" class="auth-btn signup-btn">-->
<!--              <i class="fa fa-user-plus"></i> 注册-->
<!--            </el-button>-->
<!--          </div>-->
<!--          <div v-else class="user-info">-->
<!--            <span class="welcome-text">欢迎 {{ username }} [{{ cx }}]</span>-->
<!--            <el-button type="text" @click="goToCollect" class="auth-btn collect-btn">-->
<!--              <i class="fa fa-heart"></i> 我的收藏-->
<!--            </el-button>-->
<!--            <el-button type="text" @click="goToProfile" class="auth-btn profile-btn">-->
<!--              <i class="fa fa-user-circle"></i> 个人中心-->
<!--            </el-button>-->
<!--            <el-button type="text" @click="logout" class="auth-btn logout-btn">-->
<!--              <i class="fa fa-sign-out"></i> 退出-->
<!--            </el-button>-->
<!--          </div>-->
<!--        </div>-->
<!--      </div>-->
<!--    </nav>-->

<!--    &lt;!&ndash; Hero Section &ndash;&gt;-->
<!--    <header class="hero-section">-->
<!--      <div class="wave-divider"></div>-->
<!--      <div class="hero-container">-->
<!--        <div class="hero-content">-->
<!--          <div class="hero-left">-->
<!--            <h1 class="hero-title">开始构建您的职业生涯</h1>-->
<!--            <div class="search-section">-->
<!--              <div class="search-form">-->
<!--                <div class="search-input-group">-->
<!--                  <button class="smart-recommend-btn" @click="goToSmartRecommendation">-->
<!--                    <i class="fa fa-magic"></i>-->
<!--                    智能岗位推荐-->
<!--                  </button>-->
<!--                  &lt;!&ndash; 新增AI功能按钮 &ndash;&gt;-->
<!--                  <button class="ai-function-btn" @click="goToAIPage">-->
<!--                    <i class="fa fa-robot"></i>-->
<!--                    AI智能求职助手-->
<!--                  </button>-->
<!--                </div>-->
<!--              </div>-->
<!--              <p class="job-count">我们提供 <strong>2,989</strong> 个职位空缺！</p>-->
<!--            </div>-->
<!--          </div>-->
<!--          <div class="hero-right">-->
<!--            <img src="./assets/images/home-1.png" alt="团队协作" class="hero-image">-->
<!--          </div>-->
<!--        </div>-->
<!--      </div>-->
<!--    </header>-->

<!--    &lt;!&ndash; 定义波浪形裁剪路径的SVG &ndash;&gt;-->
<!--    <svg width="0" height="0" style="position: absolute;">-->
<!--      <defs>-->
<!--        &lt;!&ndash; 波浪形裁剪路径 &ndash;&gt;-->
<!--        <clipPath id="waveClip" clipPathUnits="objectBoundingBox">-->
<!--          <path d="M0,0-->
<!--                   C0.2,0.3 0.4,0.1 0.6,0.4-->
<!--                   C0.8,0.7 0.9,0.2 1,0.5-->
<!--                   L1,1 L0,1 Z"-->
<!--                transform="scale(1, 1) translate(0, -0.1)" />-->
<!--        </clipPath>-->
<!--      </defs>-->
<!--    </svg>-->

<!--    &lt;!&ndash; 登录模块 &ndash;&gt;-->
<!--    <MyLogin></MyLogin>-->
<!--    &lt;!&ndash; 注册模块 &ndash;&gt;-->
<!--    <MyRegister :register="register" @fromChild="isRegister"></MyRegister>-->

<!--    &lt;!&ndash; 主要区域容器 &ndash;&gt;-->
<!--    <el-main>-->
<!--      <keep-alive>-->
<!--        <router-view></router-view>-->
<!--      </keep-alive>-->
<!--    </el-main>-->
<!--    &lt;!&ndash; 主要区域容器END &ndash;&gt;-->

<!--    <div id="contact" class="modern-footer">-->
<!--      <div class="footer-container">-->
<!--        <div class="footer-content">-->
<!--          <div class="footer-section">-->
<!--            <h2 class="footer-title">联系我们</h2>-->
<!--            <div class="contact-info">-->
<!--              <div class="contact-item">-->
<!--                <i class="fa fa-map-marker"></i>-->
<!--                <div class="contact-details">-->
<!--                  <h4>地址</h4>-->
<!--                  <p>XXxxxxxXXX弄XX号</p>-->
<!--                </div>-->
<!--              </div>-->
<!--              <div class="contact-item">-->
<!--                <i class="fa fa-envelope-o"></i>-->
<!--                <div class="contact-details">-->
<!--                  <h4>邮箱</h4>-->
<!--                  <p>xxxxxx@qq.com</p>-->
<!--                </div>-->
<!--              </div>-->
<!--              <div class="contact-item">-->
<!--                <i class="fa fa-phone"></i>-->
<!--                <div class="contact-details">-->
<!--                  <h4>QQ</h4>-->
<!--                  <p>xxxxx</p>-->
<!--                </div>-->
<!--              </div>-->
<!--            </div>-->
<!--          </div>-->
<!--        </div>-->
<!--        <div class="footer-bottom">-->
<!--          <p>&copy; 2024 网上求职招聘. 保留所有权利.</p>-->
<!--        </div>-->
<!--      </div>-->
<!--    </div>-->
<!--  </div>-->

<!--</template>-->

<!--<script>-->
<!--import {mapActions} from "vuex";-->
<!--import {mapGetters} from "vuex";-->

<!--export default {-->
<!--  beforeUpdate() {-->
<!--    this.activeIndex = this.$route.path;-->
<!--  },-->
<!--  data() {-->
<!--    return {-->
<!--      activeIndex: "", // 头部导航栏选中的标签-->
<!--      search: "", // 搜索条件-->
<!--      register: false, // 是否显示注册组件-->
<!--      visible: false, // 是否退出登录-->
<!--      username: '',-->
<!--      cx: '',-->
<!--    };-->
<!--  },-->
<!--  created() {-->
<!--    // 获取浏览器localStorage，判断用户是否已经登录-->
<!--    if (localStorage.getItem("user")) {-->
<!--      // 如果已经登录，设置vuex登录状态-->
<!--      this.setUser(JSON.parse(localStorage.getItem("user")));-->
<!--      this.username = localStorage.getItem("username");-->
<!--      this.cx = localStorage.getItem("cx");-->
<!--    }-->
<!--    console.log(this.$store.getters.getUser)-->
<!--  },-->
<!--  computed: {-->
<!--    ...mapGetters(["getUser", "getNum"])-->
<!--  },-->
<!--  watch: {},-->
<!--  methods: {-->
<!--    ...mapActions(["setUser", "setShowLogin", "setShoppingCart"]),-->
<!--    login() {-->
<!--      // 点击登录按钮, 通过更改vuex的showLogin值显示登录组件-->
<!--      this.setShowLogin(true);-->
<!--    },-->
<!--    hsghoutai() {-->
<!--      const w = window.open("about:blank");-->
<!--      w.location.href = 'http://localhost:9999/#/';-->
<!--    },-->
<!--    // 退出登录-->
<!--    logout() {-->
<!--      this.visible = false;-->
<!--      // 清空本地登录信息-->
<!--      localStorage.setItem("user", "");-->
<!--      // 清空vuex登录信息-->
<!--      this.setUser("");-->
<!--      this.notifySucceed("成功退出登录");-->
<!--    },-->
<!--    // 接收注册子组件传过来的数据-->
<!--    isRegister(val) {-->
<!--      this.register = val;-->
<!--    },-->

<!--    // 跳转到岗位详情-->
<!--    goToJobDetail(jobId) {-->
<!--      this.$router.push(`/gangweixinxidetail/${jobId}`);-->
<!--    },-->
<!--    goToSmartRecommendation() {-->
<!--      this.$router.push('/smartrecommendation');-->
<!--    },-->
<!--    goToCollect() {-->
<!--      this.$router.push('/Collect');-->
<!--    },-->
<!--    goToProfile() {-->
<!--      this.$router.push('/userprofile');-->
<!--    },-->
<!--    // 新增：跳转到AI页面-->
<!--    goToAIPage() {-->
<!--      this.$router.push('/ai-assistant'); // AI页面路由，可根据实际需求修改-->
<!--    }-->
<!--  }-->
<!--};-->
<!--</script>-->

<!--<style>-->
<!--/* 全局CSS */-->
<!--* {-->
<!--  padding: 0;-->
<!--  margin: 0;-->
<!--  list-style: none;-->
<!--  font-size: 14px;-->
<!--}-->

<!--#app .el-header {-->
<!--  padding: 0;-->
<!--}-->

<!--#app .el-main {-->
<!--  min-height: 300px;-->
<!--  padding: 20px 0;-->
<!--}-->

<!--#app .el-footer {-->
<!--  padding: 0;-->
<!--}-->

<!--a,-->
<!--a:hover {-->
<!--  text-decoration: none;-->
<!--}-->

<!--/* 导航栏样式 */-->
<!--.jobsfactory-navbar {-->
<!--  background: white;-->
<!--  box-shadow: 0 2px 10px rgba(0,0,0,0.1);-->
<!--  position: fixed;-->
<!--  top: 0;-->
<!--  left: 0;-->
<!--  right: 0;-->
<!--  z-index: 1000;-->
<!--  height: 70px;-->
<!--}-->

<!--.nav-container {-->
<!--  max-width: 1200px;-->
<!--  margin: 0 auto;-->
<!--  display: flex;-->
<!--  align-items: center;-->
<!--  justify-content: space-between;-->
<!--  height: 100%;-->
<!--  padding: 0 20px;-->
<!--}-->

<!--.nav-brand a {-->
<!--  font-size: 24px;-->
<!--  font-weight: bold;-->
<!--  color: #2563eb;-->
<!--  text-decoration: none;-->
<!--}-->

<!--.nav-menu {-->
<!--  flex: 1;-->
<!--  margin-left: 60px;-->
<!--}-->

<!--.nav-links {-->
<!--  display: flex;-->
<!--  list-style: none;-->
<!--  margin: 0;-->
<!--  padding: 0;-->
<!--}-->

<!--.nav-item {-->
<!--  position: relative;-->
<!--  margin: 0 20px;-->
<!--}-->

<!--.nav-item a {-->
<!--  color: #333;-->
<!--  font-weight: 500;-->
<!--  padding: 10px 0;-->
<!--  display: block;-->
<!--  transition: color 0.3s ease;-->
<!--}-->

<!--.nav-item a:hover {-->
<!--  color: #2563eb;-->
<!--}-->

<!--/* 新增AI导航按钮样式 */-->
<!--.ai-nav-btn {-->
<!--  color: #2563eb !important;-->
<!--  font-weight: 600;-->
<!--  position: relative;-->
<!--}-->
<!--.ai-nav-btn::after {-->
<!--  content: '';-->
<!--  position: absolute;-->
<!--  bottom: 0;-->
<!--  left: 0;-->
<!--  width: 0;-->
<!--  height: 2px;-->
<!--  background: #2563eb;-->
<!--  transition: width 0.3s ease;-->
<!--}-->
<!--.ai-nav-btn:hover::after {-->
<!--  width: 100%;-->
<!--}-->

<!--.dropdown-menu {-->
<!--  position: absolute;-->
<!--  top: 100%;-->
<!--  left: 0;-->
<!--  background: white;-->
<!--  box-shadow: 0 4px 12px rgba(0,0,0,0.15);-->
<!--  border-radius: 8px;-->
<!--  min-width: 150px;-->
<!--  opacity: 0;-->
<!--  visibility: hidden;-->
<!--  transform: translateY(-10px);-->
<!--  transition: all 0.3s ease;-->
<!--  list-style: none;-->
<!--  padding: 8px 0;-->
<!--}-->

<!--.nav-item:hover .dropdown-menu {-->
<!--  opacity: 1;-->
<!--  visibility: visible;-->
<!--  transform: translateY(0);-->
<!--}-->

<!--.dropdown-menu li a {-->
<!--  padding: 8px 20px;-->
<!--  color: #333;-->
<!--  font-size: 14px;-->
<!--}-->

<!--.dropdown-menu li a:hover {-->
<!--  background: #f8f9fa;-->
<!--  color: #2563eb;-->
<!--}-->

<!--.nav-auth {-->
<!--  display: flex;-->
<!--  align-items: center;-->
<!--  gap: 15px;-->
<!--}-->

<!--.auth-btn {-->
<!--  border: none;-->
<!--  padding: 8px 20px;-->
<!--  border-radius: 6px;-->
<!--  font-weight: 500;-->
<!--  cursor: pointer;-->
<!--  transition: all 0.3s ease;-->
<!--  text-decoration: none;-->
<!--  display: inline-flex;-->
<!--  align-items: center;-->
<!--  gap: 5px;-->
<!--}-->

<!--.login-btn {-->
<!--  background: white;-->
<!--  color: #333;-->
<!--  border: 1px solid #e5e7eb;-->
<!--}-->

<!--.login-btn:hover {-->
<!--  background: #f8f9fa;-->
<!--  color: #2563eb;-->
<!--}-->

<!--.signup-btn {-->
<!--  background: #2563eb;-->
<!--  color: white;-->
<!--}-->

<!--.signup-btn:hover {-->
<!--  background: #1d4ed8;-->
<!--}-->

<!--.collect-btn {-->
<!--  background: #ef4444;-->
<!--  color: white;-->
<!--}-->

<!--.collect-btn:hover {-->
<!--  background: #dc2626;-->
<!--}-->

<!--.profile-btn {-->
<!--  background: #ef4444;-->
<!--  color: white;-->
<!--}-->

<!--.profile-btn:hover {-->
<!--  background: #dc2626;-->
<!--}-->

<!--.logout-btn {-->
<!--  background: #ef4444;-->
<!--  color: white;-->
<!--}-->

<!--.logout-btn:hover {-->
<!--  background: #dc2626;-->
<!--}-->

<!--.user-info {-->
<!--  display: flex;-->
<!--  align-items: center;-->
<!--  gap: 15px;-->
<!--}-->

<!--.welcome-text {-->
<!--  color: #333;-->
<!--  font-size: 14px;-->
<!--}-->

<!--/* Hero Section 样式 */-->
<!--.hero-section {-->
<!--  position: relative;-->
<!--  padding: 120px 0 80px;-->
<!--  min-height: 600px;-->
<!--  display: flex;-->
<!--  align-items: center;-->
<!--  overflow: hidden;-->
<!--}-->

<!--.hero-section::before {-->
<!--  content: '';-->
<!--  position: absolute;-->
<!--  top: 0;-->
<!--  left: 0;-->
<!--  width: 50%;-->
<!--  height: 100%;-->
<!--  background: white;-->
<!--  z-index: 1;-->
<!--}-->

<!--.hero-section::after {-->
<!--  content: '';-->
<!--  position: absolute;-->
<!--  top: 0;-->
<!--  right: 0;-->
<!--  width: 50%;-->
<!--  height: 100%;-->
<!--  background: #2563eb;-->
<!--  z-index: 1;-->
<!--}-->

<!--/* 波浪分隔线 */-->
<!--.hero-section .wave-divider {-->
<!--  position: absolute;-->
<!--  top: 0;-->
<!--  left: 0;-->
<!--  width: 100%;-->
<!--  height: 100%;-->
<!--  background: white;-->
<!--  z-index: 2;-->
<!--  clip-path: url(#waveClip);-->
<!--}-->

<!--.hero-container {-->
<!--  max-width: 1200px;-->
<!--  margin: 0 auto;-->
<!--  padding: 0 20px;-->
<!--  position: relative;-->
<!--  z-index: 3;-->
<!--}-->

<!--.hero-content {-->
<!--  display: grid;-->
<!--  grid-template-columns: 1fr 1fr;-->
<!--  gap: 60px;-->
<!--  align-items: center;-->
<!--}-->

<!--.hero-left {-->
<!--  padding-right: 40px;-->
<!--}-->

<!--.hero-title {-->
<!--  font-size: 48px;-->
<!--  font-weight: bold;-->
<!--  color: #1e293b;-->
<!--  margin-bottom: 30px;-->
<!--  line-height: 1.2;-->
<!--}-->

<!--.search-section {-->
<!--  margin-top: 40px;-->
<!--}-->

<!--.search-form {-->
<!--  margin-bottom: 20px;-->
<!--}-->

<!--.search-input-group {-->
<!--  display: flex;-->
<!--  justify-content: center;-->
<!--  background: white;-->
<!--  border-radius: 12px;-->
<!--  padding: 8px;-->
<!--  box-shadow: 0 4px 12px rgba(0,0,0,0.1);-->
<!--  gap: 10px; /* 新增：增加按钮间距 */-->
<!--}-->

<!--.smart-recommend-btn {-->
<!--  background: linear-gradient(135deg, #2563eb 0%, #3b82f6 100%);-->
<!--  color: white;-->
<!--  border: none;-->
<!--  padding: 16px 32px;-->
<!--  border-radius: 10px;-->
<!--  cursor: pointer;-->
<!--  transition: all 0.3s ease;-->
<!--  display: flex;-->
<!--  align-items: center;-->
<!--  justify-content: center;-->
<!--  gap: 10px;-->
<!--  font-size: 16px;-->
<!--  font-weight: 600;-->
<!--  box-shadow: 0 4px 15px rgba(37, 99, 235, 0.3);-->
<!--  min-width: 200px;-->
<!--}-->

<!--.smart-recommend-btn:hover {-->
<!--  background: linear-gradient(135deg, #1d4ed8 0%, #2563eb 100%);-->
<!--  transform: translateY(-2px);-->
<!--  box-shadow: 0 6px 20px rgba(37, 99, 235, 0.4);-->
<!--}-->

<!--.smart-recommend-btn i {-->
<!--  font-size: 18px;-->
<!--}-->

<!--/* 新增AI功能按钮样式 */-->
<!--.ai-function-btn {-->
<!--  background: linear-gradient(135deg, #2563eb 0%, #3b82f6 100%);-->
<!--  color: white;-->
<!--  border: none;-->
<!--  padding: 16px 32px;-->
<!--  border-radius: 10px;-->
<!--  cursor: pointer;-->
<!--  transition: all 0.3s ease;-->
<!--  display: flex;-->
<!--  align-items: center;-->
<!--  justify-content: center;-->
<!--  gap: 10px;-->
<!--  font-size: 16px;-->
<!--  font-weight: 600;-->
<!--  box-shadow: 0 4px 15px rgba(37, 99, 235, 0.3);-->
<!--  min-width: 200px;-->
<!--}-->
<!--.ai-function-btn:hover {-->
<!--  background: linear-gradient(135deg, #1d4ed8 0%, #2563eb 100%);-->
<!--  transform: translateY(-2px);-->
<!--  box-shadow: 0 6px 20px rgba(37, 99, 235, 0.4);-->
<!--}-->
<!--.ai-function-btn i {-->
<!--  font-size: 18px;-->
<!--}-->

<!--.input-wrapper {-->
<!--  flex: 1;-->
<!--  position: relative;-->
<!--  display: flex;-->
<!--  align-items: center;-->
<!--}-->

<!--.input-wrapper i {-->
<!--  position: absolute;-->
<!--  left: 12px;-->
<!--  color: #6b7280;-->
<!--  font-size: 14px;-->
<!--}-->

<!--.search-input {-->
<!--  width: 100%;-->
<!--  padding: 12px 12px 12px 35px;-->
<!--  border: none;-->
<!--  outline: none;-->
<!--  font-size: 14px;-->
<!--  background: transparent;-->
<!--}-->

<!--.search-input::placeholder {-->
<!--  color: #9ca3af;-->
<!--}-->

<!--.input-wrapper:last-child i:last-child {-->
<!--  position: absolute;-->
<!--  right: 12px;-->
<!--  left: auto;-->
<!--  cursor: pointer;-->
<!--}-->

<!--.search-btn {-->
<!--  background: #2563eb;-->
<!--  color: white;-->
<!--  border: none;-->
<!--  padding: 12px 20px;-->
<!--  border-radius: 8px;-->
<!--  cursor: pointer;-->
<!--  transition: background 0.3s ease;-->
<!--  display: flex;-->
<!--  align-items: center;-->
<!--  justify-content: center;-->
<!--}-->

<!--.search-btn:hover {-->
<!--  background: #1d4ed8;-->
<!--}-->

<!--.job-count {-->
<!--  color: #6b7280;-->
<!--  font-size: 16px;-->
<!--  margin-top: 15px;-->
<!--}-->

<!--.job-count strong {-->
<!--  color: #2563eb;-->
<!--  font-weight: bold;-->
<!--}-->

<!--.hero-right {-->
<!--  display: flex;-->
<!--  justify-content: center;-->
<!--  align-items: center;-->
<!--}-->

<!--.hero-image {-->
<!--  max-width: 100%;-->
<!--  height: auto;-->
<!--}-->

<!--/* 响应式设计 */-->
<!--@media (max-width: 768px) {-->
<!--  .nav-container {-->
<!--    padding: 0 15px;-->
<!--  }-->

<!--  .nav-menu {-->
<!--    display: none;-->
<!--  }-->

<!--  .hero-content {-->
<!--    grid-template-columns: 1fr;-->
<!--    gap: 40px;-->
<!--  }-->

<!--  .hero-left {-->
<!--    padding-right: 0;-->
<!--    text-align: center;-->
<!--  }-->

<!--  .hero-title {-->
<!--    font-size: 36px;-->
<!--  }-->

<!--  .search-input-group {-->
<!--    justify-content: center;-->
<!--    flex-direction: column;-->
<!--  }-->

<!--  .smart-recommend-btn {-->
<!--    min-width: 180px;-->
<!--    padding: 14px 28px;-->
<!--    font-size: 15px;-->
<!--  }-->

<!--  /* 响应式适配AI按钮 */-->
<!--  .ai-function-btn {-->
<!--    min-width: 180px;-->
<!--    padding: 14px 28px;-->
<!--    font-size: 15px;-->
<!--    width: 100%;-->
<!--  }-->
<!--}-->

<!--/* 保留原有的其他样式 */-->
<!--.newsline TD {-->
<!--  LINE-HEIGHT: 25px;-->
<!--  BORDER-BOTTOM: #c9c9c9 1px dashed;-->
<!--  text-align: left;-->
<!--}-->

<!--.newsline TD A:link {-->
<!--  COLOR: #000-->
<!--}-->

<!--.newsline TD A:visited {-->
<!--  COLOR: #000-->
<!--}-->

<!--.newsline TD A:hover {-->
<!--  COLOR: #000-->
<!--}-->

<!--.newsline TD A:active {-->
<!--  COLOR: #000-->
<!--}-->

<!--/* 现代页脚样式 */-->
<!--.modern-footer {-->
<!--  background: #1e293b;-->
<!--  color: white;-->
<!--  padding: 60px 0 20px;-->
<!--}-->

<!--.footer-container {-->
<!--  max-width: 1200px;-->
<!--  margin: 0 auto;-->
<!--  padding: 0 20px;-->
<!--}-->

<!--.footer-content {-->
<!--  display: flex;-->
<!--  justify-content: center;-->
<!--  margin-bottom: 40px;-->
<!--}-->

<!--.footer-section {-->
<!--  text-align: center;-->
<!--  width: 100%;-->
<!--}-->

<!--.footer-title {-->
<!--  font-size: 32px;-->
<!--  font-weight: bold;-->
<!--  margin-bottom: 30px;-->
<!--  color: white;-->
<!--}-->

<!--.contact-info {-->
<!--  display: flex;-->
<!--  justify-content: center;-->
<!--  gap: 30px;-->
<!--  margin-top: 30px;-->
<!--  flex-wrap: wrap;-->
<!--}-->

<!--.contact-item {-->
<!--  display: flex;-->
<!--  align-items: center;-->
<!--  justify-content: center;-->
<!--  gap: 15px;-->
<!--  padding: 20px;-->
<!--  background: rgba(255, 255, 255, 0.05);-->
<!--  border-radius: 12px;-->
<!--  transition: all 0.3s ease;-->
<!--  min-width: 200px;-->
<!--}-->

<!--.contact-item:hover {-->
<!--  background: rgba(255, 255, 255, 0.1);-->
<!--  transform: translateY(-2px);-->
<!--}-->

<!--.contact-item i {-->
<!--  font-size: 24px;-->
<!--  color: #2563eb;-->
<!--  width: 40px;-->
<!--  height: 40px;-->
<!--  display: flex;-->
<!--  align-items: center;-->
<!--  justify-content: center;-->
<!--  background: rgba(37, 99, 235, 0.1);-->
<!--  border-radius: 50%;-->
<!--}-->

<!--.contact-details h4 {-->
<!--  font-size: 16px;-->
<!--  font-weight: 600;-->
<!--  margin-bottom: 5px;-->
<!--  color: #e2e8f0;-->
<!--}-->

<!--.contact-details p {-->
<!--  font-size: 14px;-->
<!--  color: #94a3b8;-->
<!--  margin: 0;-->
<!--}-->

<!--.footer-bottom {-->
<!--  text-align: center;-->
<!--  padding-top: 30px;-->
<!--  border-top: 1px solid rgba(255, 255, 255, 0.1);-->
<!--}-->

<!--.footer-bottom p {-->
<!--  color: #64748b;-->
<!--  font-size: 14px;-->
<!--  margin: 0;-->
<!--}-->

<!--/* 响应式设计 */-->
<!--@media (max-width: 768px) {-->
<!--  .contact-info {-->
<!--    flex-direction: column;-->
<!--    align-items: center;-->
<!--    gap: 20px;-->
<!--  }-->

<!--  .contact-item {-->
<!--    flex-direction: row;-->
<!--    text-align: left;-->
<!--    gap: 15px;-->
<!--    width: 100%;-->
<!--    max-width: 300px;-->
<!--  }-->

<!--  .footer-title {-->
<!--    font-size: 28px;-->
<!--  }-->
<!--}-->
<!--</style>-->


<!--<template id="page-top" data-spy="scroll" data-target=".navbar-fixed-top">-->
<!--  <div>-->
<!--    &lt;!&ndash; Navigation &ndash;&gt;-->
<!--    <nav class="jobsfactory-navbar" role="navigation">-->
<!--      <div class="nav-container">-->
<!--        <div class="nav-brand">-->
<!--          <a href="#page-top">网上求职招聘</a>-->
<!--        </div>-->

<!--        <div class="nav-menu">-->
<!--          <ul class="nav-links">-->
<!--            <li class="nav-item"><a href="/">网站首页</a></li>-->
<!--            <li class="nav-item dropdown">-->
<!--              <a>企业信息</a>-->
<!--              <ul class="dropdown-menu">-->
<!--                <li><router-link :to="`/qiyexinxilisttp/`">企业信息</router-link></li>-->
<!--              </ul>-->
<!--            </li>-->
<!--            <li class="nav-item dropdown">-->
<!--              <a>简历信息</a>-->
<!--              <ul class="dropdown-menu">-->
<!--                <li><router-link :to="`/jianlixinxi/`">简历信息</router-link></li>-->
<!--              </ul>-->
<!--            </li>-->
<!--            <li class="nav-item dropdown">-->
<!--              <a>岗位信息</a>-->
<!--              <ul class="dropdown-menu">-->
<!--                <li><router-link :to="`/gangweixinxilisttp/`">岗位信息</router-link></li>-->
<!--              </ul>-->
<!--            </li>-->
<!--            <li class="nav-item dropdown">-->
<!--              <a>站内信息</a>-->
<!--              <ul class="dropdown-menu">-->
<!--                <li><router-link :to="`/xinwentongzhi/就业指导/`">就业指导</router-link></li>-->
<!--                <li><router-link :to="`/xinwentongzhi/创新创业/`">创新创业</router-link></li>-->
<!--              </ul>-->
<!--            </li>-->
<!--            <li class="nav-item dropdown">-->
<!--              <a>交流中心</a>-->
<!--              <ul class="dropdown-menu">-->
<!--                <li><router-link :to="`/Liuyan/`">交流中心</router-link></li>-->
<!--              </ul>-->
<!--            </li>-->
<!--            &lt;!&ndash; 新增AI导航项 &ndash;&gt;-->
<!--            <li class="nav-item">-->
<!--              <a @click="goToAIPage" class="ai-nav-btn">AI智能助手</a>-->
<!--            </li>-->
<!--          </ul>-->
<!--        </div>-->

<!--        <div class="nav-auth">-->
<!--          <div v-if="!this.$store.getters.getUser">-->
<!--            <el-button type="text" @click="login" class="auth-btn login-btn">-->
<!--              <i class="fa fa-sign-in"></i> 登录-->
<!--            </el-button>-->
<!--            <el-button type="text" @click="register = true" class="auth-btn signup-btn">-->
<!--              <i class="fa fa-user-plus"></i> 注册-->
<!--            </el-button>-->
<!--          </div>-->
<!--          <div v-else class="user-info">-->
<!--            <span class="welcome-text">欢迎 {{ username }} [{{ cx }}]</span>-->
<!--            <el-button type="text" @click="goToCollect" class="auth-btn collect-btn">-->
<!--              <i class="fa fa-heart"></i> 我的收藏-->
<!--            </el-button>-->
<!--            <el-button type="text" @click="goToProfile" class="auth-btn profile-btn">-->
<!--              <i class="fa fa-user-circle"></i> 个人中心-->
<!--            </el-button>-->
<!--            <el-button type="text" @click="logout" class="auth-btn logout-btn">-->
<!--              <i class="fa fa-sign-out"></i> 退出-->
<!--            </el-button>-->
<!--          </div>-->
<!--        </div>-->
<!--      </div>-->
<!--    </nav>-->

<!--    &lt;!&ndash; Hero Section &ndash;&gt;-->
<!--    <header class="hero-section">-->
<!--      <div class="wave-divider"></div>-->
<!--      <div class="hero-container">-->
<!--        <div class="hero-content">-->
<!--          <div class="hero-left">-->
<!--            <h1 class="hero-title">开始构建您的职业生涯</h1>-->
<!--            <div class="search-section">-->
<!--              <div class="search-form">-->
<!--                <div class="search-input-group">-->
<!--                  <button class="smart-recommend-btn" @click="goToSmartRecommendation">-->
<!--                    <i class="fa fa-magic"></i>-->
<!--                    智能岗位推荐-->
<!--                  </button>-->
<!--                  &lt;!&ndash; 新增AI功能按钮 &ndash;&gt;-->
<!--                  <button class="ai-function-btn" @click="goToAIPage">-->
<!--                    <i class="fa fa-robot"></i>-->
<!--                    AI智能求职助手-->
<!--                  </button>-->
<!--                </div>-->
<!--              </div>-->
<!--              <p class="job-count">我们提供 <strong>2,989</strong> 个职位空缺！</p>-->
<!--            </div>-->
<!--          </div>-->
<!--          <div class="hero-right">-->
<!--            <img src="./assets/images/home-1.png" alt="团队协作" class="hero-image">-->
<!--          </div>-->
<!--        </div>-->
<!--      </div>-->
<!--    </header>-->

<!--    &lt;!&ndash; 定义波浪形裁剪路径的SVG &ndash;&gt;-->
<!--    <svg width="0" height="0" style="position: absolute;">-->
<!--      <defs>-->
<!--        &lt;!&ndash; 波浪形裁剪路径 &ndash;&gt;-->
<!--        <clipPath id="waveClip" clipPathUnits="objectBoundingBox">-->
<!--          <path d="M0,0-->
<!--                   C0.2,0.3 0.4,0.1 0.6,0.4-->
<!--                   C0.8,0.7 0.9,0.2 1,0.5-->
<!--                   L1,1 L0,1 Z"-->
<!--                transform="scale(1, 1) translate(0, -0.1)" />-->
<!--        </clipPath>-->
<!--      </defs>-->
<!--    </svg>-->

<!--    &lt;!&ndash; 登录模块 &ndash;&gt;-->
<!--    <MyLogin></MyLogin>-->
<!--    &lt;!&ndash; 注册模块 &ndash;&gt;-->
<!--    <MyRegister :register="register" @fromChild="isRegister"></MyRegister>-->

<!--    &lt;!&ndash; 主要区域容器 &ndash;&gt;-->
<!--    <el-main>-->
<!--      <keep-alive>-->
<!--        <router-view></router-view>-->
<!--      </keep-alive>-->
<!--    </el-main>-->
<!--    &lt;!&ndash; 主要区域容器END &ndash;&gt;-->

<!--    <div id="contact" class="modern-footer">-->
<!--      <div class="footer-container">-->
<!--        <div class="footer-content">-->
<!--          <div class="footer-section">-->
<!--            <h2 class="footer-title">联系我们</h2>-->
<!--            <div class="contact-info">-->
<!--              <div class="contact-item">-->
<!--                <i class="fa fa-map-marker"></i>-->
<!--                <div class="contact-details">-->
<!--                  <h4>地址</h4>-->
<!--                  <p>XXxxxxxXXX弄XX号</p>-->
<!--                </div>-->
<!--              </div>-->
<!--              <div class="contact-item">-->
<!--                <i class="fa fa-envelope-o"></i>-->
<!--                <div class="contact-details">-->
<!--                  <h4>邮箱</h4>-->
<!--                  <p>xxxxxx@qq.com</p>-->
<!--                </div>-->
<!--              </div>-->
<!--              <div class="contact-item">-->
<!--                <i class="fa fa-phone"></i>-->
<!--                <div class="contact-details">-->
<!--                  <h4>QQ</h4>-->
<!--                  <p>xxxxx</p>-->
<!--                </div>-->
<!--              </div>-->
<!--            </div>-->
<!--          </div>-->
<!--        </div>-->
<!--        <div class="footer-bottom">-->
<!--          <p>&copy; 2024 网上求职招聘. 保留所有权利.</p>-->
<!--        </div>-->
<!--      </div>-->
<!--    </div>-->
<!--  </div>-->

<!--</template>-->

<!--<script>-->
<!--import {mapActions} from "vuex";-->
<!--import {mapGetters} from "vuex";-->

<!--export default {-->
<!--  beforeUpdate() {-->
<!--    this.activeIndex = this.$route.path;-->
<!--  },-->
<!--  data() {-->
<!--    return {-->
<!--      activeIndex: "", // 头部导航栏选中的标签-->
<!--      search: "", // 搜索条件-->
<!--      register: false, // 是否显示注册组件-->
<!--      visible: false, // 是否退出登录-->
<!--      username: '',-->
<!--      cx: '',-->
<!--    };-->
<!--  },-->
<!--  created() {-->
<!--    // 获取浏览器localStorage，判断用户是否已经登录-->
<!--    if (localStorage.getItem("user")) {-->
<!--      // 如果已经登录，设置vuex登录状态-->
<!--      this.setUser(JSON.parse(localStorage.getItem("user")));-->
<!--      this.username = localStorage.getItem("username");-->
<!--      this.cx = localStorage.getItem("cx");-->
<!--    }-->
<!--    console.log(this.$store.getters.getUser)-->
<!--  },-->
<!--  computed: {-->
<!--    ...mapGetters(["getUser", "getNum"])-->
<!--  },-->
<!--  watch: {},-->
<!--  methods: {-->
<!--    ...mapActions(["setUser", "setShowLogin", "setShoppingCart"]),-->
<!--    login() {-->
<!--      // 点击登录按钮, 通过更改vuex的showLogin值显示登录组件-->
<!--      this.setShowLogin(true);-->
<!--    },-->
<!--    hsghoutai() {-->
<!--      const w = window.open("about:blank");-->
<!--      w.location.href = 'http://localhost:9999/#/';-->
<!--    },-->
<!--    // 退出登录-->
<!--    logout() {-->
<!--      this.visible = false;-->
<!--      // 清空本地登录信息-->
<!--      localStorage.setItem("user", "");-->
<!--      // 清空vuex登录信息-->
<!--      this.setUser("");-->
<!--      this.notifySucceed("成功退出登录");-->
<!--    },-->
<!--    // 接收注册子组件传过来的数据-->
<!--    isRegister(val) {-->
<!--      this.register = val;-->
<!--    },-->

<!--    // 跳转到岗位详情-->
<!--    goToJobDetail(jobId) {-->
<!--      this.$router.push(`/gangweixinxidetail/${jobId}`);-->
<!--    },-->
<!--    goToSmartRecommendation() {-->
<!--      this.$router.push('/smartrecommendation');-->
<!--    },-->
<!--    goToCollect() {-->
<!--      this.$router.push('/Collect');-->
<!--    },-->
<!--    goToProfile() {-->
<!--      this.$router.push('/userprofile');-->
<!--    },-->
<!--    // 新增：跳转到AI页面（修改为DoctorPage.vue对应的路由）-->
<!--    goToAIPage() {-->
<!--      // 关键修改：路由指向DoctorPage.vue，需确保路由配置中该路径对应DoctorPage组件-->
<!--      this.$router.push('/DoctorPage');-->
<!--    }-->
<!--  }-->
<!--};-->
<!--</script>-->

<!--<style>-->
<!--/* 全局CSS */-->
<!--* {-->
<!--  padding: 0;-->
<!--  margin: 0;-->
<!--  list-style: none;-->
<!--  font-size: 14px;-->
<!--}-->

<!--#app .el-header {-->
<!--  padding: 0;-->
<!--}-->

<!--#app .el-main {-->
<!--  min-height: 300px;-->
<!--  padding: 20px 0;-->
<!--}-->

<!--#app .el-footer {-->
<!--  padding: 0;-->
<!--}-->

<!--a,-->
<!--a:hover {-->
<!--  text-decoration: none;-->
<!--}-->

<!--/* 导航栏样式 */-->
<!--.jobsfactory-navbar {-->
<!--  background: white;-->
<!--  box-shadow: 0 2px 10px rgba(0,0,0,0.1);-->
<!--  position: fixed;-->
<!--  top: 0;-->
<!--  left: 0;-->
<!--  right: 0;-->
<!--  z-index: 1000;-->
<!--  height: 70px;-->
<!--}-->

<!--.nav-container {-->
<!--  max-width: 1200px;-->
<!--  margin: 0 auto;-->
<!--  display: flex;-->
<!--  align-items: center;-->
<!--  justify-content: space-between;-->
<!--  height: 100%;-->
<!--  padding: 0 20px;-->
<!--}-->

<!--.nav-brand a {-->
<!--  font-size: 24px;-->
<!--  font-weight: bold;-->
<!--  color: #2563eb;-->
<!--  text-decoration: none;-->
<!--}-->

<!--.nav-menu {-->
<!--  flex: 1;-->
<!--  margin-left: 60px;-->
<!--}-->

<!--.nav-links {-->
<!--  display: flex;-->
<!--  list-style: none;-->
<!--  margin: 0;-->
<!--  padding: 0;-->
<!--}-->

<!--.nav-item {-->
<!--  position: relative;-->
<!--  margin: 0 20px;-->
<!--}-->

<!--.nav-item a {-->
<!--  color: #333;-->
<!--  font-weight: 500;-->
<!--  padding: 10px 0;-->
<!--  display: block;-->
<!--  transition: color 0.3s ease;-->
<!--}-->

<!--.nav-item a:hover {-->
<!--  color: #2563eb;-->
<!--}-->

<!--/* 新增AI导航按钮样式 */-->
<!--.ai-nav-btn {-->
<!--  color: #2563eb !important;-->
<!--  font-weight: 600;-->
<!--  position: relative;-->
<!--}-->
<!--.ai-nav-btn::after {-->
<!--  content: '';-->
<!--  position: absolute;-->
<!--  bottom: 0;-->
<!--  left: 0;-->
<!--  width: 0;-->
<!--  height: 2px;-->
<!--  background: #2563eb;-->
<!--  transition: width 0.3s ease;-->
<!--}-->
<!--.ai-nav-btn:hover::after {-->
<!--  width: 100%;-->
<!--}-->

<!--.dropdown-menu {-->
<!--  position: absolute;-->
<!--  top: 100%;-->
<!--  left: 0;-->
<!--  background: white;-->
<!--  box-shadow: 0 4px 12px rgba(0,0,0,0.15);-->
<!--  border-radius: 8px;-->
<!--  min-width: 150px;-->
<!--  opacity: 0;-->
<!--  visibility: hidden;-->
<!--  transform: translateY(-10px);-->
<!--  transition: all 0.3s ease;-->
<!--  list-style: none;-->
<!--  padding: 8px 0;-->
<!--}-->

<!--.nav-item:hover .dropdown-menu {-->
<!--  opacity: 1;-->
<!--  visibility: visible;-->
<!--  transform: translateY(0);-->
<!--}-->

<!--.dropdown-menu li a {-->
<!--  padding: 8px 20px;-->
<!--  color: #333;-->
<!--  font-size: 14px;-->
<!--}-->

<!--.dropdown-menu li a:hover {-->
<!--  background: #f8f9fa;-->
<!--  color: #2563eb;-->
<!--}-->

<!--.nav-auth {-->
<!--  display: flex;-->
<!--  align-items: center;-->
<!--  gap: 15px;-->
<!--}-->

<!--.auth-btn {-->
<!--  border: none;-->
<!--  padding: 8px 20px;-->
<!--  border-radius: 6px;-->
<!--  font-weight: 500;-->
<!--  cursor: pointer;-->
<!--  transition: all 0.3s ease;-->
<!--  text-decoration: none;-->
<!--  display: inline-flex;-->
<!--  align-items: center;-->
<!--  gap: 5px;-->
<!--}-->

<!--.login-btn {-->
<!--  background: white;-->
<!--  color: #333;-->
<!--  border: 1px solid #e5e7eb;-->
<!--}-->

<!--.login-btn:hover {-->
<!--  background: #f8f9fa;-->
<!--  color: #2563eb;-->
<!--}-->

<!--.signup-btn {-->
<!--  background: #2563eb;-->
<!--  color: white;-->
<!--}-->

<!--.signup-btn:hover {-->
<!--  background: #1d4ed8;-->
<!--}-->

<!--.collect-btn {-->
<!--  background: #ef4444;-->
<!--  color: white;-->
<!--}-->

<!--.collect-btn:hover {-->
<!--  background: #dc2626;-->
<!--}-->

<!--.profile-btn {-->
<!--  background: #ef4444;-->
<!--  color: white;-->
<!--}-->

<!--.profile-btn:hover {-->
<!--  background: #dc2626;-->
<!--}-->

<!--.logout-btn {-->
<!--  background: #ef4444;-->
<!--  color: white;-->
<!--}-->

<!--.logout-btn:hover {-->
<!--  background: #dc2626;-->
<!--}-->

<!--.user-info {-->
<!--  display: flex;-->
<!--  align-items: center;-->
<!--  gap: 15px;-->
<!--}-->

<!--.welcome-text {-->
<!--  color: #333;-->
<!--  font-size: 14px;-->
<!--}-->

<!--/* Hero Section 样式 */-->
<!--.hero-section {-->
<!--  position: relative;-->
<!--  padding: 120px 0 80px;-->
<!--  min-height: 600px;-->
<!--  display: flex;-->
<!--  align-items: center;-->
<!--  overflow: hidden;-->
<!--}-->

<!--.hero-section::before {-->
<!--  content: '';-->
<!--  position: absolute;-->
<!--  top: 0;-->
<!--  left: 0;-->
<!--  width: 50%;-->
<!--  height: 100%;-->
<!--  background: white;-->
<!--  z-index: 1;-->
<!--}-->

<!--.hero-section::after {-->
<!--  content: '';-->
<!--  position: absolute;-->
<!--  top: 0;-->
<!--  right: 0;-->
<!--  width: 50%;-->
<!--  height: 100%;-->
<!--  background: #2563eb;-->
<!--  z-index: 1;-->
<!--}-->

<!--/* 波浪分隔线 */-->
<!--.hero-section .wave-divider {-->
<!--  position: absolute;-->
<!--  top: 0;-->
<!--  left: 0;-->
<!--  width: 100%;-->
<!--  height: 100%;-->
<!--  background: white;-->
<!--  z-index: 2;-->
<!--  clip-path: url(#waveClip);-->
<!--}-->

<!--.hero-container {-->
<!--  max-width: 1200px;-->
<!--  margin: 0 auto;-->
<!--  padding: 0 20px;-->
<!--  position: relative;-->
<!--  z-index: 3;-->
<!--}-->

<!--.hero-content {-->
<!--  display: grid;-->
<!--  grid-template-columns: 1fr 1fr;-->
<!--  gap: 60px;-->
<!--  align-items: center;-->
<!--}-->

<!--.hero-left {-->
<!--  padding-right: 40px;-->
<!--}-->

<!--.hero-title {-->
<!--  font-size: 48px;-->
<!--  font-weight: bold;-->
<!--  color: #1e293b;-->
<!--  margin-bottom: 30px;-->
<!--  line-height: 1.2;-->
<!--}-->

<!--.search-section {-->
<!--  margin-top: 40px;-->
<!--}-->

<!--.search-form {-->
<!--  margin-bottom: 20px;-->
<!--}-->

<!--.search-input-group {-->
<!--  display: flex;-->
<!--  justify-content: center;-->
<!--  background: white;-->
<!--  border-radius: 12px;-->
<!--  padding: 8px;-->
<!--  box-shadow: 0 4px 12px rgba(0,0,0,0.1);-->
<!--  gap: 10px; /* 新增：增加按钮间距 */-->
<!--}-->

<!--.smart-recommend-btn {-->
<!--  background: linear-gradient(135deg, #2563eb 0%, #3b82f6 100%);-->
<!--  color: white;-->
<!--  border: none;-->
<!--  padding: 16px 32px;-->
<!--  border-radius: 10px;-->
<!--  cursor: pointer;-->
<!--  transition: all 0.3s ease;-->
<!--  display: flex;-->
<!--  align-items: center;-->
<!--  justify-content: center;-->
<!--  gap: 10px;-->
<!--  font-size: 16px;-->
<!--  font-weight: 600;-->
<!--  box-shadow: 0 4px 15px rgba(37, 99, 235, 0.3);-->
<!--  min-width: 200px;-->
<!--}-->

<!--.smart-recommend-btn:hover {-->
<!--  background: linear-gradient(135deg, #1d4ed8 0%, #2563eb 100%);-->
<!--  transform: translateY(-2px);-->
<!--  box-shadow: 0 6px 20px rgba(37, 99, 235, 0.4);-->
<!--}-->

<!--.smart-recommend-btn i {-->
<!--  font-size: 18px;-->
<!--}-->

<!--/* 新增AI功能按钮样式 */-->
<!--.ai-function-btn {-->
<!--  background: linear-gradient(135deg, #2563eb 0%, #3b82f6 100%);-->
<!--  color: white;-->
<!--  border: none;-->
<!--  padding: 16px 32px;-->
<!--  border-radius: 10px;-->
<!--  cursor: pointer;-->
<!--  transition: all 0.3s ease;-->
<!--  display: flex;-->
<!--  align-items: center;-->
<!--  justify-content: center;-->
<!--  gap: 10px;-->
<!--  font-size: 16px;-->
<!--  font-weight: 600;-->
<!--  box-shadow: 0 4px 15px rgba(37, 99, 235, 0.3);-->
<!--  min-width: 200px;-->
<!--}-->
<!--.ai-function-btn:hover {-->
<!--  background: linear-gradient(135deg, #1d4ed8 0%, #2563eb 100%);-->
<!--  transform: translateY(-2px);-->
<!--  box-shadow: 0 6px 20px rgba(37, 99, 235, 0.4);-->
<!--}-->
<!--.ai-function-btn i {-->
<!--  font-size: 18px;-->
<!--}-->

<!--.input-wrapper {-->
<!--  flex: 1;-->
<!--  position: relative;-->
<!--  display: flex;-->
<!--  align-items: center;-->
<!--}-->

<!--.input-wrapper i {-->
<!--  position: absolute;-->
<!--  left: 12px;-->
<!--  color: #6b7280;-->
<!--  font-size: 14px;-->
<!--}-->

<!--.search-input {-->
<!--  width: 100%;-->
<!--  padding: 12px 12px 12px 35px;-->
<!--  border: none;-->
<!--  outline: none;-->
<!--  font-size: 14px;-->
<!--  background: transparent;-->
<!--}-->

<!--.search-input::placeholder {-->
<!--  color: #9ca3af;-->
<!--}-->

<!--.input-wrapper:last-child i:last-child {-->
<!--  position: absolute;-->
<!--  right: 12px;-->
<!--  left: auto;-->
<!--  cursor: pointer;-->
<!--}-->

<!--.search-btn {-->
<!--  background: #2563eb;-->
<!--  color: white;-->
<!--  border: none;-->
<!--  padding: 12px 20px;-->
<!--  border-radius: 8px;-->
<!--  cursor: pointer;-->
<!--  transition: background 0.3s ease;-->
<!--  display: flex;-->
<!--  align-items: center;-->
<!--  justify-content: center;-->
<!--}-->

<!--.search-btn:hover {-->
<!--  background: #1d4ed8;-->
<!--}-->

<!--.job-count {-->
<!--  color: #6b7280;-->
<!--  font-size: 16px;-->
<!--  margin-top: 15px;-->
<!--}-->

<!--.job-count strong {-->
<!--  color: #2563eb;-->
<!--  font-weight: bold;-->
<!--}-->

<!--.hero-right {-->
<!--  display: flex;-->
<!--  justify-content: center;-->
<!--  align-items: center;-->
<!--}-->

<!--.hero-image {-->
<!--  max-width: 100%;-->
<!--  height: auto;-->
<!--}-->

<!--/* 响应式设计 */-->
<!--@media (max-width: 768px) {-->
<!--  .nav-container {-->
<!--    padding: 0 15px;-->
<!--  }-->

<!--  .nav-menu {-->
<!--    display: none;-->
<!--  }-->

<!--  .hero-content {-->
<!--    grid-template-columns: 1fr;-->
<!--    gap: 40px;-->
<!--  }-->

<!--  .hero-left {-->
<!--    padding-right: 0;-->
<!--    text-align: center;-->
<!--  }-->

<!--  .hero-title {-->
<!--    font-size: 36px;-->
<!--  }-->

<!--  .search-input-group {-->
<!--    justify-content: center;-->
<!--    flex-direction: column;-->
<!--  }-->

<!--  .smart-recommend-btn {-->
<!--    min-width: 180px;-->
<!--    padding: 14px 28px;-->
<!--    font-size: 15px;-->
<!--  }-->

<!--  /* 响应式适配AI按钮 */-->
<!--  .ai-function-btn {-->
<!--    min-width: 180px;-->
<!--    padding: 14px 28px;-->
<!--    font-size: 15px;-->
<!--    width: 100%;-->
<!--  }-->
<!--}-->

<!--/* 保留原有的其他样式 */-->
<!--.newsline TD {-->
<!--  LINE-HEIGHT: 25px;-->
<!--  BORDER-BOTTOM: #c9c9c9 1px dashed;-->
<!--  text-align: left;-->
<!--}-->

<!--.newsline TD A:link {-->
<!--  COLOR: #000-->
<!--}-->

<!--.newsline TD A:visited {-->
<!--  COLOR: #000-->
<!--}-->

<!--.newsline TD A:hover {-->
<!--  COLOR: #000-->
<!--}-->

<!--.newsline TD A:active {-->
<!--  COLOR: #000-->
<!--}-->

<!--/* 现代页脚样式 */-->
<!--.modern-footer {-->
<!--  background: #1e293b;-->
<!--  color: white;-->
<!--  padding: 60px 0 20px;-->
<!--}-->

<!--.footer-container {-->
<!--  max-width: 1200px;-->
<!--  margin: 0 auto;-->
<!--  padding: 0 20px;-->
<!--}-->

<!--.footer-content {-->
<!--  display: flex;-->
<!--  justify-content: center;-->
<!--  margin-bottom: 40px;-->
<!--}-->

<!--.footer-section {-->
<!--  text-align: center;-->
<!--  width: 100%;-->
<!--}-->

<!--.footer-title {-->
<!--  font-size: 32px;-->
<!--  font-weight: bold;-->
<!--  margin-bottom: 30px;-->
<!--  color: white;-->
<!--}-->

<!--.contact-info {-->
<!--  display: flex;-->
<!--  justify-content: center;-->
<!--  gap: 30px;-->
<!--  margin-top: 30px;-->
<!--  flex-wrap: wrap;-->
<!--}-->

<!--.contact-item {-->
<!--  display: flex;-->
<!--  align-items: center;-->
<!--  justify-content: center;-->
<!--  gap: 15px;-->
<!--  padding: 20px;-->
<!--  background: rgba(255, 255, 255, 0.05);-->
<!--  border-radius: 12px;-->
<!--  transition: all 0.3s ease;-->
<!--  min-width: 200px;-->
<!--}-->

<!--.contact-item:hover {-->
<!--  background: rgba(255, 255, 255, 0.1);-->
<!--  transform: translateY(-2px);-->
<!--}-->

<!--.contact-item i {-->
<!--  font-size: 24px;-->
<!--  color: #2563eb;-->
<!--  width: 40px;-->
<!--  height: 40px;-->
<!--  display: flex;-->
<!--  align-items: center;-->
<!--  justify-content: center;-->
<!--  background: rgba(37, 99, 235, 0.1);-->
<!--  border-radius: 50%;-->
<!--}-->

<!--.contact-details h4 {-->
<!--  font-size: 16px;-->
<!--  font-weight: 600;-->
<!--  margin-bottom: 5px;-->
<!--  color: #e2e8f0;-->
<!--}-->

<!--.contact-details p {-->
<!--  font-size: 14px;-->
<!--  color: #94a3b8;-->
<!--  margin: 0;-->
<!--}-->

<!--.footer-bottom {-->
<!--  text-align: center;-->
<!--  padding-top: 30px;-->
<!--  border-top: 1px solid rgba(255, 255, 255, 0.1);-->
<!--}-->

<!--.footer-bottom p {-->
<!--  color: #64748b;-->
<!--  font-size: 14px;-->
<!--  margin: 0;-->
<!--}-->

<!--/* 响应式设计 */-->
<!--@media (max-width: 768px) {-->
<!--  .contact-info {-->
<!--    flex-direction: column;-->
<!--    align-items: center;-->
<!--    gap: 20px;-->
<!--  }-->

<!--  .contact-item {-->
<!--    flex-direction: row;-->
<!--    text-align: left;-->
<!--    gap: 15px;-->
<!--    width: 100%;-->
<!--    max-width: 300px;-->
<!--  }-->

<!--  .footer-title {-->
<!--    font-size: 28px;-->
<!--  }-->
<!--}-->
<!--</style>-->
<template id="page-top" data-spy="scroll" data-target=".navbar-fixed-top">
  <div>
    <!-- 核心修改1：通过路由判断控制公共元素显示 -->
    <nav class="jobsfactory-navbar" role="navigation" v-if="$route.name !== 'DoctorPage'">
      <div class="nav-container">
        <div class="nav-brand">
          <a href="#page-top">网上求职招聘</a>
        </div>

        <div class="nav-menu">
          <ul class="nav-links">
            <li class="nav-item"><a href="/">网站首页</a></li>
            <li class="nav-item dropdown">
              <a>企业信息</a>
              <ul class="dropdown-menu">
                <li><router-link :to="`/qiyexinxilisttp/`">企业信息</router-link></li>
              </ul>
            </li>
            <li class="nav-item dropdown">
              <a>简历信息</a>
              <ul class="dropdown-menu">
                <li><router-link :to="`/jianlixinxi/`">简历信息</router-link></li>
              </ul>
            </li>
            <li class="nav-item dropdown">
              <a>岗位信息</a>
              <ul class="dropdown-menu">
                <li><router-link :to="`/gangweixinxilisttp/`">岗位信息</router-link></li>
              </ul>
            </li>
            <li class="nav-item dropdown">
              <a>站内信息</a>
              <ul class="dropdown-menu">
                <li><router-link :to="`/xinwentongzhi/就业指导/`">就业指导</router-link></li>
                <li><router-link :to="`/xinwentongzhi/创新创业/`">创新创业</router-link></li>
              </ul>
            </li>
            <li class="nav-item dropdown">
              <a>交流中心</a>
              <ul class="dropdown-menu">
                <li><router-link :to="`/Liuyan/`">交流中心</router-link></li>
              </ul>
            </li>
            <!-- 新增AI导航项 -->
            <li class="nav-item">
              <a @click="goToAIPage" class="ai-nav-btn">AI智能助手</a>
            </li>
          </ul>
        </div>

        <div class="nav-auth">
          <div v-if="!this.$store.getters.getUser">
            <el-button type="text" @click="login" class="auth-btn login-btn">
              <i class="fa fa-sign-in"></i> 登录
            </el-button>
            <el-button type="text" @click="register = true" class="auth-btn signup-btn">
              <i class="fa fa-user-plus"></i> 注册
            </el-button>
          </div>
          <div v-else class="user-info">
            <span class="welcome-text">欢迎 {{ username }} [{{ cx }}]</span>
            <el-button type="text" @click="goToCollect" class="auth-btn collect-btn">
              <i class="fa fa-heart"></i> 我的收藏
            </el-button>
            <el-button type="text" @click="goToProfile" class="auth-btn profile-btn">
              <i class="fa fa-user-circle"></i> 个人中心
            </el-button>
            <el-button type="text" @click="logout" class="auth-btn logout-btn">
              <i class="fa fa-sign-out"></i> 退出
            </el-button>
          </div>
        </div>
      </div>
    </nav>

    <!-- 核心修改2：通过路由判断控制Hero Section显示 -->
    <header class="hero-section" v-if="$route.name !== 'DoctorPage'">
      <div class="wave-divider"></div>
      <div class="hero-container">
        <div class="hero-content">
          <div class="hero-left">
            <h1 class="hero-title">开始构建您的职业生涯</h1>
            <div class="search-section">
              <div class="search-form">
                <div class="search-input-group">
                  <button class="smart-recommend-btn" @click="goToSmartRecommendation">
                    <i class="fa fa-magic"></i>
                    智能岗位推荐
                  </button>
                  <!-- 新增AI功能按钮 -->
                  <button class="ai-function-btn" @click="goToAIPage">
                    <i class="fa fa-robot"></i>
                    AI智能求职助手
                  </button>
                </div>
              </div>
              <p class="job-count">我们提供 <strong>2,989</strong> 个职位空缺！</p>
            </div>
          </div>
          <div class="hero-right">
            <img src="./assets/images/home-1.png" alt="团队协作" class="hero-image">
          </div>
        </div>
      </div>
    </header>

    <!-- 定义波浪形裁剪路径的SVG -->
    <svg width="0" height="0" style="position: absolute;" v-if="$route.name !== 'DoctorPage'">
      <defs>
        <!-- 波浪形裁剪路径 -->
        <clipPath id="waveClip" clipPathUnits="objectBoundingBox">
          <path d="M0,0
                   C0.2,0.3 0.4,0.1 0.6,0.4
                   C0.8,0.7 0.9,0.2 1,0.5
                   L1,1 L0,1 Z"
                transform="scale(1, 1) translate(0, -0.1)" />
        </clipPath>
      </defs>
    </svg>

    <!-- 核心修改3：通过路由判断控制登录/注册模块显示 -->
    <MyLogin v-if="$route.name !== 'DoctorPage'"></MyLogin>
    <MyRegister :register="register" @fromChild="isRegister" v-if="$route.name !== 'DoctorPage'"></MyRegister>

    <!-- 主要区域容器 -->
    <el-main>
      <keep-alive>
        <router-view></router-view>
      </keep-alive>
    </el-main>
    <!-- 主要区域容器END -->

    <!-- 核心修改4：通过路由判断控制页脚显示 -->
    <div id="contact" class="modern-footer" v-if="$route.name !== 'DoctorPage'">
      <div class="footer-container">
        <div class="footer-content">
          <div class="footer-section">
            <h2 class="footer-title">联系我们</h2>
            <div class="contact-info">
              <div class="contact-item">
                <i class="fa fa-map-marker"></i>
                <div class="contact-details">
                  <h4>地址</h4>
                  <p>XXxxxxxXXX弄XX号</p>
                </div>
              </div>
              <div class="contact-item">
                <i class="fa fa-envelope-o"></i>
                <div class="contact-details">
                  <h4>邮箱</h4>
                  <p>xxxxxx@qq.com</p>
                </div>
              </div>
              <div class="contact-item">
                <i class="fa fa-phone"></i>
                <div class="contact-details">
                  <h4>QQ</h4>
                  <p>xxxxx</p>
                </div>
              </div>
            </div>
          </div>
        </div>
        <div class="footer-bottom">
          <p>&copy; 2024 网上求职招聘. 保留所有权利.</p>
        </div>
      </div>
    </div>
  </div>

</template>

<script>
import {mapActions} from "vuex";
import {mapGetters} from "vuex";

export default {
  beforeUpdate() {
    this.activeIndex = this.$route.path;
  },
  data() {
    return {
      activeIndex: "", // 头部导航栏选中的标签
      search: "", // 搜索条件
      register: false, // 是否显示注册组件
      visible: false, // 是否退出登录
      username: '',
      cx: '',
    };
  },
  created() {
    // 获取浏览器localStorage，判断用户是否已经登录
    if (localStorage.getItem("user")) {
      // 如果已经登录，设置vuex登录状态
      this.setUser(JSON.parse(localStorage.getItem("user")));
      this.username = localStorage.getItem("username");
      this.cx = localStorage.getItem("cx");
    }
    console.log(this.$store.getters.getUser)
  },
  computed: {
    ...mapGetters(["getUser", "getNum"])
  },
  watch: {},
  methods: {
    ...mapActions(["setUser", "setShowLogin", "setShoppingCart"]),
    login() {
      // 点击登录按钮, 通过更改vuex的showLogin值显示登录组件
      this.setShowLogin(true);
    },
    hsghoutai() {
      const w = window.open("about:blank");
      w.location.href = 'http://localhost:9999/#/';
    },
    // 退出登录
    logout() {
      this.visible = false;
      // 清空本地登录信息
      localStorage.setItem("user", "");
      // 清空vuex登录信息
      this.setUser("");
      this.notifySucceed("成功退出登录");
    },
    // 接收注册子组件传过来的数据
    isRegister(val) {
      this.register = val;
    },

    // 跳转到岗位详情
    goToJobDetail(jobId) {
      this.$router.push(`/gangweixinxidetail/${jobId}`);
    },
    goToSmartRecommendation() {
      this.$router.push('/smartrecommendation');
    },
    goToCollect() {
      this.$router.push('/Collect');
    },
    goToProfile() {
      this.$router.push('/userprofile');
    },
    // 新增：跳转到AI页面（修改为DoctorPage.vue对应的路由）
    goToAIPage() {
      // 关键修改：路由指向DoctorPage.vue，需确保路由配置中该路径对应DoctorPage组件
      this.$router.push('/DoctorPage');
    }
  }
};
</script>

<style>
/* 全局CSS */
* {
  padding: 0;
  margin: 0;
  list-style: none;
  font-size: 14px;
}

#app .el-header {
  padding: 0;
}

#app .el-main {
  min-height: 300px;
  padding: 20px 0;
}

#app .el-footer {
  padding: 0;
}

a,
a:hover {
  text-decoration: none;
}

/* 导航栏样式 */
.jobsfactory-navbar {
  background: white;
  box-shadow: 0 2px 10px rgba(0,0,0,0.1);
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  z-index: 1000;
  height: 70px;
}

.nav-container {
  max-width: 1200px;
  margin: 0 auto;
  display: flex;
  align-items: center;
  justify-content: space-between;
  height: 100%;
  padding: 0 20px;
}

.nav-brand a {
  font-size: 24px;
  font-weight: bold;
  color: #2563eb;
  text-decoration: none;
}

.nav-menu {
  flex: 1;
  margin-left: 60px;
}

.nav-links {
  display: flex;
  list-style: none;
  margin: 0;
  padding: 0;
}

.nav-item {
  position: relative;
  margin: 0 20px;
}

.nav-item a {
  color: #333;
  font-weight: 500;
  padding: 10px 0;
  display: block;
  transition: color 0.3s ease;
}

.nav-item a:hover {
  color: #2563eb;
}

/* 新增AI导航按钮样式 */
.ai-nav-btn {
  color: #2563eb !important;
  font-weight: 600;
  position: relative;
}
.ai-nav-btn::after {
  content: '';
  position: absolute;
  bottom: 0;
  left: 0;
  width: 0;
  height: 2px;
  background: #2563eb;
  transition: width 0.3s ease;
}
.ai-nav-btn:hover::after {
  width: 100%;
}

.dropdown-menu {
  position: absolute;
  top: 100%;
  left: 0;
  background: white;
  box-shadow: 0 4px 12px rgba(0,0,0,0.15);
  border-radius: 8px;
  min-width: 150px;
  opacity: 0;
  visibility: hidden;
  transform: translateY(-10px);
  transition: all 0.3s ease;
  list-style: none;
  padding: 8px 0;
}

.nav-item:hover .dropdown-menu {
  opacity: 1;
  visibility: visible;
  transform: translateY(0);
}

.dropdown-menu li a {
  padding: 8px 20px;
  color: #333;
  font-size: 14px;
}

.dropdown-menu li a:hover {
  background: #f8f9fa;
  color: #2563eb;
}

.nav-auth {
  display: flex;
  align-items: center;
  gap: 15px;
}

.auth-btn {
  border: none;
  padding: 8px 20px;
  border-radius: 6px;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.3s ease;
  text-decoration: none;
  display: inline-flex;
  align-items: center;
  gap: 5px;
}

.login-btn {
  background: white;
  color: #333;
  border: 1px solid #e5e7eb;
}

.login-btn:hover {
  background: #f8f9fa;
  color: #2563eb;
}

.signup-btn {
  background: #2563eb;
  color: white;
}

.signup-btn:hover {
  background: #1d4ed8;
}

.collect-btn {
  background: #ef4444;
  color: white;
}

.collect-btn:hover {
  background: #dc2626;
}

.profile-btn {
  background: #ef4444;
  color: white;
}

.profile-btn:hover {
  background: #dc2626;
}

.logout-btn {
  background: #ef4444;
  color: white;
}

.logout-btn:hover {
  background: #dc2626;
}

.user-info {
  display: flex;
  align-items: center;
  gap: 15px;
}

.welcome-text {
  color: #333;
  font-size: 14px;
}

/* Hero Section 样式 */
.hero-section {
  position: relative;
  padding: 120px 0 80px;
  min-height: 600px;
  display: flex;
  align-items: center;
  overflow: hidden;
}

.hero-section::before {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  width: 50%;
  height: 100%;
  background: white;
  z-index: 1;
}

.hero-section::after {
  content: '';
  position: absolute;
  top: 0;
  right: 0;
  width: 50%;
  height: 100%;
  background: #2563eb;
  z-index: 1;
}

/* 波浪分隔线 */
.hero-section .wave-divider {
  position: absolute;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  background: white;
  z-index: 2;
  clip-path: url(#waveClip);
}

.hero-container {
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 20px;
  position: relative;
  z-index: 3;
}

.hero-content {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 60px;
  align-items: center;
}

.hero-left {
  padding-right: 40px;
}

.hero-title {
  font-size: 48px;
  font-weight: bold;
  color: #1e293b;
  margin-bottom: 30px;
  line-height: 1.2;
}

.search-section {
  margin-top: 40px;
}

.search-form {
  margin-bottom: 20px;
}

.search-input-group {
  display: flex;
  justify-content: center;
  background: white;
  border-radius: 12px;
  padding: 8px;
  box-shadow: 0 4px 12px rgba(0,0,0,0.1);
  gap: 10px; /* 新增：增加按钮间距 */
}

.smart-recommend-btn {
  background: linear-gradient(135deg, #2563eb 0%, #3b82f6 100%);
  color: white;
  border: none;
  padding: 16px 32px;
  border-radius: 10px;
  cursor: pointer;
  transition: all 0.3s ease;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 10px;
  font-size: 16px;
  font-weight: 600;
  box-shadow: 0 4px 15px rgba(37, 99, 235, 0.3);
  min-width: 200px;
}

.smart-recommend-btn:hover {
  background: linear-gradient(135deg, #1d4ed8 0%, #2563eb 100%);
  transform: translateY(-2px);
  box-shadow: 0 6px 20px rgba(37, 99, 235, 0.4);
}

.smart-recommend-btn i {
  font-size: 18px;
}

/* 新增AI功能按钮样式 */
.ai-function-btn {
  background: linear-gradient(135deg, #2563eb 0%, #3b82f6 100%);
  color: white;
  border: none;
  padding: 16px 32px;
  border-radius: 10px;
  cursor: pointer;
  transition: all 0.3s ease;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 10px;
  font-size: 16px;
  font-weight: 600;
  box-shadow: 0 4px 15px rgba(37, 99, 235, 0.3);
  min-width: 200px;
}
.ai-function-btn:hover {
  background: linear-gradient(135deg, #1d4ed8 0%, #2563eb 100%);
  transform: translateY(-2px);
  box-shadow: 0 6px 20px rgba(37, 99, 235, 0.4);
}
.ai-function-btn i {
  font-size: 18px;
}

.input-wrapper {
  flex: 1;
  position: relative;
  display: flex;
  align-items: center;
}

.input-wrapper i {
  position: absolute;
  left: 12px;
  color: #6b7280;
  font-size: 14px;
}

.search-input {
  width: 100%;
  padding: 12px 12px 12px 35px;
  border: none;
  outline: none;
  font-size: 14px;
  background: transparent;
}

.search-input::placeholder {
  color: #9ca3af;
}

.input-wrapper:last-child i:last-child {
  position: absolute;
  right: 12px;
  left: auto;
  cursor: pointer;
}

.search-btn {
  background: #2563eb;
  color: white;
  border: none;
  padding: 12px 20px;
  border-radius: 8px;
  cursor: pointer;
  transition: background 0.3s ease;
  display: flex;
  align-items: center;
  justify-content: center;
}

.search-btn:hover {
  background: #1d4ed8;
}

.job-count {
  color: #6b7280;
  font-size: 16px;
  margin-top: 15px;
}

.job-count strong {
  color: #2563eb;
  font-weight: bold;
}

.hero-right {
  display: flex;
  justify-content: center;
  align-items: center;
}

.hero-image {
  max-width: 100%;
  height: auto;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .nav-container {
    padding: 0 15px;
  }

  .nav-menu {
    display: none;
  }

  .hero-content {
    grid-template-columns: 1fr;
    gap: 40px;
  }

  .hero-left {
    padding-right: 0;
    text-align: center;
  }

  .hero-title {
    font-size: 36px;
  }

  .search-input-group {
    justify-content: center;
    flex-direction: column;
  }

  .smart-recommend-btn {
    min-width: 180px;
    padding: 14px 28px;
    font-size: 15px;
  }

  /* 响应式适配AI按钮 */
  .ai-function-btn {
    min-width: 180px;
    padding: 14px 28px;
    font-size: 15px;
    width: 100%;
  }
}

/* 保留原有的其他样式 */
.newsline TD {
  LINE-HEIGHT: 25px;
  BORDER-BOTTOM: #c9c9c9 1px dashed;
  text-align: left;
}

.newsline TD A:link {
  COLOR: #000
}

.newsline TD A:visited {
  COLOR: #000
}

.newsline TD A:hover {
  COLOR: #000
}

.newsline TD A:active {
  COLOR: #000
}

/* 现代页脚样式 */
.modern-footer {
  background: #1e293b;
  color: white;
  padding: 60px 0 20px;
}

.footer-container {
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 20px;
}

.footer-content {
  display: flex;
  justify-content: center;
  margin-bottom: 40px;
}

.footer-section {
  text-align: center;
  width: 100%;
}

.footer-title {
  font-size: 32px;
  font-weight: bold;
  margin-bottom: 30px;
  color: white;
}

.contact-info {
  display: flex;
  justify-content: center;
  gap: 30px;
  margin-top: 30px;
  flex-wrap: wrap;
}

.contact-item {
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 15px;
  padding: 20px;
  background: rgba(255, 255, 255, 0.05);
  border-radius: 12px;
  transition: all 0.3s ease;
  min-width: 200px;
}

.contact-item:hover {
  background: rgba(255, 255, 255, 0.1);
  transform: translateY(-2px);
}

.contact-item i {
  font-size: 24px;
  color: #2563eb;
  width: 40px;
  height: 40px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: rgba(37, 99, 235, 0.1);
  border-radius: 50%;
}

.contact-details h4 {
  font-size: 16px;
  font-weight: 600;
  margin-bottom: 5px;
  color: #e2e8f0;
}

.contact-details p {
  font-size: 14px;
  color: #94a3b8;
  margin: 0;
}

.footer-bottom {
  text-align: center;
  padding-top: 30px;
  border-top: 1px solid rgba(255, 255, 255, 0.1);
}

.footer-bottom p {
  color: #64748b;
  font-size: 14px;
  margin: 0;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .contact-info {
    flex-direction: column;
    align-items: center;
    gap: 20px;
  }

  .contact-item {
    flex-direction: row;
    text-align: left;
    gap: 15px;
    width: 100%;
    max-width: 300px;
  }

  .footer-title {
    font-size: 28px;
  }
}

/* 强制路由容器100%宽高，禁止居中 */
#app {
  width: 100%;
  height: 100%;
}

#app .el-main {
  width: 100vw !important;
  height: 100vh !important;
  padding: 0 !important;
  margin: 0 !important;
  max-width: unset !important;
  display: block !important;
}
</style>