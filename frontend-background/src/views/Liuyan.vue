<template>
  <div class="message-page">
    <!-- 面包屑导航 -->
    <div class="breadcrumb-section">
      <div class="container">
        <el-breadcrumb separator-class="el-icon-arrow-right">
          <el-breadcrumb-item to="/">首页</el-breadcrumb-item>
          <el-breadcrumb-item>交流中心</el-breadcrumb-item>
        </el-breadcrumb>
      </div>
    </div>

    <!-- 主要内容区域 -->
    <div class="main-content">
      <div class="container">
        <!-- 页面标题 -->
        <div class="page-header">
          <div class="header-content">
            <i class="el-icon-chat-dot-round"></i>
            <h1>交流中心</h1>
            <p>分享您的想法和建议</p>
          </div>
        </div>

        <!-- 交流列表区域 -->
        <div class="message-list-section">
          <div class="message-card">
            <h2 class="section-title">交流列表</h2>
            
            <div class="message-items">
              <div v-if="comments.length === 0" class="empty-state">
                <i class="el-icon-chat-dot-round"></i>
                <p>暂无留言</p>
                <span>快来发表第一条留言吧！</span>
              </div>
              <div v-else class="message-item" v-for="item in comments" :key="item.id">
                <!-- 主留言 -->
                <div class="main-message">
                  <div class="message-header">
                    <div class="user-info">
                      <i class="el-icon-user"></i>
                      <span class="username">{{item.cheng}}</span>
                    </div>
                    <span class="message-time">{{item.addtime|datePipe('yyyy-MM-dd hh:mm:ss')}}</span>
                  </div>
                  <div class="message-content">
                    {{item.biaoti}}
                  </div>
                </div>

                <!-- 回复列表 -->
                <div v-if="item.children && item.children.length > 0" class="reply-list">
                  <div v-for="child in item.children" :key="child.id" class="reply-item">
                    <div class="reply-header">
                      <div class="user-info">
                        <i class="el-icon-user"></i>
                        <span class="username">{{child.cheng}}</span>
                        <span class="reply-label">回复</span>
                      </div>
                      <span class="message-time">{{child.addtime|datePipe('yyyy-MM-dd hh:mm:ss')}}</span>
                    </div>
                    <div class="reply-content">
                      {{child.biaoti}}
                    </div>
                  </div>
                </div>

                <!-- 回复输入框 -->
                <div class="reply-input-section">
                  <el-input 
                    type="textarea" 
                    v-model="item.replayText" 
                    placeholder="请输入回复内容..." 
                    :rows="2"
                    maxlength="200"
                    show-word-limit
                    class="reply-input">
                  </el-input>
                  <el-button 
                    type="primary" 
                    @click="reply(item.id, item.replayText)"
                    :disabled="!item.replayText || item.replayText.trim() === ''"
                    class="reply-btn">
                    回复
                  </el-button>
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- 发表你的看法区域 -->
        <div class="post-message-section">
          <div class="message-card">
            <h2 class="section-title">发表你的看法</h2>
            <div class="post-form">
              <el-input 
                type="textarea" 
                v-model="comment.biaoti" 
                placeholder="请输入您的留言内容..." 
                :rows="4"
                maxlength="500"
                show-word-limit
                class="message-input">
              </el-input>
              <div class="form-actions">
                <el-button 
                  type="primary" 
                  @click="add()"
                  :disabled="!comment.biaoti || comment.biaoti.trim() === ''"
                  :loading="submitting"
                  class="submit-btn">
                  发送留言
                </el-button>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>
