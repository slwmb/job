<template>
  <div class="home-container">
    <!-- 岗位推荐区域 -->
    <div id="works" class="section-modern">
      <div class="container-modern">
        <div class="section-header">
          <h2 class="section-title">岗位 <strong>推荐</strong></h2>
          <div class="title-underline"></div>
        </div>
        <div class="job-list">
          <div class="job-item" v-for="(item, index) in objssp.slice(0, 5)" :key="item.id">
            <div class="job-time">
              <span class="time-text">{{ item.addtime | timeAgo }}</span>
            </div>
            <div class="job-logo">
              <img :src="`/api/`+item.tupian" alt="企业logo">
            </div>
            <div class="job-info">
              <h3 class="job-name">{{ item.gangweimingcheng }}</h3>
              <p class="job-requirement">需求人数：{{ item.xuqiurenshu }}人</p>
            </div>
            <div class="job-details">
              <div class="salary">
                <i class="el-icon-money" style="color: #2563eb;"></i>
                <span>{{ item.xinzi }}</span>
              </div>
              <div class="location">
                <i class="el-icon-location" style="color: #2563eb;"></i>
                <span>{{ item.gongzuodidian }}</span>
              </div>
            </div>
            <div class="job-actions">
              <router-link :to="`/gangweixinxidetail/`+item.id" class="detail-btn">
                Detail
              </router-link>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- 轮播图和就业指导新闻区域 -->
    <div id="carousel-news-section" class="section-modern">
      <div class="container-modern">
        <div class="news-carousel-grid">
          <!-- 左侧就业指导新闻 -->
          <div class="news-section">
            <div class="section-header">
              <h2 class="section-title">就业 <strong>指导</strong></h2>
              <div class="title-underline"></div>
            </div>
            <div class="news-list">
              <div class="news-item" v-for="item in jiuyezhidaoNews" :key="item.id">
                <router-link :to="`/xinwentongzhidetail/`+item.id" class="news-link">
                  <div class="news-content">
                    <h4 class="news-title">{{ item.biaoti }}</h4>
                    <p class="news-date">{{item.addtime | dateFormat}}</p>
                  </div>
                </router-link>
              </div>
            </div>
          </div>
          
          <!-- 右侧轮播图 -->
          <div class="carousel-section">
            <div class="carousel-container">
              <el-carousel style="height: 460px; border-radius: 12px; overflow: hidden;">
                <el-carousel-item v-for="item in carouselItems" :key="item.id" style="height: 460px">
                  <img :src="'/api/'+item.tupian" style="height: 460px; width: 100%; object-fit: cover;"/>
                </el-carousel-item>
              </el-carousel>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- 企业信息区域 -->
    <div id="team" class="section-modern">
      <div class="container-modern">
        <div class="section-header">
          <h2 class="section-title">企业 <strong>信息</strong></h2>
          <div class="title-underline"></div>
          <p class="section-subtitle">创新引领，共创未来！</p>
        </div>
        <div class="company-grid">
          <div class="company-card" v-for="item in objstx" :key="item.id">
            <router-link :to="`/qiyexinxidetail/`+item.id" class="company-link">
              <div class="company-image">
                <img :src="`/api/`+item.qiyezhaopian" alt="企业照片">
              </div>
              <div class="company-content">
                <h3 class="company-name">{{item.qiyemingcheng}}</h3>
                <p class="company-date">{{item.addtime}}</p>
              </div>
            </router-link>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>
<script>
import {mapActions} from "vuex";

