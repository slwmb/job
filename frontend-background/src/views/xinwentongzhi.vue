<template>
  <div class="news-list-page">
    <!-- 面包屑导航 -->
    <div class="breadcrumb-section">
      <div class="container">
        <el-breadcrumb separator-class="el-icon-arrow-right">
          <el-breadcrumb-item to="/">首页</el-breadcrumb-item>
          <el-breadcrumb-item>{{lb}}</el-breadcrumb-item>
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
            <h1>{{lb}}</h1>
            <p>查看最新的{{lb}}信息</p>
          </div>
        </div>

        <!-- 新闻列表区域 -->
        <div class="news-list-section">
          <div class="news-card">
            <h2 class="section-title">新闻列表</h2>
            
            <div class="news-items">
              <div v-if="xinwentongzhis.length === 0" class="empty-state">
                <i class="el-icon-news"></i>
                <p>暂无{{lb}}信息</p>
                <span>请稍后再来查看</span>
              </div>
              <div v-else class="news-item" v-for="item in xinwentongzhis" :key="item.id">
                <router-link :to="`/xinwentongzhidetail/`+item.id" class="news-link">
                  <div class="news-content">
                    <div class="news-title">{{item.biaoti}}</div>
                    <div class="news-time">{{item.addtime | dateFormat}}</div>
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
  </div>
</template>
<script>
export default {
  data() {
    return {
      userInfo:{},
      // categoryList: "", //分类列表
      // categoryId: [], // 分类id
      // product: "", // 商品列表
      // productList: "",
      total: 0, // 商品总量
      currentNum: 15, // 每页显示的商品数量
      current: 1, //当前页码
      activeName: "-1", // 分类列表当前选中的id
     // productName: "",// 搜索条件,
      lb:"",
      xinwentongzhistemp:[],
      xinwentongzhis:[],
    //  fuli2s:[],
    };
  },
  created() {
    let lb = this.$route.params.lb;
    this.lb=lb;
   // this.userInfo = JSON.parse(localStorage.getItem("user"));
    this.getxinwentongzhi(lb);
    //this.getGonggao2();
  },
  activated() {
    this.activeName = "-1"; // 初始化分类列表当前选中的id为-1
    this.total = 0; // 初始化商品总量为0
    this.current = 1; //初始化当前页码为1

  },

  watch: {
    // 监听路由变化，更新路由传递了搜索条件
    $route: function(val) {
      if (val.path == "/goods") {
        if (val.query.productName != undefined) {
          this.activeName = "-1";
          this.current = 1;
          this.total = 0;
        //  this.productName = val.query.productName;
        }
      }
    }
  },
  beforeRouteUpdate(to, from, next) {
    // 处理路由参数的变化
    const lb = to.params.lb;
    this.getxinwentongzhi(lb);
    this.lb=lb;
    next();
  },
  methods: {
    goUrl() {
      window.location.href = 'http://localhost:9999'
    },
    // 返回顶部
    backtop() {
      const timer = setInterval(function() {
        const top = document.documentElement.scrollTop || document.body.scrollTop;
        const speed = Math.floor(-top / 5);
        document.documentElement.scrollTop = document.body.scrollTop =
          top + speed;

        if (top === 0) {
          clearInterval(timer);
        }
      }, 20);
    },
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
    // 向后端请求分类列表数据
    getxinwentongzhi(lb) {
      this.$axios
              .get("/api/front/xinwentongzhi", {})
              .then(res => {
                let data = res.data.data;
                let filteredData = []; // 用于存储满足条件的数据

                // 遍历data数组
                data.forEach(item => {
                  if (item.leibie === lb) {
                  filteredData.push(item);

                  }
                });
                this.xinwentongzhis = filteredData;
              })
              .catch(err => {
                return Promise.reject(err);
              });
    },
    //
    // getxinwentongzhi(lb) {
    //   this.$axios
    //           .get("/api/front/xinwentongzhi", {})
    //           .then(res => {
    //
    //             this.xinwentongzhistemp = res.data.data;
    //
    //
    //                     xinwentongzhistemp.forEach(item => {
    //                      if (item.leibie === lb) {
    //
    //                        xinwentongzhis.push(item);
    //
    //                        }
    //
    //           })
    //           .catch(err => {
    //             return Promise.reject(err);
    //           });
    // },

    getData(){
      // 如果分类列表为空则请求全部商品数据，否则请求分类商品数据
      const api =
        this.categoryId.length == 0
          ? "/api/front/getAllProduct"
          : "/api/front/getAllProduct";
      this.$axios
        .post(api, {
          categoryId: this.categoryId[0],
          current: this.current,
          currentNum: this.currentNum
        })
        .then(res => {
          this.product = res.data.data.list;
          this.total = res.data.data.total;
        })
        .catch(err => {
          return Promise.reject(err);
        });
    },
    // 通过搜索条件向后端请求商品数据
    getProductBySearch() {
      this.$axios
        .post("/api/product/getAllProduct", {
          productName: this.productName,
          current: this.current,
          currentNum: this.currentNum
        })
        .then(res => {
          this.product = res.data.Product;
          this.total = res.data.total;
        })
        .catch(err => {
          return Promise.reject(err);
        });
    }
  }
};
</script>

<style scoped>
/* 页面整体样式 */
.news-list-page {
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

/* 新闻列表区域 */
.news-list-section {
  margin-bottom: 40px;
}

.news-card {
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

/* 新闻列表 */
.news-items {
  max-height: 600px;
  overflow-y: auto;
}

.news-item {
  border-bottom: 1px solid #f1f5f9;
  transition: all 0.3s ease;
}

.news-item:last-child {
  border-bottom: none;
}

.news-item:hover {
  background: #f8fafc;
}

.news-link {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 20px 30px;
  text-decoration: none;
  color: inherit;
  transition: all 0.3s ease;
}

.news-content {
  flex: 1;
  display: flex;
  flex-direction: column;
  gap: 8px;
}

.news-title {
  font-size: 16px;
  font-weight: 600;
  color: #1e293b;
  line-height: 1.4;
  transition: color 0.3s ease;
}

.news-item:hover .news-title {
  color: #2563eb;
}

.news-time {
  font-size: 13px;
  color: #94a3b8;
}

.view-detail {
  color: #64748b;
  transition: all 0.3s ease;
  margin-left: 20px;
}

.news-item:hover .view-detail {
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
  
  .section-title {
    font-size: 20px;
    padding: 20px 20px 15px 20px;
  }
  
  .news-link {
    padding: 15px 20px;
    flex-direction: column;
    align-items: flex-start;
    gap: 10px;
  }
  
  .news-content {
    width: 100%;
  }
  
  .view-detail {
    margin-left: 0;
    align-self: flex-end;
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
  
  .news-link {
    padding: 12px 15px;
  }
  
  .news-title {
    font-size: 15px;
  }
  
  .news-time {
    font-size: 12px;
  }
}
</style>
