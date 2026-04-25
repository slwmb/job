<template>
  <div class="user-detail-page">
    <!-- 页面头部 -->
    <div class="page-header">
      <div class="container">
        <div class="header-content">
          <div class="breadcrumb">
            <el-breadcrumb separator-class="el-icon-arrow-right">
              <el-breadcrumb-item to="/">首页</el-breadcrumb-item>
              <el-breadcrumb-item to="/yonghuxinxilisttp">用户信息列表</el-breadcrumb-item>
              <el-breadcrumb-item>用户信息详细</el-breadcrumb-item>
            </el-breadcrumb>
          </div>
          <h1 class="page-title">
            <i class="fa fa-user-circle"></i>
            用户信息详情
          </h1>
        </div>
      </div>
    </div>

    <!-- 主要内容区域 -->
    <div class="main-content">
      <div class="container">
        <div class="user-detail-grid">
          <!-- 用户头像区域 -->
          <div class="avatar-section">
            <div class="avatar-card">
              <div class="avatar-wrapper">
                <img 
                  :src="`/api/${yonghuxinxidetail.touxiang}`" 
                  :alt="yonghuxinxidetail.xingming || '用户头像'"
                  class="user-avatar"
                  @error="handleImageError">
                <div class="avatar-overlay">
                  <i class="fa fa-camera"></i>
                </div>
              </div>
              <div class="user-basic-info">
                <h2 class="user-name">{{ yonghuxinxidetail.xingming || '未知用户' }}</h2>
                <p class="user-username">@{{ yonghuxinxidetail.yonghuming }}</p>
              </div>
            </div>
          </div>

          <!-- 用户详细信息 -->
          <div class="info-section">
            <div class="info-card">
              <div class="card-header">
                <h3 class="card-title">
                  <i class="fa fa-info-circle"></i>
                  基本信息
                </h3>
              </div>
              <div class="info-content">
                <div class="info-row">
                  <div class="info-label">用户名</div>
                  <div class="info-value">{{ yonghuxinxidetail.yonghuming }}</div>
                </div>
                <div class="info-row">
                  <div class="info-label">姓名</div>
                  <div class="info-value">{{ yonghuxinxidetail.xingming }}</div>
                </div>
                <div class="info-row">
                  <div class="info-label">性别</div>
                  <div class="info-value">
                    <el-tag :type="yonghuxinxidetail.xingbie == 1 ? 'primary' : 'success'" size="small">
                      {{ yonghuxinxidetail.xingbie == 1 ? '男' : '女' }}
                    </el-tag>
                  </div>
                </div>
                <div class="info-row">
                  <div class="info-label">手机号码</div>
                  <div class="info-value">{{ yonghuxinxidetail.shouji || '未填写' }}</div>
                </div>
                <div class="info-row">
                  <div class="info-label">身份证号</div>
                  <div class="info-value">******</div>
                </div>
                <div class="info-row">
                  <div class="info-label">备注</div>
                  <div class="info-value">{{ yonghuxinxidetail.beizhu || '无' }}</div>
                </div>
              </div>
            </div>

            <!-- 操作按钮 -->
            <div class="action-section">
              <el-button 
                type="primary" 
                @click="handleEdit" 
                class="action-btn"
                icon="fa fa-comment">
                我有话说
              </el-button>
            </div>
          </div>
        </div>

        <!-- 评论区域 -->
        <div class="comments-section">
          <div class="comments-card">
            <div class="card-header">
              <h3 class="card-title">
                <i class="fa fa-comments"></i>
                用户评论
              </h3>
              <span class="comment-count">共 {{ total || 0 }} 条评论</span>
            </div>
            
            <div class="comments-content">
              <div v-if="pinglun && pinglun.length > 0" class="comments-list">
                <div 
                  v-for="comment in pinglun" 
                  :key="comment.id" 
                  class="comment-item">
                  <div class="comment-header">
                    <div class="commenter-info">
                      <i class="fa fa-user-circle"></i>
                      <span class="commenter-name">{{ comment.pinglunren }}</span>
                    </div>
                    <div class="comment-rating">
                      <el-rate 
                        :value="parseInt(comment.pingfen)" 
                        disabled 
                        size="small"
                        :max="5">
                      </el-rate>
                    </div>
                    <div class="comment-time">{{ comment.addtime | datePipe('yyyy-MM-dd hh:mm:ss') }}</div>
                  </div>
                  <div class="comment-content">
                    {{ comment.pinglunneirong }}
                  </div>
                </div>
              </div>
              
              <div v-else class="no-comments">
                <i class="fa fa-comment-slash"></i>
                <p>暂无评论，快来发表第一条评论吧！</p>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>

    <!-- 评论对话框 -->
    <el-dialog 
      :title="title" 
      :visible.sync="editFormVisible" 
      width="500px" 
      @close="closeDialog"
      class="comment-dialog">
      <el-form 
        label-width="100px" 
        :model="editForm" 
        :rules="rules" 
        ref="editForm">
        <el-form-item label="评分" prop="pingfen">
          <el-rate 
            v-model="editForm.pingfen" 
            :max="5" 
            size="large"
            show-score>
          </el-rate>
        </el-form-item>
        <el-form-item label="评论内容" prop="pinglunneirong">
          <el-input 
            type="textarea" 
            v-model="editForm.pinglunneirong" 
            :rows="4"
            placeholder="请输入您的评论内容..."
            maxlength="500"
            show-word-limit>
          </el-input>
        </el-form-item>
        <el-form-item label="评论人" prop="pinglunren">
          <el-input 
            v-model="editForm.pinglunren" 
            disabled>
          </el-input>
        </el-form-item>
      </el-form>
      <div slot="footer" class="dialog-footer">
        <el-button @click="closeDialog">取消</el-button>
        <el-button 
          type="primary" 
          @click="submitForm('editForm')" 
          :loading="loading">
          发表评论
        </el-button>
      </div>
    </el-dialog>
  </div>