export default {
  filters: {
    dateFormat(time) {
      if (!time) return '';
      let date = new Date(time);
      let year = date.getFullYear();
      let month = (date.getMonth() + 1).toString().padStart(2, '0');
      let day = date.getDate().toString().padStart(2, '0');
      return `${year}-${month}-${day}`;
    },
    timeAgo(time) {
      if (!time) return '';
      const now = new Date();
      const postTime = new Date(time);
      const diffInSeconds = Math.floor((now - postTime) / 1000);

      if (diffInSeconds < 60) {
        return `${diffInSeconds}秒前`;
      } else if (diffInSeconds < 3600) {
        return `${Math.floor(diffInSeconds / 60)}分钟前`;
      } else if (diffInSeconds < 86400) {
        return `${Math.floor(diffInSeconds / 3600)}小时前`;
      } else {
        return `${Math.floor(diffInSeconds / 86400)}天前`;
      }
    }
  },
  data() {
    return {
      objssp: [],
      objstx: [],
      wbjxwtz1: [],
      carouselItems: [], // 轮播图数据
      jiuyezhidaoNews: [], // 就业指导新闻数据
    };
  },
  watch: {
    '$route'(to, from) {
      this.$router.go(0)
    },
  },
  created() {
    let user = localStorage.getItem("user");
    if (user) {
      this.userInfo = JSON.parse(localStorage.getItem("user"));
    }
    this.loadTablesp(8);
	this.loadTabletx(4);
	this.loadCarouselItems();
	this.loadJiuyezhidaoNews();
  },

  methods: {
    ...mapActions(["setUser", "setShowLogin", "setShoppingCart"]),
    goUrl() {
      window.location.href = 'http://localhost:9999'
    },

    loadTablesp(ns) {
        this.$axios
                .post("/api/front/gangweixinxi", {})
                .then(res => {
                  let data = res.data.data.list;
                  let filteredData = [];
                  let i=0;
                  data.forEach(item => {
                    i++;
                    if(i<=ns)
                    {
                      filteredData.push(item);
                    }
                  });
                  this.objssp = filteredData;
                });
      },
    loadTabletx(ns) {
        this.$axios
                .post("/api/front/qiyexinxi", {})
                .then(res => {

                  let data = res.data.data.list;
                  let filteredData = [];
                  let i=0;
                  data.forEach(item => {
                    i++;
                    if(i<=ns)
                    {
                      filteredData.push(item);
                    }
                  });
                  this.objstx = filteredData;
                });
      },
    // 获取轮播图数据
    loadCarouselItems() {
        this.$axios
                .get("/api/front/bianhuantu", {})
                .then(res => {
                  let data = res.data.data;
                  let filteredData = [];
                  data.forEach(item => {
                    filteredData.push(item);
                  });
                  this.carouselItems = filteredData;
                })
                .catch(err => {
                  return Promise.reject(err);
                });
      },
    // 获取就业指导新闻数据
    loadJiuyezhidaoNews() {
        this.$axios
                .get("/api/front/xinwentongzhi", {})
                .then(res => {
                  let data = res.data.data;
                  let filteredData = []; // 用于存储满足条件的数据
                  let count = 0; // 计数器，只取前4条

                  // 遍历data数组
                  data.forEach(item => {
                    if (item.leibie === "就业指导" && count < 4) {
                      filteredData.push(item);
                      count++;
                    }
                  });
                  this.jiuyezhidaoNews = filteredData;
                })
                .catch(err => {
                  return Promise.reject(err);
                });
      },


  }
};
</script>
<style scoped>
/* 全局容器 */
.home-container {
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 20px;
}

/* 通用区域样式 */
.section-modern {
  padding: 80px 0;
  background: white;
}

.section-modern:nth-child(even) {
  background: #f8fafc;
}

.container-modern {
  max-width: 1200px;
  margin: 0 auto;
}

/* 标题样式 */
.section-header {
  text-align: center;
  margin-bottom: 60px;
}

.section-title {
  font-size: 36px;
  font-weight: bold;
  color: #1e293b;
  margin-bottom: 20px;
}

.section-title strong {
  color: #2563eb;
}

.title-underline {
  width: 60px;
  height: 4px;
  background: #2563eb;
  margin: 0 auto;
  border-radius: 2px;
}

.section-subtitle {
  font-size: 18px;
  color: #64748b;
  margin-top: 15px;
}

/* 岗位推荐区域 */
.job-list {
  display: flex;
  flex-direction: column;
  gap: 15px;
}

.job-item {
  display: flex;
  align-items: center;
  background: white;
  border-radius: 12px;
  overflow: hidden;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.06);
  transition: all 0.3s ease;
  padding: 20px;
  border: 1px solid #e2e8f0;
}

.job-item:hover {
  transform: translateY(-2px);
  box-shadow: 0 4px 16px rgba(0, 0, 0, 0.1);
  border-color: #2563eb;
}

.job-time {
  width: 100px;
  text-align: center;
  margin-right: 20px;
}

.time-text {
  display: inline-block;
  background: #f1f5f9;
  color: #64748b;
  padding: 6px 12px;
  border-radius: 6px;
  font-size: 12px;
  font-weight: 500;
}

.job-logo {
  width: 50px;
  height: 50px;
  border-radius: 50%;
  overflow: hidden;
  margin-right: 20px;
  flex-shrink: 0;
}

.job-logo img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.job-info {
  flex: 1;
  margin-right: 20px;
}

.job-name {
  font-size: 16px;
  font-weight: 600;
  color: #1e293b;
  margin-bottom: 4px;
  line-height: 1.3;
}

.job-requirement {
  font-size: 13px;
  color: #64748b;
  margin: 0;
}

.job-details {
  display: flex;
  flex-direction: row;
  gap: 30px;
  margin-right: 20px;
  min-width: 250px;
  margin-left: -20px;
}

.salary, .location {
  display: flex;
  align-items: center;
  font-size: 13px;
  font-weight: 500;
  min-width: 80px;
}

.salary {
  color: #059669;
  flex-shrink: 0;
}

.salary i {
  color: #2563eb;
  font-size: 16px;
  margin-right: 4px;
  width: 16px;
  text-align: center;
}

.location {
  color: #64748b;
  flex: 1;
}

.location i {
  color: #2563eb;
  font-size: 16px;
  margin-right: 4px;
  width: 16px;
  text-align: center;
}

