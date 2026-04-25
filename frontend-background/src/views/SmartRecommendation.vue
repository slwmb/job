<template>
  <div class="smart-recommendation-page">
    <!-- 页面头部 -->
    <div class="page-header">
      <div class="container">
        <div class="header-content">
          <h1 class="page-title">
            <i class="fa fa-magic"></i>
            智能岗位推荐
          </h1>
          <p class="page-subtitle">基于您的偏好，为您推荐最适合的岗位</p>
        </div>
      </div>
    </div>

    <!-- 主要内容区域 -->
    <div class="main-content">
      <div class="container">
        <!-- 推荐表单区域 -->
        <div class="recommendation-form-section">
          <!-- 功能介绍卡片 -->
          <div class="intro-card">
            <div class="intro-header">
              <i class="fa fa-lightbulb-o"></i>
              <h3>功能说明</h3>
            </div>
            <div class="intro-content">
              <p class="intro-text">
                智能岗位推荐就像是一个<strong>智能求职助手</strong>，你只需要告诉它你想要什么工作、期望的工资范围和工作地点，它就会自动帮你从所有招聘岗位中筛选出最合适的，并且按照匹配程度从高到低排序展示给你。
              </p>
              <div class="intro-features">
                <div class="feature-item">
                  <i class="fa fa-check-circle"></i>
                  <span>智能匹配岗位名称（40分）</span>
                </div>
                <div class="feature-item">
                  <i class="fa fa-check-circle"></i>
                  <span>精准筛选薪资范围（30分）</span>
                </div>
                <div class="feature-item">
                  <i class="fa fa-check-circle"></i>
                  <span>优先推荐新鲜岗位（10分）</span>
                </div>
              </div>
              <p class="intro-tip">
                💡 <strong>小贴士：</strong>填写越详细，推荐越精准！系统会根据你的偏好自动学习，下次推荐会更符合你的需求。
              </p>
            </div>
          </div>

          <div class="form-card">
            <h2 class="form-title">设置您的求职偏好</h2>
            <div class="form-content">
              <div class="form-row">
                <div class="form-group">
                  <label class="form-label">期望岗位名称 *</label>
                  <input 
                    type="text" 
                    v-model="recommendationForm.gangweimingcheng" 
                    placeholder="如：Java开发工程师、产品经理等"
                    class="form-input"
                    required>
                </div>
                <div class="form-group">
                  <label class="form-label">期望工作地点</label>
                  <input 
                    type="text" 
                    v-model="recommendationForm.gongzuodidian" 
                    placeholder="如：北京、上海、深圳等"
                    class="form-input">
                </div>
              </div>
              
              <div class="form-row">
                <div class="form-group">
                  <label class="form-label">期望最低薪资</label>
                  <input 
                    type="number" 
                    v-model="recommendationForm.xinziMin" 
                    placeholder="最低薪资"
                    class="form-input">
                </div>
                <div class="form-group">
                  <label class="form-label">期望最高薪资</label>
                  <input 
                    type="number" 
                    v-model="recommendationForm.xinziMax" 
                    placeholder="最高薪资"
                    class="form-input">
                </div>
                <div class="form-group">
                  <label class="form-label">经验要求</label>
                  <select v-model="recommendationForm.jingyan" class="form-select">
                    <option value="">不限</option>
                    <option value="无经验">无经验</option>
                    <option value="1年以下">1年以下</option>
                    <option value="1-3年">1-3年</option>
                    <option value="3-5年">3-5年</option>
                    <option value="5-10年">5-10年</option>
                    <option value="10年以上">10年以上</option>
                  </select>
                </div>
                <div class="form-group">
                  <label class="form-label">学历要求</label>
                  <select v-model="recommendationForm.xueli" class="form-select">
                    <option value="">不限</option>
                    <option value="高中">高中</option>
                    <option value="中专">中专</option>
                    <option value="大专">大专</option>
                    <option value="本科">本科</option>
                    <option value="硕士">硕士</option>
                    <option value="博士">博士</option>
                  </select>
                </div>
              </div>
              
              <div class="form-actions">
                <button 
                  @click="getRecommendations" 
                  class="recommend-btn"
                  :disabled="!recommendationForm.gangweimingcheng || loading">
                  <i class="fa fa-magic" v-if="!loading"></i>
                  <i class="fa fa-spinner fa-spin" v-else></i>
                  {{ loading ? '正在推荐中...' : '获取智能推荐' }}
                </button>
              </div>
            </div>
          </div>
        </div>

        <!-- 推荐结果区域 -->
        <div class="recommendation-results-section" v-if="recommendations.length > 0">
          <div class="results-header">
            <h2 class="results-title">
              <i class="fa fa-star"></i>
              为您推荐 {{ recommendations.length }} 个岗位
            </h2>
            <div class="results-summary">
              <span class="summary-item">
                <i class="fa fa-filter"></i>
                基于您的偏好筛选
              </span>
              <span class="summary-item">
                <i class="fa fa-clock-o"></i>
                实时推荐结果
              </span>
            </div>
          </div>
          
          <div class="results-grid">
            <div 
              v-for="job in recommendations" 
              :key="job.id" 
              class="job-card"
              @click="goToJobDetail(job.id)">
              <div class="job-header">
                <div class="job-title-section">
                  <h3 class="job-title">{{job.gangweimingcheng}}</h3>
                  <div class="job-category" v-if="job.gangweileibie">
                    <el-tag size="small" type="primary">{{job.gangweileibie}}</el-tag>
                  </div>
                </div>
                <div class="job-salary">{{job.xinzi}}</div>
              </div>
              
              <div class="job-company">
                <i class="fa fa-building"></i>
                {{job.qiyemingcheng}}
              </div>
              
              <div class="job-location">
                <i class="fa fa-map-marker"></i>
                {{job.gongzuodidian}}
              </div>
              
              <div class="job-requirements">
                <div class="requirement-item" v-if="job.jingyan">
                  <i class="fa fa-clock-o"></i>
                  <span>{{job.jingyan}}</span>
                </div>
                <div class="requirement-item" v-if="job.xueli">
                  <i class="fa fa-graduation-cap"></i>
                  <span>{{job.xueli}}</span>
                </div>
              </div>
              
              <div class="job-score" v-if="job.recommend_score">
                <div class="score-label">推荐指数</div>
                <div class="score-value">
                  <el-rate 
                    :value="parseFloat(job.recommend_score)" 
                    disabled 
                    size="small" 
                    :max="5"
                    show-score>
                  </el-rate>
                </div>
              </div>
              
              <div class="job-actions">
                <button class="view-detail-btn">
                  <i class="fa fa-eye"></i>
                  查看详情
                </button>
              </div>
            </div>
          </div>
        </div>

        <!-- 无结果提示 -->
        <div class="no-results" v-if="showNoResults">
          <div class="no-results-content">
            <i class="fa fa-search"></i>
            <h3>暂无符合条件的推荐岗位</h3>
            <p>建议您调整搜索条件，或者稍后再试</p>
            <button @click="resetForm" class="reset-btn">
              <i class="fa fa-refresh"></i>
              重新设置条件
            </button>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script>