</template>
<script>

  export default {
    data() {
      return {
        dis: false, // 控制“加入购物车按钮是否可用”
        yonghuxinxiID:'',
        yonghuxinxidetail: {}, // 用户详细信息
		editFormVisible: false,
                pinglun: [],
                editForm: {
                    pingfen:"5",
                    pinglunneirong: '',
                    pinglunren: '',
                    biao: 'yonghuxinxi',
                    shujuid: ''
                },
                total: 0,
                currentPage:0,
                currentNum: 10,
                current: 1,
                loading: false,
                title: '添加评论',
                rules: {
                    pinglunneirong: [
                      { required: true, message: '请输入评论内容', trigger: 'blur' }
                    ]
                }
      };
    },
    watch: {
      '$route' (to, from) {
        // 路由发生变化页面刷新
        this.$router.go(0);
      }
    },
    created() {
      this.yonghuxinxiID= this.$route.params.id;
      this.getDetails(this.yonghuxinxiID);
	  this.getpinglun();
    },
    methods: {
		// 处理图片加载错误
		handleImageError(e) {
			e.target.src = '/api/default-avatar.png'; // 设置默认头像
		},
		
		// 打开评论对话框
		handleEdit() {
			if (!this.$store.getters.getUser) {
				this.$store.dispatch("setShowLogin", true);
				return;
			}
			this.editFormVisible = true;
			this.title = '添加评论';
			this.editForm.biao = "yonghuxinxi";
			this.editForm.shujuid = this.yonghuxinxiID;
			this.editForm.pinglunren = localStorage.getItem("username");
			this.editForm.pinglunneirong = '';
		},
		
		// 获取评论列表
		getpinglun() {
			this.loading = true;
			this.$axios
				.post("/api/front/pinglun", {
					biao: "yonghuxinxi", 
					shujuid: this.yonghuxinxiID
				})
				.then(res => {
					if (res.data.code === '0') {
						this.pinglun = res.data.data.list || [];
						this.total = res.data.data.total || 0;
					}
				})
				.catch(err => {
					console.error('获取评论失败:', err);
					this.$message.error('获取评论失败');
				})
				.finally(() => {
					this.loading = false;
				});
		},
		
		// 提交评论表单
		submitForm(formName) {
			this.$refs[formName].validate(valid => {
				if (valid) {
					this.loading = true;
					this.$axios
						.post("/api/front/postpinglun/", this.editForm)
						.then(res => {
							if (res.data.code === '0') {
								this.editFormVisible = false;
								this.getpinglun();
								this.$message.success('评论发表成功！');
							} else {
								this.$message.error(res.data.msg || '评论发表失败');
							}
						})
						.catch(err => {
							console.error('发表评论失败:', err);
							this.$message.error('操作失败，请稍后再试！');
						})
						.finally(() => {
							this.loading = false;
						});
				}
			});
		},
		
		// 关闭对话框
		closeDialog() {
			this.editFormVisible = false;
		},
		
		// 获取用户详细信息
		getDetails(id) {
			this.$axios
				.get("/api/front/getyonghuxinxidetail/" + id)
				.then(res => {
					if (res.data.code === '0') {
						this.yonghuxinxidetail = res.data.data;
					}
				})
				.catch(err => {
					console.error('获取用户信息失败:', err);
					this.$message.error('获取用户信息失败');
				});
		}
    }
  };
