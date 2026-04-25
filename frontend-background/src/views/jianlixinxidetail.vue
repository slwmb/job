<template>
  <div class="resume-detail-page">
    <!-- 面包屑导航 -->
    <div class="breadcrumb-section">
      <div class="container">
        <el-breadcrumb separator-class="el-icon-arrow-right">
          <el-breadcrumb-item to="/">首页</el-breadcrumb-item>
          <el-breadcrumb-item to="/jianlixinxi">简历信息</el-breadcrumb-item>
          <el-breadcrumb-item>简历详情</el-breadcrumb-item>
        </el-breadcrumb>
      </div>
    </div>

    <!-- 主要内容区域 -->
    <div class="main-content">
      <div class="container">
        <!-- 页面标题 -->
        <div class="page-header">
          <div class="header-content">
            <i class="el-icon-user"></i>
            <h1>简历详情</h1>
            <p>查看简历的详细信息</p>
          </div>
        </div>

        <!-- 信息展示区域 -->
        <div class="info-section">
          <div class="info-card">
            <h2 class="section-title">简历信息</h2>
            
            <!-- 基本信息 -->
            <div class="info-group">
              <h3 class="group-title">基本信息</h3>
              <div class="info-grid">
                <div class="info-item">
                  <span class="label">简历编号：</span>
                  <span class="value">{{jianlixinxidetail.jianlibianhao}}</span>
                </div>
                <div class="info-item">
                  <span class="label">姓名：</span>
                  <span class="value">{{jianlixinxidetail.xingming}}</span>
                </div>
                <div class="info-item">
                  <span class="label">性别：</span>
                  <span class="value">
                    <span v-if="jianlixinxidetail.xingbie==1" class="gender-male">男</span>
                    <span v-else class="gender-female">女</span>
                  </span>
                </div>
                <div class="info-item">
                  <span class="label">手机：</span>
                  <span class="value">{{jianlixinxidetail.shouji}}</span>
                </div>
                <div class="info-item">
                  <span class="label">专业：</span>
                  <span class="value">{{jianlixinxidetail.zhuanye}}</span>
                </div>
                <div class="info-item">
                  <span class="label">用户名：</span>
                  <span class="value">{{jianlixinxidetail.yonghuming}}</span>
                </div>
              </div>
            </div>

            <!-- 个人简介 -->
            <div class="info-group">
              <h3 class="group-title">个人简介</h3>
              <div class="description-content">
                <div v-html="jianlixinxidetail.gerenjianjie || '暂无个人简介'"></div>
              </div>
            </div>

            <!-- 简历文件 -->
            <div class="info-group">
              <h3 class="group-title">简历文件</h3>
              <div class="file-section">
                <div class="file-info">
                  <i class="el-icon-document"></i>
                  <span>简历文件已上传</span>
                </div>
                <el-button 
                  type="primary" 
                  icon="el-icon-download" 
                  @click="download(jianlixinxidetail.wenjian)"
                  class="download-btn">
                  下载简历
                </el-button>
              </div>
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

  export default {
    data() {
      return {
        dis: false, // 控制"加入购物车按钮是否可用"
        jianlixinxiID:'',
        jianlixinxidetail: "", // 简历详细信息
      };
    },
    watch: {
      '$route' (to, from) {
        // 路由发生变化页面刷新
        this.$router.go(0);
      }
    },
    created() {
      this.jianlixinxiID= this.$route.params.id;
      let id = this.$route.params.id;
      this.id = id;
      this.getDetails(id);
    },
    methods: {
      download(xx){
        if (xx) {
          location.href = "http://localhost:9999/"+xx;
        } else {
          this.$message.error('简历文件不存在');
        }
      },
      getDetails(val) {
        this.$axios
                .get("/api/front/getjianlixinxidetail/"+val,)
                .then(res => {
                  this.jianlixinxidetail = res.data.data;
                })
                .catch(err => {
                  return Promise.reject(err);
                });
      },
      addCollect() {
        if (!this.$store.getters.getUser) {
          this.$store.dispatch("setShowLogin", true);
          return;
        }
        
        this.$axios
                .post("/api/front/addCollect", {
                  userId: this.$store.getters.getUser.id,
                  shangpinxinxiID: this.jianlixinxiID
                })
                .then(res => {
                  if (res.data.code == "0") {
                    this.notifySucceed(res.data.msg);
                  } else {
                    this.notifyError(res.data.msg);
                  }
                })
                .catch(err => {
                  return Promise.reject(err);
                });
      },
      // 返回上一页
      goBack() {
        this.$router.go(-1);
      }
    }
  };
