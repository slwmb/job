<template>
  <div class="job-detail-page">
    <!-- 面包屑导航 -->
    <div class="breadcrumb-section">
      <div class="container">
        <el-breadcrumb separator-class="el-icon-arrow-right">
          <el-breadcrumb-item to="/">首页</el-breadcrumb-item>
          <el-breadcrumb-item to="/gangweixinxilisttp">岗位信息</el-breadcrumb-item>
          <el-breadcrumb-item>岗位详情</el-breadcrumb-item>
        </el-breadcrumb>
      </div>
    </div>

    <!-- 蓝色头部区域 -->
    <div class="blue-header">
      <div class="container">
        <div class="header-content">
          <!-- 左侧岗位图片 -->
          <div class="job-image">
            <img :src="`/api/`+gangweixinxidetail.tupian" :alt="gangweixinxidetail.gangweimingcheng" />
          </div>
          
          <!-- 中间岗位信息 -->
          <div class="job-info">
            <h1 class="job-title">{{gangweixinxidetail.gangweimingcheng}}</h1>
            <div class="job-location">
              <i class="el-icon-location"></i>
              <span>{{gangweixinxidetail.gongzuodidian}}</span>
            </div>
            <!-- 新增：岗位类别标签 -->
            <div class="job-category" v-if="gangweixinxidetail.gangweileibie">
              <el-tag type="primary" size="medium">{{gangweixinxidetail.gangweileibie}}</el-tag>
            </div>
          </div>
          
          <!-- 右侧薪资信息 -->
          <div class="salary-info">
            <div class="salary-amount">{{gangweixinxidetail.xinzi}}</div>
            <div class="salary-label">薪资待遇</div>
            <!-- 新增：推荐分数 -->
            <div class="recommend-score" v-if="gangweixinxidetail.recommendScore && gangweixinxidetail.recommendScore > 0">
              <el-rate v-model="gangweixinxidetail.recommendScore" disabled size="small" :max="5"></el-rate>
              <span class="score-text">推荐指数</span>
            </div>
          </div>
          
          <!-- 右上角收藏按钮 -->
          <div class="collect-button">
            <el-button type="primary" icon="el-icon-star-off" @click="addCollect" circle></el-button>
          </div>
        </div>
      </div>
    </div>

    <!-- 白色内容区域 -->
    <div class="white-content">
      <div class="container">
        <!-- 岗位基本信息 -->
        <div class="job-basic-info">
          <h2 class="section-title">基本信息</h2>
          <div class="info-grid">
            <div class="info-item">
              <span class="label">工作时间：</span>
              <span class="value">{{gangweixinxidetail.gongzuoshijian}}</span>
            </div>
            <div class="info-item">
              <span class="label">需求人数：</span>
              <span class="value">{{gangweixinxidetail.xuqiurenshu}}人</span>
            </div>
            <div class="info-item">
              <span class="label">企业号：</span>
              <span class="value">{{gangweixinxidetail.qiyehao}}</span>
            </div>
            <div class="info-item">
              <span class="label">企业名称：</span>
              <span class="value">{{gangweixinxidetail.qiyemingcheng}}</span>
            </div>
            <div class="info-item">
              <span class="label">负责人：</span>
              <span class="value">{{gangweixinxidetail.fuzeren}}</span>
            </div>
            <div class="info-item">
              <span class="label">联系电话：</span>
              <span class="value">{{gangweixinxidetail.lianxidianhua}}</span>
            </div>
          </div>
        </div>

        <!-- 新增：岗位要求信息 -->
        <div class="job-requirements-section" v-if="gangweixinxidetail.jingyan || gangweixinxidetail.xueli || gangweixinxidetail.jibie">
          <h2 class="section-title">岗位要求</h2>
          <div class="requirements-grid">
            <div class="requirement-item" v-if="gangweixinxidetail.jingyan">
              <div class="requirement-icon">
                <i class="el-icon-time"></i>
              </div>
              <div class="requirement-content">
                <div class="requirement-label">经验要求</div>
                <div class="requirement-value">{{gangweixinxidetail.jingyan}}</div>
              </div>
            </div>
            <div class="requirement-item" v-if="gangweixinxidetail.xueli">
              <div class="requirement-icon">
                <i class="el-icon-reading"></i>
              </div>
              <div class="requirement-content">
                <div class="requirement-label">学历要求</div>
                <div class="requirement-value">{{gangweixinxidetail.xueli}}</div>
              </div>
            </div>
            <div class="requirement-item" v-if="gangweixinxidetail.jibie">
              <div class="requirement-icon">
                <i class="el-icon-trophy"></i>
              </div>
              <div class="requirement-content">
                <div class="requirement-label">岗位级别</div>
                <div class="requirement-value">{{gangweixinxidetail.jibie}}</div>
              </div>
            </div>
          </div>
        </div>

        <!-- 新增：技能标签 -->
        <div class="skills-section" v-if="gangweixinxidetail.tags">
          <h2 class="section-title">技能标签</h2>
          <div class="skills-tags">
            <el-tag 
              v-for="tag in skillTags" 
              :key="tag" 
              type="success" 
              size="medium" 
              class="skill-tag">
              {{tag}}
            </el-tag>
          </div>
        </div>

        <!-- 岗位描述区域 -->
        <div class="job-description-section">
          <h2 class="section-title">岗位描述</h2>
          <div class="description-content">
            <p v-if="gangweixinxidetail.gangweimiaoshu">{{gangweixinxidetail.gangweimiaoshu}}</p>
            <p v-else class="no-description">暂无岗位描述</p>
          </div>
        </div>

        <!-- 操作按钮区域 -->
        <div class="action-section">
          <div class="action-buttons">
            <el-button type="success" icon="el-icon-chat-dot-round" @click="handleEdit" class="comment-btn">
              评论
            </el-button>
            <el-button type="warning" icon="el-icon-document" @click="wyyy" class="apply-btn">
              简历投递
            </el-button>
          </div>
        </div>

        <!-- 评论区域 -->
        <div class="comments-section">
          <h2 class="section-title">用户评论</h2>
          <div class="comments-list">
            <div v-if="pinglun.length === 0" class="no-comments">
              <i class="el-icon-chat-dot-round"></i>
              <p>暂无评论，快来发表第一条评论吧！</p>
            </div>
            <div v-else class="comment-items">
              <div v-for="comment in pinglun" :key="comment.id" class="comment-item">
                <div class="comment-header">
                  <div class="commenter-info">
                    <span class="commenter-name">{{comment.pinglunren}}</span>
                    <el-rate v-model="comment.pingfen" disabled size="small"></el-rate>
                  </div>
                  <span class="comment-time">{{comment.addtime|datePipe('yyyy-MM-dd hh:mm:ss')}}</span>
                </div>
                <div class="comment-content">
                  {{comment.pinglunneirong}}
                </div>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- 评论对话框 -->
    <el-dialog :title="title" :visible.sync="editFormVisible" width="500px" @click="closeDialog" class="comment-dialog">
      <div class="dialog-content">
        <el-form label-width="80px" :model="editForm" :rules="rules" ref="editForm">
          <el-form-item label="评分" prop="pingfen">
            <el-rate v-model="editForm.pingfen" show-text :texts="['很差', '较差', '一般', '较好', '很好']" size="large"></el-rate>
          </el-form-item>
          <el-form-item label="评论" prop="pinglunneirong">
            <el-input 
              type="textarea" 
              v-model="editForm.pinglunneirong" 
              placeholder="请输入您的评论内容..." 
              :rows="4"
              maxlength="500"
              show-word-limit>
            </el-input>
          </el-form-item>
          <el-form-item label="表" prop="biao" style="display: none">
            <el-input v-model="editForm.biao"></el-input>
          </el-form-item>
          <el-form-item label="表" prop="shujuid" style="display: none">
            <el-input v-model="editForm.shujuid"></el-input>
          </el-form-item>
          <el-form-item label="评论人" prop="pinglunren">
            <el-input v-model="editForm.pinglunren" disabled></el-input>
          </el-form-item>
        </el-form>
      </div>
      <div slot="footer" class="dialog-footer">
        <el-button @click="closeDialog">取消</el-button>
        <el-button type="primary" :loading="loading" @click="submitForm('editForm')">提交评论</el-button>
      </div>
    </el-dialog>
  </div>
