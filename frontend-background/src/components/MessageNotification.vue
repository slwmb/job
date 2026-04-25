<template>
  <div class="message-notification">
    <div class="component-header">
      <i class="fa fa-bell"></i>
      <h3>消息通知</h3>
      <div class="header-actions">
        <button 
          @click="refreshMessages" 
          class="refresh-btn"
          :disabled="loading">
          <i class="fa fa-refresh" v-if="!loading"></i>
          <i class="fa fa-spinner fa-spin" v-else></i>
        </button>
      </div>
    </div>
    
    <div class="message-content">
      <div v-if="loading" class="loading-state">
        <i class="fa fa-spinner fa-spin"></i>
        <span>加载中...</span>
      </div>
      
      <div v-else-if="messages.length === 0" class="empty-state">
        <i class="fa fa-inbox"></i>
        <span>暂无消息通知</span>
      </div>
      
      <div v-else class="message-list">
        <div 
          v-for="message in messages" 
          :key="message.id" 
          class="message-item"
          :class="{ 'unread': !message.isRead }">
          <div class="message-icon">
            <i class="fa fa-envelope" v-if="!message.isRead"></i>
            <i class="fa fa-envelope-open" v-else></i>
          </div>
          
          <div class="message-content">
            <div class="message-header">
              <h4 class="message-title">{{ message.biaoti }}</h4>
              <span class="message-time">{{ formatTime(message.addtime) }}</span>
            </div>
            
            <div class="message-body">
              <p class="message-text">{{ message.neirong }}</p>
            </div>
            
            <div class="message-meta">
              <span class="message-sender" v-if="message.fuzeren">
                <i class="fa fa-user"></i>
                {{ message.fuzeren }}
              </span>
              <span class="message-contact" v-if="message.lianxidianhua">
                <i class="fa fa-phone"></i>
                {{ message.lianxidianhua }}
              </span>
            </div>
          </div>
          
          <div class="message-actions">
            <button 
              @click="markAsRead(message.id)"
              class="action-btn read-btn"
              v-if="!message.isRead">
              <i class="fa fa-check"></i>
              标记已读
            </button>
            <button 
              @click="deleteMessage(message.id)"
              class="action-btn delete-btn">
              <i class="fa fa-trash"></i>
              删除
            </button>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>

<script>
export default {
  name: 'MessageNotification',
  props: {
    username: {
      type: String,
      required: true
    }
  },
  data() {
    return {
      messages: [],
      loading: false
    };
  },
  mounted() {
    this.loadMessages();
  },
  methods: {
    async loadMessages() {
      this.loading = true;
      
      try {
        const response = await this.$axios.get(`/api/xiaoxitongzhi/user/${this.username}`);
        
        if (response.data.code === '0') {
          this.messages = response.data.data || [];
        } else {
          this.$message.error(response.data.msg || '加载消息失败');
        }
      } catch (error) {
        console.error('加载消息失败:', error);
        this.$message.error('加载失败，请稍后再试');
      } finally {
        this.loading = false;
      }
    },
    
    async refreshMessages() {
      await this.loadMessages();
      this.$message.success('消息已刷新');
    },
    
    async markAsRead(messageId) {
      try {
        const response = await this.$axios.put(`/api/xiaoxitongzhi/${messageId}/read?yonghuming=${this.username}`);
        
        if (response.data.code === '0') {
          // 更新本地消息状态
          const message = this.messages.find(m => m.id === messageId);
          if (message) {
            message.isRead = true;
          }
          this.$message.success('已标记为已读');
        } else {
          this.$message.error(response.data.msg || '操作失败');
        }
      } catch (error) {
        console.error('标记已读失败:', error);
        this.$message.error('操作失败，请稍后再试');
      }
    },
    
    async deleteMessage(messageId) {
      try {
        const response = await this.$axios.delete(`/api/xiaoxitongzhi/${messageId}?yonghuming=${this.username}`);
        
        if (response.data.code === '0') {
          this.messages = this.messages.filter(m => m.id !== messageId);
          this.$message.success('消息已删除');
        } else {
          this.$message.error(response.data.msg || '删除失败');
        }
      } catch (error) {
        console.error('删除消息失败:', error);
        this.$message.error('删除失败，请稍后再试');
      }
    },
    
    formatTime(time) {
      if (!time) return '';
      
      const date = new Date(time);
      const now = new Date();
      const diff = now - date;
      
      if (diff < 60000) { // 1分钟内
        return '刚刚';
      } else if (diff < 3600000) { // 1小时内
        return `${Math.floor(diff / 60000)}分钟前`;
      } else if (diff < 86400000) { // 1天内
        return `${Math.floor(diff / 3600000)}小时前`;
      } else {
        return date.toLocaleDateString();
      }
    }
  }
};
</script>