</script>
<style scoped>
/* 页面整体样式 */
.resume-detail-page {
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

/* 信息展示区域 */
.info-section {
  margin-bottom: 40px;
}

.info-card {
  background: white;
  border-radius: 12px;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
  border: 1px solid #e2e8f0;
  overflow: hidden;
}

.section-title {
  font-size: 24px;
  font-weight: 600;
  color: #1e293b;
  margin: 0;
  padding: 30px 30px 20px 30px;
  border-bottom: 1px solid #f1f5f9;
}

/* 信息组 */
.info-group {
  padding: 25px 30px;
  border-bottom: 1px solid #f1f5f9;
}

.info-group:last-child {
  border-bottom: none;
}

.group-title {
  font-size: 18px;
  font-weight: 600;
  color: #475569;
  margin: 0 0 20px 0;
  padding-bottom: 10px;
  border-bottom: 2px solid #2563eb;
  display: inline-block;
}

/* 信息网格 */
.info-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
  gap: 15px;
}

.info-item {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 12px 0;
  border-bottom: 1px solid #f1f5f9;
}

.info-item:last-child {
  border-bottom: none;
}

.info-item .label {
  font-weight: 600;
  color: #475569;
  font-size: 14px;
}

.info-item .value {
  color: #1e293b;
  font-size: 14px;
  text-align: right;
  flex: 1;
  margin-left: 20px;
}

/* 性别标签 */
.gender-male {
  background: #dbeafe;
  color: #1e40af;
  padding: 4px 12px;
  border-radius: 20px;
  font-size: 12px;
  font-weight: 500;
}

.gender-female {
  background: #fce7f3;
  color: #be185d;
  padding: 4px 12px;
  border-radius: 20px;
  font-size: 12px;
  font-weight: 500;
}

/* 个人简介 */
.description-content {
  color: #475569;
  line-height: 1.8;
  font-size: 16px;
  margin: 0;
}

/* 文件区域 */
.file-section {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: 20px;
}

.file-info {
  display: flex;
  align-items: center;
  gap: 10px;
  color: #64748b;
}

.file-info i {
  font-size: 20px;
  color: #2563eb;
}

.file-info span {
  font-size: 14px;
  font-weight: 500;
}

.download-btn {
  background: #2563eb;
  border-color: #2563eb;
  border-radius: 8px;
  padding: 10px 20px;
  font-weight: 500;
  transition: all 0.3s ease;
}

.download-btn:hover {
  background: #1d4ed8;
  border-color: #1d4ed8;
  transform: translateY(-2px);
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
  
  .section-title {
    font-size: 20px;
    padding: 20px 20px 15px 20px;
  }
  
  .info-group {
    padding: 20px;
  }
  
  .group-title {
    font-size: 16px;
    margin-bottom: 15px;
  }
  
  .info-grid {
    grid-template-columns: 1fr;
    gap: 10px;
  }
  
  .info-item {
    flex-direction: column;
    align-items: flex-start;
    gap: 5px;
  }
  
  .info-item .value {
    text-align: left;
    margin-left: 0;
  }
  
  .file-section {
    flex-direction: column;
    align-items: stretch;
    gap: 15px;
  }
  
  .action-buttons {
    flex-direction: column;
    gap: 15px;
  }
  
  .back-btn {
    width: 100%;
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
  
  .section-title {
    font-size: 18px;
    padding: 15px 15px 10px 15px;
  }
  
  .info-group {
    padding: 15px;
  }
  
  .group-title {
    font-size: 15px;
    margin-bottom: 12px;
  }
  
  .info-item {
    padding: 8px 0;
  }
  
  .info-item .label {
    font-size: 13px;
  }
  
  .info-item .value {
    font-size: 13px;
  }
  
  .description-content {
    font-size: 14px;
  }
  
  .file-info span {
    font-size: 13px;
  }
  
  .download-btn {
    padding: 8px 16px;
    font-size: 14px;
  }
  
  .back-btn {
    height: 44px;
    font-size: 14px;
  }
}
</style>