<script>
  import { mapActions } from "vuex";
  
  export default {
    data() {
      return {
        dis: false,
        productID: "",
        comment: {},
        comments: [],
        item: {
          user: {},
          shezhang: {},
          shetuan: {}
        },
        otherTiezi: [],
        productPicture: "",
        userInfo: {},
        submitting: false, // 提交状态
        // 违禁词列表
        forbiddenWords: [
          '傻逼', '傻比', '傻B', '傻b', '傻逼', '傻比', '傻B', '傻b',
          '草泥马', '草你妈', '操你妈', '操你妈', '操你妈', '操你妈',
          '狗日的', '狗日的', '狗日的', '狗日的', '狗日的',
          '王八蛋', '王八蛋', '王八蛋', '王八蛋', '王八蛋',
          '混蛋', '混蛋', '混蛋', '混蛋', '混蛋',
          '贱人', '贱人', '贱人', '贱人', '贱人',
          '婊子', '婊子', '婊子', '婊子', '婊子',
          '死全家', '死全家', '死全家', '死全家', '死全家',
          '去死', '去死', '去死', '去死', '去死',
          '神经病', '神经病', '神经病', '神经病', '神经病',
          '变态', '变态', '变态', '变态', '变态',
          '垃圾', '垃圾', '垃圾', '垃圾', '垃圾',
          '废物', '废物', '废物', '废物', '废物',
          '白痴', '白痴', '白痴', '白痴', '白痴',
          '智障', '智障', '智障', '智障', '智障',
          '脑残', '脑残', '脑残', '脑残', '脑残',
          '弱智', '弱智', '弱智', '弱智', '弱智',
          '二逼', '二比', '二B', '二b', '二逼', '二比', '二B', '二b',
          '三逼', '三比', '三B', '三b', '三逼', '三比', '三B', '三b',
          '四逼', '四比', '四B', '四b', '四逼', '四比', '四B', '四b',
          '五逼', '五比', '五B', '五b', '五逼', '五比', '五B', '五b',
          '六逼', '六比', '六B', '六b', '六逼', '六比', '六B', '六b',
          '七逼', '七比', '七B', '七b', '七逼', '七比', '七B', '七b',
          '八逼', '八比', '八B', '八b', '八逼', '八比', '八B', '八b',
          '九逼', '九比', '九B', '九b', '九逼', '九比', '九B', '九b',
          '十逼', '十比', '十B', '十b', '十逼', '十比', '十B', '十b'
        ]
      };
    },
    watch: {
      // 移除有问题的路由监听器，避免页面刷新丢失登录状态
      // '$route'(to, from) {
      //   this.$router.go(0)
      // }
    },
    created() {
      this.checkLoginStatus();
    },
    methods: {
      ...mapActions(["unshiftShoppingCart", "addShoppingCartNum", "setShowLogin", "setUser"]),
      
      // 检查登录状态 - 修复逻辑
      checkLoginStatus() {
        // 首先检查Vuex状态
        if (this.$store.getters.getUser) {
          // Vuex中已有用户信息，直接使用
          this.userInfo = this.$store.getters.getUser;
          this.getComment();
          return;
        }
        
        // 如果Vuex中没有，再检查localStorage
        let user = localStorage.getItem("user");
        if(!user){
          // 未登录时显示登录组件
          this.setShowLogin(true);
          return;
        }
        
        try {
          this.userInfo = JSON.parse(user);
          // 验证用户信息是否完整
          if (this.userInfo && this.userInfo.zhanghao) {
            // 同步Vuex状态
            this.setUser(this.userInfo);
            // 获取留言列表
            this.getComment();
          } else {
            // 用户信息不完整，清除并显示登录组件
            localStorage.removeItem("user");
            this.setShowLogin(true);
          }
        } catch (error) {
          // JSON解析失败，清除无效数据并显示登录组件
          localStorage.removeItem("user");
          this.setShowLogin(true);
        }
      },
      
      // 显示注册组件
      showRegister() {
        // 这里可以添加显示注册组件的逻辑
        console.log('显示注册组件');
      },
      
      // 检测违禁词
      checkForbiddenWords(text) {
        if (!text) return { hasForbidden: false, words: [] };
        
        const foundWords = [];
        const lowerText = text.toLowerCase();
        
        for (const word of this.forbiddenWords) {
          if (lowerText.includes(word.toLowerCase())) {
            foundWords.push(word);
          }
        }
        
        return {
          hasForbidden: foundWords.length > 0,
          words: foundWords
        };
      },
      
      // 获取交流列表
      getComment() {
        this.$axios
          .get("/api/front/getLiuyan")
          .then(res => {
            this.comments = res.data.data;
            // 为每个留言项添加回复输入框的绑定
            this.comments.forEach(item => {
              this.$set(item, 'replayText', '');
            });
          })
          .catch(err => {
            this.$message.error('获取留言失败');
            return Promise.reject(err);
          });
      },
      
      // 发表你的看法 - 修复登录检查
      add() {
        // 直接检查Vuex状态，这是最可靠的
        if (!this.$store.getters.getUser) {
          // 如果Vuex中没有用户信息，尝试从localStorage恢复
          let user = localStorage.getItem("user");
          if (user) {
            try {
              const userData = JSON.parse(user);
              if (userData && userData.yonghuming) {
                // 同步到Vuex
                this.setUser(userData);
                // 等待Vuex状态更新后再检查
                this.$nextTick(() => {
                  if (this.$store.getters.getUser) {
                    // 状态已同步，继续执行
                    this.executeAdd();
                  } else {
                    this.$message.warning('请先登录');
                    this.setShowLogin(true);
                  }
                });
                return;
              }
            } catch (error) {
              console.error('解析localStorage失败:', error);
            }
          }
          
          // 无法恢复用户状态，显示登录组件
          this.$message.warning('请先登录');
          this.setShowLogin(true);
          return;
        }
        
        // Vuex中有用户信息，直接执行
        this.executeAdd();
      },
      
      // 执行留言添加的具体逻辑
      executeAdd() {
        if (!this.comment.biaoti || this.comment.biaoti.trim() === '') {
          this.$message.warning('请输入留言内容');
          return;
        }
        
        // 检测违禁词
        const checkResult = this.checkForbiddenWords(this.comment.biaoti);
        if (checkResult.hasForbidden) {
          this.$message.error(`留言包含违禁词：${checkResult.words.join('、')}，请文明发言`);
          return;
        }
        
        this.submitting = true;
        this.comment.parentId = 0;
        this.comment.zhanghao = this.$store.getters.getUser.yonghuming;
        this.comment.cheng = this.$store.getters.getUser.xingming || this.$store.getters.getUser.yonghuming;
        
        this.$axios.post('/api/front/addLiuyan', this.comment)
          .then(res => {
            if (res.data.code === '0') {
              this.$message.success('留言发表成功');
              this.comment.biaoti = "";
              this.getComment();
            } else {
              this.$message.error(res.data.msg || '留言发表失败');
            }
          })
          .catch(err => {
            this.$message.error('留言发表失败，请稍后重试');
          })
          .finally(() => {
            this.submitting = false;
          });
      },
      
      // 回复留言 - 修复登录检查
      reply(id, content) {
        // 直接检查Vuex状态，这是最可靠的
        if (!this.$store.getters.getUser) {
          // 如果Vuex中没有用户信息，尝试从localStorage恢复
          let user = localStorage.getItem("user");
          if (user) {
            try {
              const userData = JSON.parse(user);
              if (userData && userData.yonghuming) {
                // 同步到Vuex
                this.setUser(userData);
                // 等待Vuex状态更新后再检查
                this.$nextTick(() => {
                  if (this.$store.getters.getUser) {
                    // 状态已同步，继续执行
                    this.executeReply(id, content);
                  } else {
                    this.$message.warning('请先登录');
                    this.setShowLogin(true);
                  }
                });
                return;
              }
            } catch (error) {
              console.error('解析localStorage失败:', error);
            }
          }
          
          // 无法恢复用户状态，显示登录组件
          this.$message.warning('请先登录');
          this.setShowLogin(true);
          return;
        }
        
        // Vuex中有用户信息，直接执行
        this.executeReply(id, content);
      },
      
      // 执行回复的具体逻辑
      executeReply(id, content) {
        if (!content || content.trim() === '') {
          this.$message.warning('请输入回复内容');
          return;
        }
        
        // 检测违禁词
        const checkResult = this.checkForbiddenWords(content);
        if (checkResult.hasForbidden) {
          this.$message.error(`回复包含违禁词：${checkResult.words.join('、')}，请文明发言`);
          return;
        }
        
        let data = {
          biaoti: content,
          zhanghao: this.$store.getters.getUser.yonghuming,
          cheng: this.$store.getters.getUser.xingming || this.$store.getters.getUser.yonghuming,
          parent: id
        };
        
        this.$axios.post('/api/front/addLiuyan', data)
          .then(res => {
            if (res.data.code === '0') {
              this.$message.success('回复发表成功');
              // 清空回复输入框
              const commentItem = this.comments.find(item => item.id === id);
              if (commentItem) {
                commentItem.replayText = '';
              }
              this.getComment();
            } else {
              this.$message.error(res.data.msg || '回复发表失败');
            }
          })
          .catch(err => {
            this.$message.error('回复发表失败，请稍后重试');
          });
      }
    }
  };
