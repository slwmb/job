
<template>
  <div class="resume-list-page">
    <!-- 面包屑导航 -->
    <div class="breadcrumb-section">
      <div class="container">
        <el-breadcrumb separator-class="el-icon-arrow-right">
          <el-breadcrumb-item to="/">首页</el-breadcrumb-item>
          <el-breadcrumb-item>简历信息</el-breadcrumb-item>
        </el-breadcrumb>
      </div>
    </div>

    <!-- 主要内容区域 -->
    <div class="main-content">
      <div class="container">
        <!-- 页面标题 -->
        <div class="page-header">
          <div class="header-content">
            <i class="el-icon-document"></i>
            <h1>简历信息</h1>
            <p>查看和管理所有简历信息</p>
          </div>
        </div>

        <!-- 搜索区域 -->
        <div class="search-section">
          <div class="search-card">
            <el-form :inline="true" :model="formInline" class="search-form">
              <el-form-item>
                <el-input 
                  size="medium" 
                  v-model="formInline.jianlibianhao" 
                  placeholder="搜索简历编号..."
                  prefix-icon="el-icon-document"
                  class="search-input">
                </el-input>
              </el-form-item>
              <el-form-item>
                <el-input 
                  size="medium" 
                  v-model="formInline.xingming" 
                  placeholder="搜索姓名..."
                  prefix-icon="el-icon-user"
                  class="search-input">
                </el-input>
              </el-form-item>
              <el-form-item>
                <el-input 
                  size="medium" 
                  v-model="formInline.shouji" 
                  placeholder="搜索手机号..."
                  prefix-icon="el-icon-phone"
                  class="search-input">
                </el-input>
              </el-form-item>
              <el-form-item>
                <el-button 
                  size="medium" 
                  type="primary" 
                  icon="el-icon-search" 
                  @click="search"
                  class="search-btn">
                  搜索
                </el-button>
              </el-form-item>
            </el-form>
          </div>
        </div>

        <!-- 简历列表区域 -->
        <div class="resume-list-section">
          <!-- 表头 -->
          <div class="list-header">
            <div class="header-item resume-id">简历编号</div>
            <div class="header-item name">姓名</div>
            <div class="header-item phone">手机</div>
            <div class="header-item major">专业</div>
            <div class="header-item actions">操作</div>
          </div>

          <!-- 简历列表 -->
          <div class="resume-items">
            <div v-if="jianlixinxi.length === 0" class="empty-state">
              <i class="el-icon-document"></i>
              <p>暂无简历信息</p>
              <span>请尝试调整搜索条件</span>
            </div>
            <div v-else class="resume-item" v-for="item in jianlixinxi" :key="item.id">
              <router-link :to="`/jianlixinxidetail/`+item.id" class="resume-link">
                <div class="item-content">
                  <div class="resume-id">{{item.jianlibianhao}}</div>
                  <div class="name">{{item.xingming}}</div>
                  <div class="phone">{{item.shouji}}</div>
                  <div class="major">{{item.zhuanye}}</div>
                </div>
                <div class="view-detail">
                  <i class="el-icon-arrow-right"></i>
                </div>
              </router-link>
            </div>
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
	  	jianlixinxi: "", // 数据列表
        userInfo:{},
        total: 0, // 商品总量
        currentPage:0,
        currentNum: 10, // 每页显示的商品数量
        current: 1, //当前页码
        activeName: "-1", // 分类列表当前选中的id
        formInline: {
          page: 1,
          limit: 10,
        },
      };
    },
    created() {
      this.getjianlixinxi();
    },
    activated() {
      this.activeName = "-1"; // 初始化分类列表当前选中的id为-1
      this.total = 0; // 初始化商品总量为0
      this.current = 1; //初始化当前页码为1
    },

    methods: {
      // 页码变化调用currentChange方法
      currentChange(current) {
        this.current = current;
        if (this.productName != "") {
          this.getProductBySearch();
        } else {
          this.getData();
        }
        this.backtop();
      },
	  search() {
        this.getjianlixinxi(this.formInline)
      },
      // 向后端请求分类列表数据
      getjianlixinxi(parameter) {
        this.$axios
               .post("/api/front/jianlixinxi", {...parameter})
                .then(res => {
                  debugger
                  this.jianlixinxi = res.data.data.list;
                  this.currentPage = this.formInline.current
                  this.pageSize = this.formInline.currentNum
                  this.total = res.data.data.total
                })
                .catch(err => {
                  return Promise.reject(err);
                });
      },



    }
  };
