<template>
  <div class="company-detail-page">
    <!-- 面包屑导航 -->
    <div class="breadcrumb-section">
      <div class="container">
        <el-breadcrumb separator-class="el-icon-arrow-right">
          <el-breadcrumb-item to="/">首页</el-breadcrumb-item>
          <el-breadcrumb-item to="/qiyexinxilisttp">企业信息</el-breadcrumb-item>
          <el-breadcrumb-item>企业详情</el-breadcrumb-item>
        </el-breadcrumb>
      </div>
    </div>

    <!-- 蓝色头部区域 -->
    <div class="blue-header">
      <div class="container">
        <div class="header-content">
          <!-- 左侧企业图片 -->
          <div class="company-image">
            <img :src="`/api/`+qiyexinxidetail.qiyezhaopian" :alt="qiyexinxidetail.qiyemingcheng" />
          </div>
          
          <!-- 中间企业信息 -->
          <div class="company-info">
            <h1 class="company-title">{{qiyexinxidetail.qiyemingcheng}}</h1>
            <div class="company-location">
              <i class="el-icon-location"></i>
              <span>{{qiyexinxidetail.qiyedizhi || '暂无地址信息'}}</span>
            </div>
          </div>
          
          <!-- 右侧企业号信息 -->
          <div class="company-id-info">
            <div class="company-id-number">{{qiyexinxidetail.qiyehao}}</div>
            <div class="company-id-label">企业编号</div>
          </div>
          
          <!-- 右上角评论按钮 -->
          <div class="comment-button">
            <el-button type="primary" icon="el-icon-chat-dot-round" @click="handleEdit" circle></el-button>
          </div>
        </div>
      </div>
    </div>

    <!-- 白色内容区域 -->
    <div class="white-content">
      <div class="container">
        <!-- 企业基本信息 -->
        <div class="company-basic-info">
          <div class="info-grid">
            <div class="info-item">
              <span class="label">企业号：</span>
              <span class="value">{{qiyexinxidetail.qiyehao}}</span>
            </div>
            <div class="info-item">
              <span class="label">企业名称：</span>
              <span class="value">{{qiyexinxidetail.qiyemingcheng}}</span>
            </div>
            <div class="info-item">
              <span class="label">企业地址：</span>
              <span class="value">{{qiyexinxidetail.qiyedizhi || '暂无地址信息'}}</span>
            </div>
            <div class="info-item">
              <span class="label">负责人：</span>
              <span class="value">{{qiyexinxidetail.fuzeren}}</span>
            </div>
            <div class="info-item">
              <span class="label">联系电话：</span>
              <span class="value">{{qiyexinxidetail.lianxidianhua}}</span>
            </div>
          </div>
        </div>

        <!-- 企业简介区域 -->
        <div class="company-description-section">
          <h2 class="section-title">企业简介</h2>
          <div class="description-content">
            <div v-html="qiyexinxidetail.qiyejianjie || '暂无企业简介'"></div>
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
        qiyexinxiID:'',
        qiyexinxidetail: "", // 企业详细信息
		editFormVisible: false,
        pinglun: "",
        editForm: {
            pingfen: 5,
            pinglunneirong: "",
            biao: "",
            shujuid: "",
            pinglunren: ""
        },
        rules: {
          pinglunneirong: [
            { required: true, message: '请输入评论内容', trigger: 'blur' }
          ],
          pingfen: [
            { required: true, message: '请选择评分', trigger: 'change' }
          ]
        },
        title: '添加评论',
        loading: false,
        total: 0, 
        currentPage:0,
        currentNum: 10,
        current: 1,
        activeName: "-1", 
        formInline: {
            page: 1,
            limit: 10,
        },
      };
    },
    watch: {
      '$route' (to, from) {
        // 路由发生变化页面刷新
        this.$router.go(0);
      }
    },
    created() {
      this.qiyexinxiID= this.$route.params.id;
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
                this.editForm.biao="qiyexinxi";
                this.editForm.shujuid=this.qiyexinxiID;
                this.userInfo = JSON.parse(localStorage.getItem("user"));
                this.editForm.pinglunren= localStorage.getItem("username");
            },
            getpinglun() {
                this.$axios
                    .post("/api/front/pinglun", {biao:"qiyexinxi",shujuid:this.qiyexinxiID})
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
                        this.loading = true;
                        this.$axios
                            .post("/api/front/postpinglun/",this.editForm)
                            .then(res => {
                                this.loading = false;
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
                                        message: res.data.msg || '评论失败'
                                    })
                                }
                            }).catch(err => {
                                this.loading = false;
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
                .get("/api/front/getqiyexinxidetail/"+val,)
                .then(res => {
                  this.qiyexinxidetail = res.data.data;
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
                  shangpinxinxiID: this.qiyexinxiID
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
.company-detail-page {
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

.company-image {
  width: 180px;
  height: 180px;
  border-radius: 12px;
  overflow: hidden;
  flex-shrink: 0;
}

.company-image img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.company-info {
  flex: 1;
}

.company-title {
  font-size: 36px;
  font-weight: 700;
  margin-bottom: 10px;
  line-height: 1.2;
}

.company-location {
  display: flex;
  align-items: center;
  gap: 8px;
  color: #e0e7ff;
  font-size: 16px;
  font-weight: 500;
}

.company-id-info {
  text-align: right;
  flex-shrink: 0;
}

.company-id-number {
  font-size: 32px;
  font-weight: 700;
  color: #fff;
}

.company-id-label {
  font-size: 16px;
  color: #e0e7ff;
  margin-top: 5px;
}

.comment-button {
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

.company-basic-info {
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

.company-description-section {
  padding: 30px;
  border-bottom: 1px solid #f1f5f9;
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

/* 评论区域 */
.comments-section {
  padding: 30px;
}

.comments-list {
  margin-top: 20px;
}

.comment-items {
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
  padding: 0;
}

/* 响应式设计 */
@media (max-width: 1024px) {
  .header-content {
    flex-direction: column;
    align-items: flex-start;
    gap: 20px;
  }

  .company-image {
    width: 150px;
    height: 150px;
  }

  .company-info {
    text-align: center;
  }

  .company-id-info {
    text-align: center;
  }

  .comment-button {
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

  .company-image {
    width: 150px;
    height: 150px;
  }

  .company-info {
    text-align: center;
  }

  .company-id-info {
    text-align: center;
  }

  .comment-button {
    position: static;
    margin-top: 20px;
  }

  .company-basic-info {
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

  .company-description-section {
    padding: 20px;
  }

  .section-title {
    font-size: 20px;
  }

  .description-content {
    font-size: 14px;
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
}

@media (max-width: 480px) {
  .company-detail-page {
    padding-top: 0;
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

  .company-image {
    width: 120px;
    height: 120px;
  }

  .company-info {
    text-align: center;
  }

  .company-id-info {
    text-align: center;
  }

  .comment-button {
    position: static;
    margin-top: 15px;
  }

  .company-basic-info {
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

  .company-description-section {
    padding: 15px;
  }

  .section-title {
    font-size: 18px;
  }

  .description-content {
    font-size: 13px;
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
