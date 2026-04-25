<template>
  <div class="user-profile-page">
    <!-- 页面头部 -->
    <div class="page-header">
      <div class="container">
        <div class="header-content">
          <h1 class="page-title">
            <i class="fa fa-user-circle"></i>
            个人中心
          </h1>
          <p class="page-subtitle">管理您的个人信息、密码和消息通知</p>
        </div>
      </div>
    </div>

    <!-- 主要内容区域 -->
    <div class="main-content">
      <div class="container">
        <!-- 用户信息概览 -->
        <div class="user-overview">
          <div class="user-card">
            <div class="user-avatar">
              <i class="fa fa-user-circle"></i>
            </div>
            <div class="user-info">
              <h2 class="user-name">{{ userInfo.xingming || userInfo.yonghuming }}</h2>
              <p class="user-username">@{{ userInfo.yonghuming }}</p>
              <div class="user-stats">
                <span class="stat-item">
                  <i class="fa fa-venus-mars"></i>
                  性别：{{ formatGender(userInfo.xingbie) }}
                </span>
                <span class="stat-item">
                  <i class="fa fa-calendar"></i>
                  注册时间：{{ formatDate(userInfo.addtime) }}
                </span>
              </div>
            </div>
          </div>
        </div>

        <!-- 功能区域 -->
        <div class="profile-sections">
          <!-- 个人信息编辑 -->
          <div class="section-item">
            <ProfileEdit 
              :userInfo="userInfo"
              @profile-updated="handleProfileUpdated" />
          </div>

          <!-- 密码修改 -->
          <div class="section-item">
            <PasswordChange 
              :userId="userInfo.id"
              @password-changed="handlePasswordChanged" />
          </div>

          <!-- 消息通知 -->
          <div class="section-item">
            <MessageNotification 
              :username="userInfo.yonghuming" />
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script>
import ProfileEdit from '../components/ProfileEdit.vue';
import PasswordChange from '../components/PasswordChange.vue';
import MessageNotification from '../components/MessageNotification.vue';

export default {
  name: 'UserProfile',
  components: {
    ProfileEdit,
    PasswordChange,
    MessageNotification
  },
  data() {
    return {
      userInfo: {}
    };
  },
  created() {
    this.loadUserInfo();
  },
  methods: {
    loadUserInfo() {
      // 从localStorage获取用户信息
      const user = localStorage.getItem("user");
      if (user) {
        this.userInfo = JSON.parse(user);
      } else {
        this.$message.error('请先登录');
        this.$router.push('/');
      }
    },
    
    handleProfileUpdated(updatedProfile) {
      // 更新本地存储的用户信息
      const updatedUser = { ...this.userInfo, ...updatedProfile };
      localStorage.setItem("user", JSON.stringify(updatedUser));
      this.userInfo = updatedUser;
      
      // 更新vuex中的用户信息
      this.$store.dispatch('setUser', updatedUser);
    },
    
    handlePasswordChanged() {
      // 密码修改成功后，清除登录信息，要求重新登录
      localStorage.removeItem("user");
      this.$store.dispatch('setUser', '');
      this.$message.success('密码修改成功，请重新登录');
      this.$router.push('/');
    },
    
    formatDate(dateString) {
      if (!dateString) return '未知';
      
      const date = new Date(dateString);
      return date.toLocaleDateString('zh-CN', {
        year: 'numeric',
        month: 'long',
        day: 'numeric'
      });
    },

    formatGender(gender) {
      if (gender === true) {
        return '男';
      } else if (gender === false) {
        return '女';
      } else {
        return '未知';
      }
    }
  }
};
</script>

<style scoped>
.user-profile-page {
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

/* 用户信息概览 */
.user-overview {
  margin-bottom: 40px;
}

.user-card {
  background: white;
  border-radius: 16px;
  padding: 32px;
  box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
  border: 1px solid #e2e8f0;
  display: flex;
  align-items: center;
  gap: 24px;
}

.user-avatar {
  display: flex;
  align-items: center;
  justify-content: center;
  width: 80px;
  height: 80px;
  background: linear-gradient(135deg, #2563eb 0%, #3b82f6 100%);
  border-radius: 50%;
  color: white;
  font-size: 40px;
  flex-shrink: 0;
}

.user-info {
  flex: 1;
}

.user-name {
  font-size: 28px;
  font-weight: 700;
  color: #1e293b;
  margin: 0 0 8px 0;
}

.user-username {
  font-size: 16px;
  color: #64748b;
  margin: 0 0 16px 0;
}

.user-stats {
  display: flex;
  gap: 20px;
  flex-wrap: wrap;
}

.stat-item {
  display: flex;
  align-items: center;
  gap: 8px;
  font-size: 14px;
  color: #64748b;
  background: #f8fafc;
  padding: 8px 16px;
  border-radius: 20px;
}

.stat-item i {
  color: #2563eb;
}

/* 功能区域 */
.profile-sections {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(400px, 1fr));
  gap: 32px;
}

.section-item {
  min-height: 400px;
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
  
  .main-content {
    padding: 40px 0;
  }
  
  .user-card {
    flex-direction: column;
    text-align: center;
    padding: 24px;
  }
  
  .user-avatar {
    width: 60px;
    height: 60px;
    font-size: 30px;
  }
  
  .user-name {
    font-size: 24px;
  }
  
  .profile-sections {
    grid-template-columns: 1fr;
    gap: 24px;
  }
  
  .section-item {
    min-height: auto;
  }
}

@media (max-width: 480px) {
  .container {
    padding: 0 15px;
  }
  
  .page-header {
    padding: 40px 0 30px;
  }
  
  .page-title {
    font-size: 28px;
  }
  
  .page-subtitle {
    font-size: 16px;
  }
  
  .user-card {
    padding: 20px;
  }
  
  .user-stats {
    justify-content: center;
  }
}
</style> 