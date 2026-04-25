<template>
  <div class="news-detail-page">
    <!-- 面包屑导航 -->
    <div class="breadcrumb-section">
      <div class="container">
        <el-breadcrumb separator-class="el-icon-arrow-right">
          <el-breadcrumb-item to="/">首页</el-breadcrumb-item>
          <el-breadcrumb-item to="/xinwentongzhi">新闻通知</el-breadcrumb-item>
          <el-breadcrumb-item>新闻详情</el-breadcrumb-item>
        </el-breadcrumb>
      </div>
    </div>

    <!-- 主要内容区域 -->
    <div class="main-content">
      <div class="container">
        <!-- 页面标题 -->
        <div class="page-header">
          <div class="header-content">
            <i class="el-icon-news"></i>
            <h1>新闻详情</h1>
            <p>查看新闻的详细内容</p>
          </div>
        </div>

        <!-- 新闻内容区域 -->
        <div class="news-content-section">
          <div class="news-card">
            <!-- 新闻标题 -->
            <div class="news-header">
              <h2 class="news-title">{{item.biaoti}}</h2>
            </div>
            
            <!-- 新闻内容 -->
            <div class="news-body">
              <div class="content-wrapper" v-html="item.neirong"></div>
            </div>
          </div>
        </div>

        <!-- 操作按钮区域 -->
        <div class="action-section">
          <div class="action-buttons">
            <el-button 
              @click="goBack"
              icon="el-icon-arrow-left"
              class="back-btn">
              返回
            </el-button>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>
<script>
 // import { mapActions } from "vuex";
  export default {
    data() {
      return {
        dis: false, // 控制“加入购物车按钮是否可用”
        productID: "", // 商品id
        comment:{},
        comments:[],
        item: {
          user:{},
          shezhang:{},
          shetuan:{}
        }, // 商品详细信息
        otherTiezi:[],
        productPicture: "", // 商品图片
        userInfo:{},
      };
    },
    watch: {
      '$route'(to, from) {
        this.$router.go(0)
      }
    },
    created() {
      // let user = localStorage.getItem("user");
      // if(!user){
      //   this.notifyError("请先登录");
      // }
      // this.userInfo = JSON.parse(localStorage.getItem("user"))

      let id = this.$route.params.id;
      this.id = id;
      this.getDetails(id);
    },
    methods: {
     // ...mapActions(["unshiftShoppingCart", "addShoppingCartNum"]),
      // 获取商品详细信息
      getDetails(val) {
        this.$axios

                .get("/api/front/getxinwentongzhi/"+val,)
                .then(res => {

                  this.item = res.data.data;
                })
                .catch(err => {
                  return Promise.reject(err);
                });
      },
      goBack() {
        this.$router.go(-1);
      }
    }
  };
</script>
<style scoped>
/* 页面整体样式 */
.news-detail-page {
  background-color: #f8fafc;
  min-height: 100vh;
}

.container {
  max-width: 800px;
  margin: 0 auto;
  padding: 0 20px;
}