export default {
  name: 'SmartRecommendation',
  data() {
    return {
      recommendationForm: {
        gangweimingcheng: '',
        gongzuodidian: '',
        xinziMin: '',
        xinziMax: '',
        jingyan: '',
        xueli: ''
      },
      recommendations: [],
      loading: false,
      showNoResults: false
    };
  },
  created() {
    // 页面加载时检查登录状态
    this.checkLoginStatus();
  },
  methods: {
    // 检查登录状态
    checkLoginStatus() {
      if (!this.$store.getters.getUser) {
        // 如果Vuex中没有用户信息，尝试从localStorage恢复
        let user = localStorage.getItem("user");
        if (user) {
          try {
            const userData = JSON.parse(user);
            if (userData && userData.yonghuming) {
              // 同步到Vuex
              this.$store.dispatch("setUser", userData);
            } else {
              this.showLoginPrompt();
              return;
            }
          } catch (error) {
            console.error('解析localStorage失败:', error);
            this.showLoginPrompt();
            return;
          }
        } else {
          this.showLoginPrompt();
          return;
        }
      }
      
      // 用户已登录，可以正常使用
      console.log('用户已登录，可以正常使用智能推荐功能');
    },
    
    // 显示登录提示
    showLoginPrompt() {
      this.$message.warning('请先登录后再使用智能岗位推荐功能');
      this.$store.dispatch("setShowLogin", true);
    },
    
    // 获取智能推荐
    getRecommendations() {
      // 再次检查登录状态
      if (!this.$store.getters.getUser) {
        this.showLoginPrompt();
        return;
      }
      
      if (!this.recommendationForm.gangweimingcheng) {
        this.$message.warning('请输入期望岗位名称');
        return;
      }
      
      this.loading = true;
      this.showNoResults = false;
      
      const params = {
        gangweimingcheng: this.recommendationForm.gangweimingcheng,
        xinziMin: this.recommendationForm.xinziMin || 0,
        xinziMax: this.recommendationForm.xinziMax || 99999,
        gongzuodidian: this.recommendationForm.gongzuodidian,
        jingyan: this.recommendationForm.jingyan,
        xueli: this.recommendationForm.xueli,
        yonghuming: this.$store.getters.getUser.yonghuming || '',
        limit: 20
      };
      
      this.$axios.post('/api/gangweixinxi/recommend', params)
        .then(res => {
          this.loading = false;
          if (res.data.code === '0') {
            this.recommendations = res.data.data;
            if (this.recommendations.length === 0) {
              this.showNoResults = true;
              this.$message.info('暂无符合条件的推荐岗位');
            } else {
              this.$message.success(`找到 ${this.recommendations.length} 个推荐岗位`);
            }
          } else {
            this.$message.error(res.data.msg || '获取推荐失败');
          }
        })
        .catch(err => {
          this.loading = false;
          console.error('获取智能推荐失败:', err);
          this.$message.error('获取智能推荐失败，请稍后再试');
        });
    },
    
    // 跳转到岗位详情
    goToJobDetail(jobId) {
      this.$router.push(`/gangweixinxidetail/${jobId}`);
    },
    
    // 重置表单
    resetForm() {
      this.recommendationForm = {
        gangweimingcheng: '',
        gongzuodidian: '',
        xinziMin: '',
        xinziMax: '',
        jingyan: '',
        xueli: ''
      };
      this.recommendations = [];
      this.showNoResults = false;
    }
  }
};
</script>

