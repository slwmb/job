<template>
  <div class="password-change">
    <div class="component-header">
      <i class="fa fa-lock"></i>
      <h3>修改密码</h3>
    </div>
    
    <div class="change-form">
      <div class="form-group">
        <label class="form-label">当前密码</label>
        <input 
          type="password" 
          v-model="passwordForm.oldPassword" 
          class="form-input"
          placeholder="请输入当前密码">
      </div>
      
      <div class="form-group">
        <label class="form-label">新密码</label>
        <input 
          type="password" 
          v-model="passwordForm.newPassword" 
          class="form-input"
          placeholder="请输入新密码">
      </div>
      
      <div class="form-group">
        <label class="form-label">确认新密码</label>
        <input 
          type="password" 
          v-model="passwordForm.confirmPassword" 
          class="form-input"
          placeholder="请再次输入新密码">
      </div>
      
      <div class="password-tips">
        <div class="tip-item">
          <i class="fa fa-info-circle"></i>
          <span>密码长度至少6位，建议包含字母和数字</span>
        </div>
      </div>
      
      <div class="form-actions">
        <button 
          @click="changePassword" 
          class="change-btn"
          :disabled="changing || !isFormValid">
          <i class="fa fa-key" v-if="!changing"></i>
          <i class="fa fa-spinner fa-spin" v-else></i>
          {{ changing ? '修改中...' : '修改密码' }}
        </button>
      </div>
    </div>
  </div>
</template>

<script>
export default {
  name: 'PasswordChange',
  props: {
    userId: {
      type: [String, Number],
      required: true
    }
  },
  data() {
    return {
      passwordForm: {
        oldPassword: '',
        newPassword: '',
        confirmPassword: ''
      },
      changing: false
    };
  },
  computed: {
    isFormValid() {
      return this.passwordForm.oldPassword && 
             this.passwordForm.newPassword && 
             this.passwordForm.confirmPassword &&
             this.passwordForm.newPassword === this.passwordForm.confirmPassword &&
             this.passwordForm.newPassword.length >= 6;
    }
  },
  methods: {
    async changePassword() {
      if (!this.isFormValid) {
        if (!this.passwordForm.oldPassword) {
          this.$message.warning('请输入当前密码');
          return;
        }
        if (!this.passwordForm.newPassword) {
          this.$message.warning('请输入新密码');
          return;
        }
        if (this.passwordForm.newPassword.length < 6) {
          this.$message.warning('新密码长度至少6位');
          return;
        }
        if (this.passwordForm.newPassword !== this.passwordForm.confirmPassword) {
          this.$message.warning('两次输入的新密码不一致');
          return;
        }
        return;
      }
      
      this.changing = true;
      
      try {
        const response = await this.$axios.put('/api/yonghuxinxi/updatePassword', {
          id: this.userId,
          mima: this.passwordForm.oldPassword,
          newPassword: this.passwordForm.newPassword
        });
        
        if (response.data.code === '0') {
          this.$message.success('密码修改成功，请重新登录');
          this.resetForm();
          this.$emit('password-changed');
        } else {
          this.$message.error(response.data.msg || '密码修改失败');
        }
      } catch (error) {
        console.error('修改密码失败:', error);
        this.$message.error('修改失败，请稍后再试');
      } finally {
        this.changing = false;
      }
    },
    
    resetForm() {
      this.passwordForm = {
        oldPassword: '',
        newPassword: '',
        confirmPassword: ''
      };
    }
  }
};
</script>

<style scoped>
.password-change {
  background: white;
  border-radius: 12px;
  padding: 24px;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.1);
  border: 1px solid #e2e8f0;
}

.component-header {
  display: flex;
  align-items: center;
  gap: 12px;
  margin-bottom: 24px;
  padding-bottom: 16px;
  border-bottom: 2px solid #2563eb;
}

.component-header i {
  font-size: 24px;
  color: #2563eb;
}

.component-header h3 {
  font-size: 20px;
  font-weight: 600;
  color: #1e293b;
  margin: 0;
}

.change-form {
  max-width: 500px;
}

.form-group {
  display: flex;
  flex-direction: column;
  margin-bottom: 20px;
}

.form-label {
  font-size: 14px;
  font-weight: 500;
  color: #374151;
  margin-bottom: 8px;
}

.form-input {
  padding: 12px 16px;
  border: 2px solid #e5e7eb;
  border-radius: 8px;
  font-size: 14px;
  transition: all 0.2s ease;
  background: white;
}

.form-input:focus {
  outline: none;
  border-color: #2563eb;
  box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.1);
}

.password-tips {
  margin: 20px 0;
  padding: 16px;
  background: #f8fafc;
  border-radius: 8px;
  border-left: 4px solid #2563eb;
}

.tip-item {
  display: flex;
  align-items: center;
  gap: 8px;
  color: #64748b;
  font-size: 14px;
}

.tip-item i {
  color: #2563eb;
  font-size: 16px;
}

.form-actions {
  text-align: center;
  margin-top: 32px;
}

.change-btn {
  background: #2563eb;
  color: white;
  border: none;
  padding: 12px 32px;
  border-radius: 8px;
  font-size: 16px;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.2s ease;
  display: inline-flex;
  align-items: center;
  gap: 8px;
  min-width: 140px;
}

.change-btn:hover:not(:disabled) {
  background: #1d4ed8;
  transform: translateY(-1px);
}

.change-btn:disabled {
  background: #94a3b8;
  cursor: not-allowed;
  transform: none;
}

@media (max-width: 768px) {
  .password-change {
    padding: 20px;
  }
}
</style> 