</script>
<style scoped>
.user-detail-page {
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
  padding: 40px 0;
}

.header-content {
  text-align: center;
}

.breadcrumb {
  margin-bottom: 20px;
}

.breadcrumb .el-breadcrumb {
  color: #e0e7ff;
}

.breadcrumb .el-breadcrumb__item:last-child .el-breadcrumb__inner {
  color: white;
}

.page-title {
  font-size: 36px;
  font-weight: 700;
  margin: 0;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 16px;
}

.page-title i {
  font-size: 32px;
  color: #fbbf24;
}

/* 主要内容区域 */
.main-content {
  padding: 40px 0;
}

/* 用户详情网格布局 */
.user-detail-grid {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 40px;
  margin-bottom: 40px;
}

/* 头像区域 */
.avatar-section {
  display: flex;
  justify-content: center;
}

.avatar-card {
  background: white;
  border-radius: 16px;
  padding: 32px;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
  border: 1px solid #e2e8f0;
  text-align: center;
  max-width: 400px;
  width: 100%;
}

.avatar-wrapper {
  position: relative;
  margin-bottom: 24px;
}

.user-avatar {
  width: 200px;
  height: 200px;
  border-radius: 50%;
  object-fit: cover;
  border: 4px solid #e2e8f0;
  transition: all 0.3s ease;
}

.user-avatar:hover {
  border-color: #2563eb;
  transform: scale(1.05);
}

.avatar-overlay {
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background: rgba(37, 99, 235, 0.1);
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  opacity: 0;
  transition: opacity 0.3s ease;
}

.avatar-wrapper:hover .avatar-overlay {
  opacity: 1;
}

.avatar-overlay i {
  font-size: 48px;
  color: #2563eb;
}

.user-basic-info h2 {
  font-size: 24px;
  font-weight: 700;
  color: #1e293b;
  margin: 0 0 8px 0;
}

.user-username {
  font-size: 16px;
  color: #64748b;
  margin: 0;
}

/* 信息区域 */
.info-section {
  display: flex;
  flex-direction: column;
  gap: 24px;
}

.info-card {
  background: white;
  border-radius: 16px;
  padding: 32px;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
  border: 1px solid #e2e8f0;
}

.card-header {
  margin-bottom: 24px;
  padding-bottom: 16px;
  border-bottom: 2px solid #2563eb;
}

.card-title {
  font-size: 20px;
  font-weight: 600;
  color: #1e293b;
  margin: 0;
  display: flex;
  align-items: center;
  gap: 12px;
}

.card-title i {
  color: #2563eb;
  font-size: 20px;
}