.job-actions {
  flex-shrink: 0;
}

.detail-btn {
  display: inline-block;
  background: #2563eb;
  color: white;
  padding: 8px 16px;
  border-radius: 6px;
  text-decoration: none;
  font-size: 13px;
  font-weight: 500;
  transition: all 0.3s ease;
}

.detail-btn:hover {
  background: #1d4ed8;
  transform: translateY(-1px);
}

/* 轮播图和新闻区域样式 */
#carousel-news-section {
  padding: 60px 0;
  background-color: #e0f2fe;
  width: 100vw;
  margin-left: calc(-50vw + 50%);
}

.news-carousel-grid {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 30px;
  align-items: start;
}

.news-section {
  background: white;
  border-radius: 12px;
  padding: 30px;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
  height: 460px;
  display: flex;
  flex-direction: column;
  box-sizing: border-box;
}

.news-list {
  margin-top: 30px;
  flex: 1;
  overflow-y: auto;
  height: calc(460px - 120px);
}

.news-item {
  border-bottom: 1px solid #e2e8f0;
  transition: all 0.3s ease;
}

.news-item:last-child {
  border-bottom: none;
}

.news-item:hover {
  background: #f8fafc;
  margin: 0 -15px;
  padding: 0 15px;
  border-radius: 8px;
}

.news-link {
  text-decoration: none;
  color: inherit;
  display: block;
  padding: 15px 0;
}

.news-content {
  display: flex;
  justify-content: space-between;
  align-items: center;
  gap: 20px;
}

.news-title {
  font-size: 16px;
  font-weight: 500;
  color: #1e293b;
  margin: 0;
  flex: 1;
  line-height: 1.4;
}

.news-date {
  font-size: 14px;
  color: #64748b;
  margin: 0;
  white-space: nowrap;
}

/* 轮播图区域 */
.carousel-section {
  display: flex;
  justify-content: center;
  align-items: center;
  height: 460px;
}

.carousel-container {
  width: 100%;
  border-radius: 12px;
  overflow: hidden;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
  height: 460px;
}

/* 企业信息区域 */
.company-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 30px;
}

.company-card {
  background: white;
  border-radius: 12px;
  overflow: hidden;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
  transition: all 0.3s ease;
}

.company-card:hover {
  transform: translateY(-4px);
  box-shadow: 0 8px 24px rgba(0, 0, 0, 0.12);
}

.company-link {
  text-decoration: none;
  color: inherit;
  display: block;
}

.company-image {
  height: 180px;
  overflow: hidden;
  display: flex;
  align-items: center;
  justify-content: center;
  background: #f8fafc;
}

.company-image img {
  width: 120px;
  height: 120px;
  object-fit: cover;
  border-radius: 50%;
  transition: transform 0.3s ease;
}

.company-card:hover .company-image img {
  transform: scale(1.1);
}

.company-content {
  padding: 20px;
  text-align: center;
}

.company-name {
  font-size: 18px;
  font-weight: 600;
  color: #1e293b;
  margin-bottom: 10px;
  line-height: 1.4;
}

.company-date {
  font-size: 14px;
  color: #64748b;
  margin: 0;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .home-container {
    padding: 0 15px;
  }
  
  .section-modern {
    padding: 60px 0;
  }
  
  .section-title {
    font-size: 28px;
  }
  
  .news-carousel-grid {
    grid-template-columns: 1fr;
    gap: 30px;
  }
  
  .news-section {
    height: auto;
    min-height: 360px;
  }
  
  .carousel-section {
    height: 360px;
  }
  
  .carousel-container {
    height: 360px;
  }
  
  .job-list {
    flex-direction: column;
    gap: 15px;
  }

  .job-item {
    flex-direction: column;
    align-items: flex-start;
    padding: 15px;
    gap: 15px;
  }

  .job-time {
    width: 100%;
    text-align: left;
    margin-bottom: 0;
  }

  .job-logo {
    width: 60px;
    height: 60px;
    margin-right: 0;
    margin-bottom: 0;
  }

  .job-info {
    margin-right: 0;
    width: 100%;
  }

  .job-details {
    margin-right: 0;
    flex-direction: row;
    gap: 20px;
    align-items: center;
    width: 100%;
    justify-content: flex-start;
    min-width: auto;
    margin-left: 0;
  }

  .salary, .location {
    min-width: auto;
  }

  .location {
    flex: 1;
  }

  .job-actions {
    margin-left: 0;
    width: 100%;
    text-align: center;
  }

  .company-grid {
    grid-template-columns: 1fr;
    gap: 20px;
  }
  
  .news-content {
    flex-direction: column;
    align-items: flex-start;
    gap: 10px;
  }
  
  .news-date {
    white-space: normal;
  }
}

@media (max-width: 480px) {
  .section-title {
    font-size: 24px;
  }
  
  .news-section {
    padding: 20px;
  }
  
  .job-content,
  .company-content {
    padding: 15px;
  }
}
</style>