<style scoped>
.smart-recommendation-page {
  min-height: 100vh;
  background: linear-gradient(135deg, #f8fafc 0%, #e2e8f0 100%);
}

.container {
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 20px;
}

/* 页面头部 */
.page-header {
  background: linear-gradient(135deg, #2563eb 0%, #3b82f6 100%);
  color: white;
  padding: 60px 0 40px;
  text-align: center;
}

.header-content {
  max-width: 800px;
  margin: 0 auto;
}

.page-title {
  font-size: 48px;
  font-weight: 700;
  margin-bottom: 20px;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 20px;
}

.page-title i {
  font-size: 40px;
  color: #fbbf24;
}

.page-subtitle {
  font-size: 20px;
  color: #e0e7ff;
  margin: 0;
  line-height: 1.6;
}

/* 主要内容区域 */
.main-content {
  padding: 60px 0;
}

/* 推荐表单区域 */
.recommendation-form-section {
  margin-bottom: 60px;
}

.intro-card {
  background: #f8fafc;
  border-radius: 20px;
  box-shadow: 0 10px 40px rgba(0, 0, 0, 0.05);
  padding: 30px;
  border: 1px solid #e2e8f0;
  margin-bottom: 30px;
  display: flex;
  flex-direction: column;
  gap: 20px;
}

.intro-header {
  display: flex;
  align-items: center;
  gap: 10px;
  color: #2563eb;
  font-size: 24px;
  font-weight: 600;
}

.intro-header i {
  font-size: 28px;
}

.intro-content {
  line-height: 1.7;
}

.intro-text {
  font-size: 18px;
  color: #4b5563;
  margin-bottom: 15px;
}

.intro-text strong {
  color: #2563eb;
}

.intro-features {
  display: flex;
  flex-direction: column;
  gap: 10px;
  margin-bottom: 15px;
}

.feature-item {
  display: flex;
  align-items: center;
  gap: 8px;
  font-size: 16px;
  color: #374151;
}

.feature-item i {
  color: #2563eb;
  font-size: 18px;
}

.intro-tip {
  font-size: 16px;
  color: #6b7280;
  font-style: italic;
  text-align: center;
}

.intro-tip strong {
  color: #2563eb;
}

.form-card {
  background: white;
  border-radius: 20px;
  box-shadow: 0 10px 40px rgba(0, 0, 0, 0.1);
  padding: 40px;
  border: 1px solid #e2e8f0;
}

.form-title {
  font-size: 28px;
  font-weight: 600;
  color: #1e293b;
  margin-bottom: 30px;
  text-align: center;
  padding-bottom: 20px;
  border-bottom: 3px solid #2563eb;
  display: inline-block;
  width: 100%;
}

.form-content {
  max-width: 800px;
  margin: 0 auto;
}

.form-row {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 25px;
  margin-bottom: 25px;
}

.form-group {
  display: flex;
  flex-direction: column;
}

.form-label {
  font-size: 16px;
  font-weight: 600;
  color: #374151;
  margin-bottom: 10px;
}

.form-input,
.form-select {
  padding: 14px 18px;
  border: 2px solid #e5e7eb;
  border-radius: 10px;
  font-size: 16px;
  transition: all 0.3s ease;
  background: white;
}

.form-input:focus,
.form-select:focus {
  outline: none;
  border-color: #2563eb;
  box-shadow: 0 0 0 4px rgba(37, 99, 235, 0.1);
}

.form-actions {
  text-align: center;
  margin-top: 40px;
}

.recommend-btn {
  background: linear-gradient(135deg, #2563eb 0%, #3b82f6 100%);
  color: white;
  border: none;
  padding: 18px 40px;
  border-radius: 12px;
  font-size: 18px;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s ease;
  display: inline-flex;
  align-items: center;
  gap: 12px;
  box-shadow: 0 6px 20px rgba(37, 99, 235, 0.3);
  min-width: 220px;
}

.recommend-btn:hover:not(:disabled) {
  transform: translateY(-3px);
  box-shadow: 0 8px 25px rgba(37, 99, 235, 0.4);
}

.recommend-btn:disabled {
  background: #94a3b8;
  cursor: not-allowed;
  transform: none;
  box-shadow: none;
}

/* 推荐结果区域 */
.recommendation-results-section {
  margin-bottom: 60px;
}

.results-header {
  text-align: center;
  margin-bottom: 40px;
}

.results-title {
  font-size: 32px;
  font-weight: 600;
  color: #1e293b;
  margin-bottom: 20px;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 15px;
}

.results-title i {
  color: #f59e0b;
  font-size: 28px;
}

.results-summary {
  display: flex;
  justify-content: center;
  gap: 30px;
  flex-wrap: wrap;
}

.summary-item {
  display: flex;
  align-items: center;
  gap: 8px;
  color: #64748b;
  font-size: 16px;
}

.summary-item i {
  color: #2563eb;
}

.results-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(350px, 1fr));
  gap: 25px;
}

.job-card {
  background: white;
  border: 1px solid #e2e8f0;
  border-radius: 16px;
  padding: 25px;
  cursor: pointer;
  transition: all 0.3s ease;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
  position: relative;
  overflow: hidden;
}

.job-card::before {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  height: 4px;
  background: linear-gradient(90deg, #2563eb, #3b82f6);
  transform: scaleX(0);
  transition: transform 0.3s ease;
}

.job-card:hover {
  transform: translateY(-6px);
  box-shadow: 0 12px 30px rgba(0, 0, 0, 0.15);
  border-color: #2563eb;
}

.job-card:hover::before {
  transform: scaleX(1);
}

.job-header {
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
  margin-bottom: 15px;
}

.job-title-section {
  flex: 1;
  margin-right: 15px;
}

.job-title {
  font-size: 20px;
  font-weight: 600;
  color: #1e293b;
  margin: 0 0 10px 0;
  line-height: 1.3;
}

.job-category {
  margin-bottom: 10px;
}

.job-salary {
  font-size: 24px;
  font-weight: 700;
  color: #2563eb;
  white-space: nowrap;
}

.job-company,
.job-location {
  display: flex;
  align-items: center;
  gap: 8px;
  font-size: 15px;
  color: #64748b;
  margin-bottom: 10px;
}

.job-company i,
.job-location i {
  color: #94a3b8;
  width: 16px;
}

.job-requirements {
  display: flex;
  gap: 15px;
  margin-bottom: 15px;
  flex-wrap: wrap;
}

.requirement-item {
  display: flex;
  align-items: center;
  gap: 6px;
  font-size: 14px;
  color: #64748b;
  background: #f1f5f9;
  padding: 6px 12px;
  border-radius: 20px;
}

.requirement-item i {
  color: #2563eb;
}

.job-score {
  margin-bottom: 20px;
}

.score-label {
  font-size: 14px;
  font-weight: 500;
  color: #64748b;
  margin-bottom: 8px;
}

.score-value {
  display: flex;
  align-items: center;
  gap: 10px;
}

.job-actions {
  text-align: center;
}

.view-detail-btn {
  background: #f8fafc;
  color: #2563eb;
  border: 2px solid #2563eb;
  padding: 10px 20px;
  border-radius: 8px;
  font-size: 14px;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.3s ease;
  display: inline-flex;
  align-items: center;
  gap: 8px;
}

.view-detail-btn:hover {
  background: #2563eb;
  color: white;
}

/* 无结果提示 */
.no-results {
  text-align: center;
  padding: 80px 0;
}

.no-results-content {
  max-width: 500px;
  margin: 0 auto;
}

.no-results-content i {
  font-size: 80px;
  color: #94a3b8;
  margin-bottom: 20px;
}

.no-results-content h3 {
  font-size: 24px;
  font-weight: 600;
  color: #374151;
  margin-bottom: 15px;
}

.no-results-content p {
  font-size: 16px;
  color: #6b7280;
  margin-bottom: 30px;
  line-height: 1.6;
}

.reset-btn {
  background: #2563eb;
  color: white;
  border: none;
  padding: 12px 24px;
  border-radius: 8px;
  font-size: 16px;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.3s ease;
  display: inline-flex;
  align-items: center;
  gap: 8px;
}

.reset-btn:hover {
  background: #1d4ed8;
  transform: translateY(-2px);
}

/* 响应式设计 */
@media (max-width: 768px) {
  .page-title {
    font-size: 36px;
    flex-direction: column;
    gap: 15px;
  }
  
  .page-subtitle {
    font-size: 18px;
  }
  
  .intro-card {
    padding: 20px;
  }
  
  .intro-header {
    font-size: 20px;
  }
  
  .intro-header i {
    font-size: 24px;
  }
  
  .intro-text {
    font-size: 16px;
  }
  
  .intro-features {
    font-size: 15px;
  }
  
  .intro-tip {
    font-size: 14px;
  }
  
  .form-card {
    padding: 25px;
  }
  
  .form-title {
    font-size: 24px;
  }
  
  .form-row {
    grid-template-columns: 1fr;
    gap: 20px;
  }
  
  .results-grid {
    grid-template-columns: 1fr;
  }
  
  .job-card {
    padding: 20px;
  }
  
  .job-header {
    flex-direction: column;
    gap: 15px;
  }
  
  .job-salary {
    align-self: flex-start;
  }
  
  .results-summary {
    flex-direction: column;
    gap: 15px;
  }
}
</style> 