.info-content {
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.info-row {
  display: flex;
  align-items: center;
  padding: 12px 0;
  border-bottom: 1px solid #f1f5f9;
}

.info-row:last-child {
  border-bottom: none;
}

.info-label {
  width: 120px;
  font-size: 14px;
  font-weight: 500;
  color: #64748b;
  flex-shrink: 0;
}

.info-value {
  flex: 1;
  font-size: 14px;
  color: #1e293b;
}

/* 操作按钮 */
.action-section {
  text-align: center;
}

.action-btn {
  background: #2563eb;
  border-color: #2563eb;
  padding: 12px 32px;
  font-size: 16px;
  border-radius: 8px;
  transition: all 0.3s ease;
}

.action-btn:hover {
  background: #1d4ed8;
  border-color: #1d4ed8;
  transform: translateY(-2px);
}

/* 评论区域 */
.comments-section {
  margin-top: 40px;
}

.comments-card {
  background: white;
  border-radius: 16px;
  padding: 32px;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
  border: 1px solid #e2e8f0;
}

.comments-card .card-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 24px;
}

.comment-count {
  font-size: 14px;
  color: #64748b;
  background: #f8fafc;
  padding: 6px 12px;
  border-radius: 20px;
}

.comments-content {
  min-height: 200px;
}

.comments-list {
  display: flex;
  flex-direction: column;
  gap: 20px;
}

.comment-item {
  padding: 20px;
  border: 1px solid #e2e8f0;
  border-radius: 12px;
  background: #f8fafc;
  transition: all 0.3s ease;
}

.comment-item:hover {
  border-color: #2563eb;
  box-shadow: 0 2px 8px rgba(37, 99, 235, 0.1);
}

.comment-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 12px;
  flex-wrap: wrap;
  gap: 12px;
}

.commenter-info {
  display: flex;
  align-items: center;
  gap: 8px;
  color: #64748b;
  font-size: 14px;
}

.commenter-info i {
  color: #2563eb;
}

.comment-rating {
  display: flex;
  align-items: center;
}

.comment-time {
  font-size: 12px;
  color: #94a3b8;
}

.comment-content {
  font-size: 14px;
  color: #475569;
  line-height: 1.6;
}

.no-comments {
  text-align: center;
  padding: 60px 20px;
  color: #64748b;
}

.no-comments i {
  font-size: 48px;
  color: #94a3b8;
  margin-bottom: 16px;
}

.no-comments p {
  font-size: 16px;
  margin: 0;
}

/* 评论对话框 */
.comment-dialog .el-dialog__body {
  padding: 20px 30px;
}

.comment-dialog .el-form-item {
  margin-bottom: 24px;
}

.comment-dialog .el-rate {
  margin-top: 8px;
}

.comment-dialog .el-textarea__inner {
  border-radius: 8px;
  border: 2px solid #e5e7eb;
  transition: all 0.3s ease;
}

.comment-dialog .el-textarea__inner:focus {
  border-color: #2563eb;
  box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.1);
}

/* 响应式设计 */
@media (max-width: 768px) {
  .user-detail-grid {
    grid-template-columns: 1fr;
    gap: 24px;
  }
  
  .avatar-card {
    padding: 24px;
  }
  
  .user-avatar {
    width: 150px;
    height: 150px;
  }
  
  .info-card,
  .comments-card {
    padding: 24px;
  }
  
  .comment-header {
    flex-direction: column;
    align-items: flex-start;
  }
  
  .page-title {
    font-size: 28px;
    flex-direction: column;
    gap: 12px;
  }
}

@media (max-width: 480px) {
  .container {
    padding: 0 15px;
  }
  
  .page-header {
    padding: 30px 0;
  }
  
  .page-title {
    font-size: 24px;
  }
  
  .avatar-card,
  .info-card,
  .comments-card {
    padding: 20px;
  }
  
  .user-avatar {
    width: 120px;
    height: 120px;
  }
  
  .info-label {
    width: 100px;
  }
}
</style>