</script>
<style scoped>
/* 页面整体样式 */
.message-page {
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

/* 交流列表区域 */
.message-list-section {
  margin-bottom: 40px;
}

.message-card {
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

/* 交流列表 */
.message-items {
  max-height: 600px;
  overflow-y: auto;
}

.message-item {
  padding: 25px 30px;
  border-bottom: 1px solid #f1f5f9;
  transition: all 0.3s ease;
}

.message-item:last-child {
  border-bottom: none;
}

.message-item:hover {
  background: #f8fafc;
}

/* 主留言 */
.main-message {
  margin-bottom: 20px;
}

.message-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 15px;
}

.user-info {
  display: flex;
  align-items: center;
  gap: 8px;
}

.user-info i {
  color: #2563eb;
  font-size: 16px;
}

.username {
  font-weight: 600;
  color: #1e293b;
  font-size: 15px;
}

.message-time {
  color: #94a3b8;
  font-size: 13px;
}

.message-content {
  color: #475569;
  font-size: 16px;
  line-height: 1.6;
  margin: 0;
}

/* 回复列表 */
.reply-list {
  margin: 20px 0;
  padding-left: 20px;
  border-left: 3px solid #e2e8f0;
}

.reply-item {
  background: #f8fafc;
  border-radius: 8px;
  padding: 15px 20px;
  margin-bottom: 15px;
  border: 1px solid #e2e8f0;
}

.reply-item:last-child {
  margin-bottom: 0;
}

.reply-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 10px;
}