<style scoped>
.message-notification {
  background: white;
  border-radius: 12px;
  padding: 24px;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
  border: 1px solid #e2e8f0;
}

.component-header {
  display: flex;
  align-items: center;
  justify-content: space-between;
  margin-bottom: 24px;
  padding-bottom: 16px;
  border-bottom: 2px solid #2563eb;
}

.component-header h3 {
  font-size: 20px;
  font-weight: 600;
  color: #1e293b;
  margin: 0;
  display: flex;
  align-items: center;
  gap: 12px;
}

.component-header i {
  font-size: 24px;
  color: #2563eb;
}

.header-actions {
  display: flex;
  gap: 12px;
}

.refresh-btn {
  background: #f8fafc;
  color: #2563eb;
  border: 2px solid #2563eb;
  padding: 8px 12px;
  border-radius: 6px;
  cursor: pointer;
  transition: all 0.2s ease;
  display: flex;
  align-items: center;
  justify-content: center;
  width: 36px;
  height: 36px;
}

.refresh-btn:hover:not(:disabled) {
  background: #2563eb;
  color: white;
}

.refresh-btn:disabled {
  opacity: 0.6;
  cursor: not-allowed;
}

.message-content {
  min-height: 200px;
}

.loading-state,
.empty-state {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  padding: 60px 20px;
  color: #64748b;
  gap: 16px;
}

.loading-state i,
.empty-state i {
  font-size: 48px;
  color: #94a3b8;
}

.loading-state span,
.empty-state span {
  font-size: 16px;
}

.message-list {
  display: flex;
  flex-direction: column;
  gap: 16px;
}

.message-item {
  display: flex;
  gap: 16px;
  padding: 20px;
  border: 1px solid #e2e8f0;
  border-radius: 8px;
  transition: all 0.2s ease;
  position: relative;
}

.message-item:hover {
  border-color: #2563eb;
  box-shadow: 0 2px 8px rgba(37, 99, 235, 0.1);
}

.message-item.unread {
  background: #f0f9ff;
  border-color: #2563eb;
}

.message-icon {
  display: flex;
  align-items: center;
  justify-content: center;
  width: 40px;
  height: 40px;
  background: #f1f5f9;
  border-radius: 50%;
  color: #2563eb;
  font-size: 18px;
  flex-shrink: 0;
}

.message-content {
  flex: 1;
  min-width: 0;
}

.message-header {
  display: flex;
  justify-content: space-between;
  align-items: flex-start;
  margin-bottom: 8px;
}

.message-title {
  font-size: 16px;
  font-weight: 600;
  color: #1e293b;
  margin: 0;
  line-height: 1.4;
}

.message-time {
  font-size: 12px;
  color: #64748b;
  white-space: nowrap;
  margin-left: 16px;
}

.message-body {
  margin-bottom: 12px;
}

.message-text {
  font-size: 14px;
  color: #475569;
  line-height: 1.5;
  margin: 0;
  display: -webkit-box;
  -webkit-line-clamp: 2;
  -webkit-box-orient: vertical;
  overflow: hidden;
}

.message-meta {
  display: flex;
  gap: 16px;
  flex-wrap: wrap;
}

.message-sender,
.message-contact {
  display: flex;
  align-items: center;
  gap: 6px;
  font-size: 12px;
  color: #64748b;
}

.message-sender i,
.message-contact i {
  color: #2563eb;
}

.message-actions {
  display: flex;
  flex-direction: column;
  gap: 8px;
  flex-shrink: 0;
}

.action-btn {
  padding: 6px 12px;
  border: none;
  border-radius: 6px;
  font-size: 12px;
  cursor: pointer;
  transition: all 0.2s ease;
  display: flex;
  align-items: center;
  gap: 4px;
  white-space: nowrap;
}

.read-btn {
  background: #10b981;
  color: white;
}

.read-btn:hover {
  background: #059669;
}

.delete-btn {
  background: #ef4444;
  color: white;
}

.delete-btn:hover {
  background: #dc2626;
}

@media (max-width: 768px) {
  .message-notification {
    padding: 20px;
  }
  
  .message-item {
    flex-direction: column;
    gap: 12px;
  }
  
  .message-actions {
    flex-direction: row;
    justify-content: flex-end;
  }
  
  .message-header {
    flex-direction: column;
    gap: 8px;
  }
  
  .message-time {
    margin-left: 0;
  }
}
</style> 