</script>
<style scoped>
/* 页面整体样式 */
.resume-list-page {
  background-color: #f8fafc;
  min-height: 100vh;
}

.container {
  max-width: 1200px;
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

/* 搜索区域 */
.search-section {
  margin-bottom: 40px;
}

.search-card {
  background: white;
  border-radius: 12px;
  padding: 30px;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.06);
  border: 1px solid #e2e8f0;
}

.search-form {
  display: flex;
  align-items: center;
  gap: 20px;
  flex-wrap: wrap;
}

.search-input {
  width: 200px;
}

.search-input .el-input__inner {
  border-radius: 8px;
  border: 1px solid #e2e8f0;
  transition: all 0.3s ease;
}

.search-input .el-input__inner:focus {
  border-color: #2563eb;
  box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.1);
}

.search-btn {
  background: #2563eb;
  border: none;
  border-radius: 8px;
  padding: 12px 24px;
  font-weight: 500;
  transition: all 0.3s ease;
}

.search-btn:hover {
  background: #1d4ed8;
  transform: translateY(-1px);
}

/* 简历列表区域 */
.resume-list-section {
  background: white;
  border-radius: 12px;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.06);
  border: 1px solid #e2e8f0;
  overflow: hidden;
}

/* 表头 */
.list-header {
  display: grid;
  grid-template-columns: 1fr 1fr 1fr 1fr 100px;
  gap: 20px;
  padding: 20px 30px;
  background: #f8fafc;
  border-bottom: 1px solid #e2e8f0;
  font-weight: 600;
  color: #475569;
  font-size: 14px;
}

.header-item {
  padding: 10px 0;
}

.header-item.resume-id {
  grid-column: 1;
}

.header-item.name {
  grid-column: 2;
}

.header-item.phone {
  grid-column: 3;
}

.header-item.major {
  grid-column: 4;
}

.header-item.actions {
  grid-column: 5;
  text-align: center;
}

/* 简历列表 */
.resume-items {
  max-height: 600px;
  overflow-y: auto;
}

.resume-item {
  border-bottom: 1px solid #f1f5f9;
  transition: all 0.3s ease;
}

.resume-item:last-child {
  border-bottom: none;
}

.resume-item:hover {
  background: #f8fafc;
}

.resume-link {
  display: grid;
  grid-template-columns: 1fr 1fr 1fr 1fr 100px;
  gap: 20px;
  padding: 20px 30px;
  text-decoration: none;
  color: inherit;
  align-items: center;
}

.item-content {
  display: contents;
}

.resume-id, .name, .phone, .major {
  padding: 10px 0;
  color: #1e293b;
  font-size: 14px;
}

.resume-id {
  grid-column: 1;
  font-weight: 500;
  color: #2563eb;
}

.name {
  grid-column: 2;
  font-weight: 600;
}

.phone {
  grid-column: 3;
}

.major {
  grid-column: 4;
}

.view-detail {
  grid-column: 5;
  text-align: center;
  color: #64748b;
  transition: all 0.3s ease;
}

.resume-item:hover .view-detail {
  color: #2563eb;
  transform: translateX(5px);
}

.view-detail i {
  font-size: 18px;
}

/* 空状态 */
.empty-state {
  text-align: center;
  padding: 80px 20px;
  color: #94a3b8;
}

.empty-state i {
  font-size: 48px;
  margin-bottom: 20px;
  display: block;
}

.empty-state p {
  font-size: 18px;
  color: #475569;
  margin-bottom: 10px;
  font-weight: 500;
}

.empty-state span {
  font-size: 14px;
  color: #94a3b8;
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
  
  .search-section {
    margin-bottom: 30px;
  }
  
  .search-form {
    flex-direction: column;
    align-items: stretch;
    gap: 15px;
  }
  
  .search-input {
    width: 100%;
  }
  
  .search-btn {
    width: 100%;
  }
  
  .list-header {
    grid-template-columns: 1fr;
    gap: 10px;
    padding: 15px 20px;
  }
  
  .header-item {
    text-align: center;
    padding: 8px 0;
  }
  
  .resume-link {
    grid-template-columns: 1fr;
    gap: 10px;
    padding: 15px 20px;
    text-align: center;
  }
  
  .resume-id, .name, .phone, .major {
    grid-column: 1;
    padding: 5px 0;
  }
  
  .view-detail {
    grid-column: 1;
    margin-top: 10px;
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
  
  .search-card {
    padding: 20px;
  }
  
  .list-header {
    padding: 12px 15px;
  }
  
  .resume-link {
    padding: 12px 15px;
  }
}
</style>