.reply-label {
  background: #2563eb;
  color: white;
  padding: 2px 8px;
  border-radius: 12px;
  font-size: 11px;
  font-weight: 500;
  margin-left: 8px;
}

.reply-content {
  color: #475569;
  font-size: 14px;
  line-height: 1.5;
  margin: 0;
}

/* 回复输入框 */
.reply-input-section {
  display: flex;
  gap: 15px;
  align-items: flex-start;
  margin-top: 20px;
  padding-top: 20px;
  border-top: 1px solid #f1f5f9;
}

.reply-input {
  flex: 1;
}

.reply-input .el-textarea__inner {
  border-radius: 8px;
  border-color: #e2e8f0;
  transition: all 0.3s ease;
}

.reply-input .el-textarea__inner:focus {
  border-color: #2563eb;
  box-shadow: 0 0 0 2px rgba(37, 99, 235, 0.1);
}

.reply-btn {
  background: #2563eb;
  border-color: #2563eb;
  border-radius: 8px;
  padding: 10px 20px;
  font-weight: 500;
  transition: all 0.3s ease;
  white-space: nowrap;
}

.reply-btn:hover {
  background: #1d4ed8;
  border-color: #1d4ed8;
  transform: translateY(-2px);
}

.reply-btn:disabled {
  background: #94a3b8;
  border-color: #94a3b8;
  cursor: not-allowed;
  transform: none;
}

/* 发表你的看法区域 */
.post-message-section {
  margin-bottom: 40px;
}

.post-form {
  padding: 30px;
}

.message-input .el-textarea__inner {
  border-radius: 8px;
  border-color: #e2e8f0;
  transition: all 0.3s ease;
  font-size: 16px;
}

.message-input .el-textarea__inner:focus {
  border-color: #2563eb;
  box-shadow: 0 0 0 2px rgba(37, 99, 235, 0.1);
}

.form-actions {
  margin-top: 20px;
  text-align: center;
}

.submit-btn {
  background: #2563eb;
  border-color: #2563eb;
  border-radius: 8px;
  padding: 12px 30px;
  font-weight: 500;
  font-size: 16px;
  transition: all 0.3s ease;
  min-width: 140px;
}

.submit-btn:hover {
  background: #1d4ed8;
  border-color: #1d4ed8;
  transform: translateY(-2px);
}

.submit-btn:disabled {
  background: #94a3b8;
  border-color: #94a3b8;
  cursor: not-allowed;
  transform: none;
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
  
  .message-item {
    padding: 20px;
  }
  
  .reply-input-section {
    flex-direction: column;
    gap: 15px;
  }
  
  .reply-btn {
    align-self: flex-end;
  }
  
  .post-form {
    padding: 20px;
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
  
  .message-item {
    padding: 15px;
  }
  
  .message-content {
    font-size: 15px;
  }
  
  .reply-item {
    padding: 12px 15px;
  }
  
  .reply-content {
    font-size: 13px;
  }
  
  .post-form {
    padding: 15px;
  }
  
  .submit-btn {
    padding: 10px 24px;
    font-size: 15px;
    min-width: 120px;
  }
}
</style>
