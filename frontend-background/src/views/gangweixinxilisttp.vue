<template>
  <div class="job-list-page">
    <!-- 面包屑导航 -->
    <div class="breadcrumb-section">
      <div class="container">
        <el-breadcrumb separator-class="el-icon-arrow-right">
          <el-breadcrumb-item to="/">首页</el-breadcrumb-item>
          <el-breadcrumb-item>岗位信息</el-breadcrumb-item>
        </el-breadcrumb>
      </div>
    </div>

    <!-- 主要内容区域 -->
    <div class="main-content">
      <div class="container">
        <!-- 搜索区域 -->
        <div class="search-section">
          <div class="search-card">
            <el-form :inline="true" :model="formInline" class="search-form">
              <el-form-item>
                <el-input 
                  size="medium" 
                  v-model="formInline.gangweimingcheng" 
                  placeholder="搜索岗位名称..."
                  prefix-icon="el-icon-search"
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

        <!-- 岗位列表区域 -->
        <div class="job-list-section">
          <gangweixinxilisttp :list="gangweixinxi" v-if="gangweixinxi.length>0"></gangweixinxilisttp>
          <div v-else class="empty-state">
            <i class="el-icon-search"></i>
            <p>抱歉没有找到相关的岗位信息</p>
            <span>请尝试调整搜索条件</span>
          </div>
        </div>

        <!-- 分页区域 -->
        <div class="pagination-section">
          <el-pagination 
            background 
            layout="prev, pager, next" 
            :current-page="currentPage" 
            :page-size="currentNum" 
            :total="total" 
            @current-change="currentChange"
            class="pagination">
          </el-pagination>
        </div>
      </div>
    </div>
  </div>
</template>
<script>
  export default {
    data() {
      return {
        gangweixinxi: "", // 商品列表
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
      this.getgangweixinxi();
    },
    activated() {
    },
    methods: {
      currentChange(val) {
        this.formInline.current = val
        this.getgangweixinxi(this.formInline)
      },
      search() {
        this.getgangweixinxi(this.formInline)
      },
      getgangweixinxi(parameter) {
        this.$axios
                .post("/api/front/gangweixinxi", {...parameter})
                .then(res => {
                  this.gangweixinxi = res.data.data.list;
                  this.currentPage = this.formInline.current
                  this.pageSize = this.formInline.currentNum
                  this.total = res.data.data.total
                })
                .catch(err => {
                  return Promise.reject(err);
                });
      },
    },
  };
</script>
<style scoped>
/* 页面整体样式 */
.job-list-page {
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
}

.search-input {
  width: 400px;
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

/* 岗位列表区域 */
.job-list-section {
  margin-bottom: 40px;
}

/* 空状态 */
.empty-state {
  text-align: center;
  padding: 80px 20px;
  background: white;
  border-radius: 12px;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.06);
  border: 1px solid #e2e8f0;
}

.empty-state i {
  font-size: 48px;
  color: #cbd5e1;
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

/* 分页区域 */
.pagination-section {
  display: flex;
  justify-content: center;
  padding: 20px 0;
}

.pagination .el-pagination.is-background .el-pager li:not(.disabled).active {
  background-color: #2563eb;
  color: white;
}

.pagination .el-pagination.is-background .el-pager li:not(.disabled):hover {
  color: #2563eb;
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
  
  .main-content {
    padding: 20px 0;
  }
  
  .search-section {
    margin-bottom: 30px;
  }
  
  .job-list-section {
    margin-bottom: 30px;
  }
}
</style>