</template>
<script>

  export default {
    data() {
      return {
        dis: false, // 控制"加入购物车按钮是否可用"
        gangweixinxiID:'',
        gangweixinxidetail: "", // 商品详细信息
		editFormVisible: false,
                pinglun: "",
                editForm: {
                    pingfen: 5,
                },
                total: 0, 
                currentPage:0,
                currentNum: 10,
                current: 1,
                activeName: "-1", 
                formInline: {
                    page: 1,
                    limit: 10,
                }
      };
    },
    computed: {
      // 新增：技能标签计算属性
      skillTags() {
        if (this.gangweixinxidetail.tags) {
          return this.gangweixinxidetail.tags.split(',').map(tag => tag.trim());
        }
        return [];
      }
    },
    watch: {
      '$route' (to, from) {
        // 路由发生变化页面刷新
        this.$router.go(0);
      }
    },
    created() {
      this.gangweixinxiID= this.$route.params.id;
      let id = this.$route.params.id;
      this.id = id;
      this.getDetails(id);
	  this.getpinglun();
    },
    methods: {
		handleEdit: function () {
                if (!this.$store.getters.getUser) {
                    this.$store.dispatch("setShowLogin", true);
                    return;
                }
                this.editFormVisible = true
                this.title = '添加评论'
                this.editForm.biao="gangweixinxi";
                this.editForm.shujuid=this.gangweixinxiID;
                this.userInfo = JSON.parse(localStorage.getItem("user"));
                this.editForm.pinglunren= localStorage.getItem("username");
            },
            getpinglun() {
                this.$axios
                    .post("/api/front/pinglun", {biao:"gangweixinxi",shujuid:this.gangweixinxiID})
                    .then(res => {

                        this.pinglun = res.data.data.list;
                        this.currentPage = this.formInline.current
                        this.pageSize = this.formInline.currentNum
                        this.total = res.data.data.total
                    })
                    .catch(err => {
                        return Promise.reject(err);
                    });
            },
            submitForm(editData) {
                this.$refs[editData].validate(valid => {
                    if (valid) {

                        this.$axios
                            .post("/api/front/postpinglun/",this.editForm)
                            .then(res => {
                                if (res.data.code == '0') {
                                    this.editFormVisible = false
                                    this.getpinglun();
                                    this.$message({
                                        type: 'success',
                                        message: '评论成功！'
                                    })
                                } else {
                                    this.$message({
                                        type: 'info',
                                        message: res.msg
                                    })
                                }
                            }).catch(err => {
                            if(err){
                                this.$message.error(err)
                            }else {
                                this.$message.error('操作失败，请稍后再试！')
                            }
                        })

                    } else {
                        return false
                    }
                })
            },
            closeDialog() {
                this.editFormVisible = false
            },
      download(xx){location.href = "http://localhost:9999/"+xx;},
      getDetails(val) {
        this.$axios
                .get("/api/front/getgangweixinxidetail/"+val,)
                .then(res => {
                  debugger
                  this.gangweixinxidetail = res.data.data;
                })
                .catch(err => {
                  return Promise.reject(err);
                });
      },
     
		wyyy()
        {
            if (!this.$store.getters.getUser) {
                this.$store.dispatch("setShowLogin", true);
                return;
            }
            let id = this.$route.params.id;
            this.$router.push('/jianlitoudiadd/'+id)
        },
        addCollect() {
        if (!this.$store.getters.getUser) {
          this.$store.dispatch("setShowLogin", true);
          return;
        }
        
        this.$axios
                .post("/api/front/addCollect", {
                  userId: this.$store.getters.getUser.id,
                  shangpinxinxiID: this.gangweixinxiID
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
      }
    }
  };
</script>
<style scoped>
/* 页面整体样式 */
.job-detail-page {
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

/* 蓝色头部区域 */
.blue-header {
  background: linear-gradient(135deg, #2563eb 0%, #3b82f6 100%);
  color: white;
  padding: 40px 0;
  margin-bottom: 40px;
  position: relative;
}

.blue-header::before {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  height: 3px;
  background: linear-gradient(90deg, #2563eb 0%, #3b82f6 50%, #60a5fa 100%);
}

.header-content {
  display: flex;
  align-items: center;
  gap: 30px;
  max-width: 1200px;
  margin: 0 auto;
  padding: 0 20px;
}

.job-image {
  width: 180px;
  height: 180px;
  border-radius: 12px;
  overflow: hidden;
  flex-shrink: 0;
}

.job-image img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.job-info {
  flex: 1;
}

.job-title {
  font-size: 36px;
  font-weight: 700;
  margin-bottom: 10px;
  line-height: 1.2;
}

.job-location {
  display: flex;
  align-items: center;
  gap: 8px;
  color: #e0e7ff;
  font-size: 16px;
  font-weight: 500;
}

.salary-info {
  text-align: right;
  flex-shrink: 0;
}

.salary-amount {
  font-size: 32px;
  font-weight: 700;
  color: #fff;
}

.salary-label {
  font-size: 16px;
  color: #e0e7ff;
  margin-top: 5px;
}

.recommend-score {
  display: flex;
  align-items: center;
  gap: 10px;
  margin-top: 10px;
}

.score-text {
  font-size: 14px;
  color: #e0e7ff;
}

.collect-button {
  position: absolute;
  top: 20px;
  right: 20px;
}

/* 白色内容区域 */
.white-content {
  background-color: #fff;
  border-radius: 12px;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
  border: 1px solid #e2e8f0;
  margin-bottom: 40px;
}

.job-basic-info {
  padding: 30px;
  border-bottom: 1px solid #f1f5f9;
}

.info-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
  gap: 20px;
}

.info-item {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 15px 0;
  border-bottom: 1px solid #f1f5f9;
}

.info-item:last-child {
  border-bottom: none;
}

.label {
  font-weight: 600;
  color: #475569;
  font-size: 15px;
}

.value {
  color: #1e293b;
  font-size: 15px;
  text-align: right;
  flex: 1;
  margin-left: 20px;
}

.job-requirements-section {
  padding: 30px;
  border-bottom: 1px solid #f1f5f9;
}

.requirements-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
  gap: 20px;
}

.requirement-item {
  display: flex;
  align-items: center;
  gap: 15px;
  padding: 15px 0;
  border-bottom: 1px solid #f1f5f9;
}

.requirement-item:last-child {
  border-bottom: none;
}

.requirement-icon {
  font-size: 24px;
  color: #2563eb;
}

.requirement-content {
  flex: 1;
}

.requirement-label {
  font-size: 15px;
  font-weight: 600;
  color: #475569;
  margin-bottom: 5px;
}

.requirement-value {
  font-size: 15px;
  color: #1e293b;
  font-weight: 500;
}

.skills-section {
  padding: 30px;
  border-bottom: 1px solid #f1f5f9;
}

.skills-tags {
  display: flex;
  flex-wrap: wrap;
  gap: 10px;
  margin-top: 15px;
}

.skill-tag {
  background-color: #e0f2fe;
  color: #1e40af;
  border-color: #90cdf4;
}

.job-description-section {
  padding: 30px;
}

.section-title {
  font-size: 24px;
  font-weight: 600;
  color: #1e293b;
  margin-bottom: 20px;
  padding-bottom: 10px;
  border-bottom: 2px solid #2563eb;
  display: inline-block;
}

.description-content {
  color: #475569;
  line-height: 1.8;
  font-size: 16px;
  margin: 0;
}

.no-description {
  color: #94a3b8;
  font-style: italic;
}

.action-section {
  padding: 30px;
}

.action-buttons {
  display: flex;
  gap: 15px;
  flex-wrap: wrap;
}

.comment-btn, .apply-btn {
  flex: 1;
  min-width: 120px;
  height: 48px;
  font-weight: 500;
  border-radius: 8px;
  transition: all 0.3s ease;
  font-size: 15px;
}

.comment-btn {
  background: #059669;
  border-color: #059669;
}

.comment-btn:hover {
  background: #047857;
  border-color: #047857;
  transform: translateY(-2px);
}

.apply-btn {
  background: #d97706;
  border-color: #d97706;
}

.apply-btn:hover {
  background: #b45309;
  border-color: #b45309;
  transform: translateY(-2px);
}

/* 评论区域 */
.comments-section {
  padding: 30px;
}

.comments-list {
  margin-top: 20px;
}

.comment-items {
  /* max-height: 400px; */ /* Optional: for scrolling */
  overflow-y: auto;
}

.comment-item {
  background: #f8fafc;
  border-radius: 10px;
  padding: 15px 20px;
  margin-bottom: 15px;
  border: 1px solid #e2e8f0;
}

.comment-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 10px;
  padding-bottom: 10px;
  border-bottom: 1px solid #e2e8f0;
}

.commenter-info {
  display: flex;
  align-items: center;
  gap: 10px;
}

.commenter-name {
  font-weight: 600;
  color: #1e293b;
  font-size: 15px;
}

.comment-time {
  color: #94a3b8;
  font-size: 13px;
}

.comment-content {
  color: #475569;
  font-size: 15px;
  line-height: 1.6;
  margin: 0;
}

.no-comments {
  text-align: center;
  padding: 50px 0;
  color: #94a3b8;
}

.no-comments i {
  font-size: 40px;
  margin-bottom: 15px;
}

/* 评论对话框 */
.comment-dialog .el-dialog {
  border-radius: 12px;
  overflow: hidden;
}

.comment-dialog .el-dialog__header {
  background: #f8fafc;
  padding: 20px 30px;
  border-bottom: 1px solid #e2e8f0;
}

.comment-dialog .el-dialog__title {
  font-weight: 600;
  color: #1e293b;
}

.comment-dialog .el-dialog__body {
  padding: 30px;
}

.comment-dialog .el-dialog__footer {
  padding: 20px 30px;
  border-top: 1px solid #e2e8f0;
  background: #f8fafc;
}

.dialog-content {
  padding: 0; /* Remove default padding */
}

/* 智能推荐对话框 */
.recommendation-dialog .el-dialog {
  border-radius: 12px;
  overflow: hidden;
}

.recommendation-dialog .el-dialog__header {
  background: #f8fafc;
  padding: 20px 30px;
  border-bottom: 1px solid #e2e8f0;
}

.recommendation-dialog .el-dialog__title {
  font-weight: 600;
  color: #1e293b;
}

.recommendation-dialog .el-dialog__body {
  padding: 30px;
}

.recommendation-dialog .el-dialog__footer {
  padding: 20px 30px;
  border-top: 1px solid #e2e8f0;
  background: #f8fafc;
}

.recommendation-content {
  display: flex;
  flex-direction: column;
  gap: 20px;
}

.recommendation-form {
  background-color: #f8fafc;
  padding: 20px;
  border-radius: 10px;
  border: 1px solid #e2e8f0;
}

.recommendation-form .el-form-item {
  margin-bottom: 15px;
}

.recommendation-form .el-form-item:last-child {
  margin-bottom: 0;
}

.recommendation-results {
  background-color: #f8fafc;
  padding: 20px;
  border-radius: 10px;
  border: 1px solid #e2e8f0;
}

.recommendation-results h3 {
  font-size: 20px;
  font-weight: 600;
  color: #1e293b;
  margin-bottom: 15px;
  padding-bottom: 10px;
  border-bottom: 2px solid #2563eb;
  display: inline-block;
}

.recommendation-list {
  display: flex;
  flex-direction: column;
  gap: 15px;
}

.recommendation-item {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 15px 20px;
  background: #e0f2fe;
  border-radius: 8px;
  cursor: pointer;
  transition: background-color 0.3s ease;
}

.recommendation-item:hover {
  background-color: #d0e8f4;
}

.job-basic {
  flex: 1;
}

.job-basic h4 {
  font-size: 18px;
  font-weight: 600;
  color: #1e293b;
  margin-bottom: 5px;
}

.job-basic p {
  font-size: 14px;
  color: #475569;
  margin-bottom: 5px;
}

.job-salary {
  text-align: right;
  flex-shrink: 0;
}

.salary {
  font-size: 20px;
  font-weight: 700;
  color: #2563eb;
}

.score {
  font-size: 14px;
  color: #475569;
  margin-left: 10px;
}

/* 岗位类别标签 */
.job-category {
  margin-top: 10px;
}

.job-category .el-tag {
  font-size: 14px;
  padding: 4px 12px;
  border-radius: 20px;
}

/* 推荐按钮样式 */
.recommend-btn {
  background: #2563eb;
  border-color: #2563eb;
}

.recommend-btn:hover {
  background: #1d4ed8;
  border-color: #1d4ed8;
  transform: translateY(-2px);
}

/* 岗位要求图标样式 */
.requirement-icon i {
  width: 40px;
  height: 40px;
  display: flex;
  align-items: center;
  justify-content: center;
  background: rgba(37, 99, 235, 0.1);
  border-radius: 50%;
}

/* 技能标签样式优化 */
.skill-tag {
  background-color: #e0f2fe;
  color: #1e40af;
  border-color: #90cdf4;
  transition: all 0.3s ease;
}

.skill-tag:hover {
  background-color: #bae6fd;
  transform: translateY(-1px);
  box-shadow: 0 2px 8px rgba(37, 99, 235, 0.2);
}

/* 智能推荐结果样式优化 */
.recommendation-item {
  border: 1px solid #e2e8f0;
  transition: all 0.3s ease;
}

.recommendation-item:hover {
  border-color: #2563eb;
  box-shadow: 0 4px 12px rgba(37, 99, 235, 0.15);
  transform: translateY(-2px);
}

.recommendation-item .company {
  color: #64748b;
  font-weight: 500;
}

.recommendation-item .location {
  color: #94a3b8;
  font-size: 13px;
}

/* 响应式设计 */
@media (max-width: 1024px) {
  .header-content {
    flex-direction: column;
    align-items: flex-start;
    gap: 20px;
  }

  .job-image {
    width: 150px;
    height: 150px;
  }

  .job-info {
    text-align: center;
  }

  .salary-info {
    text-align: center;
  }

  .collect-button {
    position: static;
    margin-top: 20px;
  }
}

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
  
  .blue-header {
    padding: 30px 0;
  }

  .header-content {
    flex-direction: column;
    align-items: flex-start;
    gap: 20px;
  }

  .job-image {
    width: 150px;
    height: 150px;
  }

  .job-info {
    text-align: center;
  }

  .salary-info {
    text-align: center;
  }

  .collect-button {
    position: static;
    margin-top: 20px;
  }

  .job-basic-info {
    padding: 20px;
  }

  .info-grid {
    grid-template-columns: 1fr;
    gap: 15px;
  }

  .info-item {
    flex-direction: column;
    align-items: flex-start;
    gap: 5px;
  }

  .value {
    text-align: left;
    margin-left: 0;
  }

  .job-requirements-section {
    padding: 20px;
  }

  .requirements-grid {
    grid-template-columns: 1fr;
    gap: 15px;
  }

  .requirement-item {
    flex-direction: column;
    align-items: flex-start;
    gap: 5px;
  }

  .requirement-icon {
    font-size: 20px;
  }

  .requirement-content {
    width: 100%;
  }

  .requirement-label {
    font-size: 14px;
  }

  .requirement-value {
    font-size: 14px;
  }

  .skills-section {
    padding: 20px;
  }

  .skills-tags {
    flex-direction: column;
    align-items: flex-start;
    gap: 8px;
  }

  .skill-tag {
    width: 100%;
    text-align: center;
  }

  .job-description-section {
    padding: 20px;
  }

  .section-title {
    font-size: 20px;
  }

  .description-content {
    font-size: 14px;
  }

  .action-section {
    padding: 20px;
  }

  .action-buttons {
    flex-direction: column;
  }

  .comment-btn, .apply-btn {
    width: 100%;
  }

  .comment-item {
    padding: 10px 15px;
  }

  .comment-header {
    flex-direction: column;
    align-items: flex-start;
    gap: 5px;
  }

  .commenter-info {
    width: 100%;
    justify-content: space-between;
  }

  .commenter-name {
    font-size: 14px;
  }

  .comment-time {
    font-size: 12px;
  }

  .comment-content {
    font-size: 13px;
  }

  .job-category {
    text-align: center;
    margin-top: 15px;
  }
  
  .recommend-btn {
    width: 100%;
    margin-top: 10px;
  }
  
  .recommendation-dialog .el-dialog {
    width: 95% !important;
    margin: 5vh auto;
  }
  
  .recommendation-form {
    padding: 15px;
  }
  
  .recommendation-results {
    padding: 15px;
  }
  
  .recommendation-item {
    flex-direction: column;
    align-items: flex-start;
    gap: 10px;
  }
  
  .job-salary {
    text-align: left;
    width: 100%;
  }
}

@media (max-width: 480px) {
  .job-detail-page {
    padding-top: 0; /* Remove top padding for smaller screens */
  }

  .breadcrumb-section {
    padding: 15px 0;
  }

  .breadcrumb-section .el-breadcrumb {
    font-size: 13px;
  }

  .breadcrumb-section .el-breadcrumb__inner {
    padding: 5px 8px;
  }

  .blue-header {
    padding: 20px 0;
  }

  .header-content {
    padding: 0 15px;
  }

  .job-image {
    width: 120px;
    height: 120px;
  }

  .job-info {
    text-align: center;
  }

  .salary-info {
    text-align: center;
  }

  .collect-button {
    position: static;
    margin-top: 15px;
  }

  .job-basic-info {
    padding: 15px;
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

  .value {
    text-align: left;
    margin-left: 0;
  }

  .job-requirements-section {
    padding: 15px;
  }

  .requirements-grid {
    grid-template-columns: 1fr;
    gap: 10px;
  }

  .requirement-item {
    flex-direction: column;
    align-items: flex-start;
    gap: 5px;
  }

  .requirement-icon {
    font-size: 20px;
  }

  .requirement-content {
    width: 100%;
  }

  .requirement-label {
    font-size: 14px;
  }

  .requirement-value {
    font-size: 14px;
  }

  .skills-section {
    padding: 15px;
  }

  .skills-tags {
    flex-direction: column;
    align-items: flex-start;
    gap: 8px;
  }

  .skill-tag {
    width: 100%;
    text-align: center;
  }

  .job-description-section {
    padding: 15px;
  }

  .section-title {
    font-size: 18px;
  }

  .description-content {
    font-size: 13px;
  }

  .action-section {
    padding: 15px;
  }

  .action-buttons {
    flex-direction: column;
  }

  .comment-btn, .apply-btn {
    width: 100%;
  }

  .comment-item {
    padding: 8px 12px;
  }

  .comment-header {
    flex-direction: column;
    align-items: flex-start;
    gap: 5px;
  }

  .commenter-info {
    width: 100%;
    justify-content: space-between;
  }

  .commenter-name {
    font-size: 13px;
  }

  .comment-time {
    font-size: 11px;
  }

  .comment-content {
    font-size: 12px;
  }
}
</style>