/* 面包屑导航 */
.breadcrumb-section {
  background: linear-gradient(135deg, #f8fafc 0%, #e2e8f0 100%);
  padding: 24px 0;
  border-bottom: 1px solid #e2e8f0;
  position: relative;
}

.breadcrumb-section::before {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  height: 3px;
  background: linear-gradient(90deg, #2563eb 0%, #3b82f6 50%, #60a5fa 100%);
}

.breadcrumb-section .el-breadcrumb {
  font-size: 15px;
  font-weight: 500;
}

.breadcrumb-section .el-breadcrumb__item {
  display: flex;
  align-items: center;
}

.breadcrumb-section .el-breadcrumb__inner {
  color: #64748b;
  transition: all 0.3s ease;
  padding: 8px 12px;
  border-radius: 6px;
  position: relative;
}

.breadcrumb-section .el-breadcrumb__inner:hover {
  color: #2563eb;
  background: rgba(37, 99, 235, 0.1);
}

.breadcrumb-section .el-breadcrumb__item:last-child .el-breadcrumb__inner {
  color: #2563eb;
  font-weight: 600;
  background: rgba(37, 99, 235, 0.1);
  border: 1px solid rgba(37, 99, 235, 0.2);
}

.breadcrumb-section .el-breadcrumb__separator {
  color: #94a3b8;
  margin: 0 8px;
  font-weight: 400;
}

/* 主要内容区域 */
.main-content {
  padding: 40px 0;
}

/* 页面标题 */
.page-header {
  margin-bottom: 40px;
  text-align: center;
}

.header-content {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 15px;
}

.header-content i {
  font-size: 48px;
  color: #2563eb;
  margin-bottom: 10px;
}

.header-content h1 {
  font-size: 36px;
  font-weight: 700;
  color: #1e293b;
  margin: 0;
  line-height: 1.2;
}

.header-content p {
  font-size: 16px;
  color: #64748b;
  margin: 0;
}

/* 新闻内容区域 */
.news-content-section {
  margin-bottom: 40px;
}

.news-card {
  background: white;
  border-radius: 12px;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
  border: 1px solid #e2e8f0;
  overflow: hidden;
}

.news-header {
  padding: 30px 30px 20px 30px;
  border-bottom: 1px solid #f1f5f9;
  background: linear-gradient(135deg, #f8fafc 0%, #e2e8f0 100%);
}

.news-title {
  font-size: 28px;
  font-weight: 700;
  color: #1e293b;
  margin: 0;
  line-height: 1.3;
  text-align: center;
}

.news-body {
  padding: 30px;
}

.content-wrapper {
  color: #475569;
  line-height: 1.8;
  font-size: 16px;
}

.content-wrapper h1,
.content-wrapper h2,
.content-wrapper h3,
.content-wrapper h4,
.content-wrapper h5,
.content-wrapper h6 {
  color: #1e293b;
  margin-top: 24px;
  margin-bottom: 16px;
  font-weight: 600;
}

.content-wrapper p {
  margin-bottom: 16px;
}

.content-wrapper ul,
.content-wrapper ol {
  margin-bottom: 16px;
  padding-left: 24px;
}

.content-wrapper li {
  margin-bottom: 8px;
}

.content-wrapper a {
  color: #2563eb;
  text-decoration: none;
}

.content-wrapper a:hover {
  text-decoration: underline;
}

.content-wrapper img {
  max-width: 100%;
  height: auto;
  border-radius: 8px;
  margin: 16px 0;
}

.content-wrapper blockquote {
  border-left: 4px solid #2563eb;
  padding-left: 16px;
  margin: 16px 0;
  color: #64748b;
  font-style: italic;
}

.content-wrapper code {
  background: #f1f5f9;
  padding: 2px 6px;
  border-radius: 4px;
  font-family: 'Courier New', monospace;
  font-size: 14px;
}

.content-wrapper pre {
  background: #f1f5f9;
  padding: 16px;
  border-radius: 8px;
  overflow-x: auto;
  margin: 16px 0;
}

.content-wrapper pre code {
  background: none;
  padding: 0;
}

/* 操作按钮区域 */
.action-section {
  display: flex;
  justify-content: center;
  padding: 20px 0;
}

.action-buttons {
  display: flex;
  gap: 20px;
  flex-wrap: wrap;
}

.back-btn {
  min-width: 120px;
  height: 48px;
  font-weight: 500;
  border-radius: 8px;
  transition: all 0.3s ease;
  font-size: 15px;
  background: #2563eb;
  border-color: #2563eb;
  color: white;
}

.back-btn:hover {
  background: #1d4ed8;
  border-color: #1d4ed8;
  transform: translateY(-2px);
}

/* 响应式设计 */
@media (max-width: 768px) {
  .container {
    padding: 0 15px;
  }
  
  .breadcrumb-section {
    padding: 20px 0;
  }
  
  .breadcrumb-section .el-breadcrumb {
    font-size: 14px;
  }
  
  .breadcrumb-section .el-breadcrumb__inner {
    padding: 6px 10px;
  }
  
  .main-content {
    padding: 20px 0;
  }
  
  .page-header {
    margin-bottom: 30px;
  }
  
  .header-content h1 {
    font-size: 28px;
  }
  
  .header-content p {
    font-size: 14px;
  }
  
  .news-header {
    padding: 20px 20px 15px 20px;
  }
  
  .news-title {
    font-size: 24px;
  }
  
  .news-body {
    padding: 20px;
  }
  
  .content-wrapper {
    font-size: 15px;
  }
}

@media (max-width: 480px) {
  .breadcrumb-section {
    padding: 15px 0;
  }
  
  .breadcrumb-section .el-breadcrumb {
    font-size: 13px;
  }
  
  .breadcrumb-section .el-breadcrumb__inner {
    padding: 5px 8px;
  }
  
  .main-content {
    padding: 15px 0;
  }
  
  .page-header {
    margin-bottom: 25px;
  }
  
  .header-content h1 {
    font-size: 24px;
  }
  
  .header-content p {
    font-size: 13px;
  }
  
  .news-header {
    padding: 15px 15px 10px 15px;
  }
  
  .news-title {
    font-size: 20px;
  }
  
  .news-body {
    padding: 15px;
  }
  
  .content-wrapper {
    font-size: 14px;
  }
  
  .back-btn {
    height: 44px;
    font-size: 14px;
  }
}
</style>
