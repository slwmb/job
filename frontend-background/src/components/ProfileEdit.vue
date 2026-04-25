<template>
  <div class="profile-edit">
    <div class="component-header">
      <i class="fa fa-user-circle"></i>
      <h3>个人信息</h3>
    </div>
    
    <div class="edit-form">
      <div class="form-row">
        <div class="form-group">
          <label class="form-label">用户名</label>
          <input 
            type="text" 
            v-model="profileForm.yonghuming" 
            class="form-input"
            disabled>
        </div>
        <div class="form-group">
          <label class="form-label">姓名</label>
          <input 
            type="text" 
            v-model="profileForm.xingming" 
            class="form-input"
            placeholder="请输入姓名">
        </div>
      </div>
      
      <div class="form-row">
        <div class="form-group">
          <label class="form-label">性别</label>
          <div class="gender-options">
            <label class="gender-option">
              <input 
                type="radio" 
                v-model="profileForm.xingbie" 
                :value="true"
                class="gender-radio">
              <span class="gender-label">男</span>
            </label>
            <label class="gender-option">
              <input 
                type="radio" 
                v-model="profileForm.xingbie" 
                :value="false"
                class="gender-radio">
              <span class="gender-label">女</span>
            </label>
          </div>
        </div>
        <div class="form-group">
          <label class="form-label">手机号码</label>
          <input 
            type="tel" 
            v-model="profileForm.shouji" 
            class="form-input"
            placeholder="请输入手机号码">
        </div>
      </div>
      
      <div class="form-row">
        <div class="form-group">
          <label class="form-label">身份证号</label>
          <input 
            type="text" 
            v-model="profileForm.shenfenzheng" 
            class="form-input"
            placeholder="请输入身份证号">
        </div>
        <div class="form-group">
          <label class="form-label">备注</label>
          <input 
            type="text" 
            v-model="profileForm.beizhu" 
            class="form-input"
            placeholder="请输入备注信息">
        </div>
      </div>
      
      <div class="form-actions">
        <button 
          @click="saveProfile" 
          class="save-btn"
          :disabled="saving">
          <i class="fa fa-save" v-if="!saving"></i>
          <i class="fa fa-spinner fa-spin" v-else></i>
          {{ saving ? '保存中...' : '保存信息' }}
        </button>
      </div>
    </div>
  </div>
</template>

<script>
export default {
  name: 'ProfileEdit',
  props: {
    userInfo: {
      type: Object,
      required: true
    }
  },
  data() {
    return {
      profileForm: {
        yonghuming: '',
        xingming: '',
        xingbie: '',
        shouji: '',
        shenfenzheng: '',
        beizhu: ''
      },
      saving: false
    };
  },
  watch: {
    userInfo: {
      handler(newVal) {
        if (newVal) {
          this.initForm();
        }
      },
      immediate: true
    }
  },
  methods: {
    initForm() {
      this.profileForm = {
        yonghuming: this.userInfo.yonghuming || '',
        xingming: this.userInfo.xingming || '',
        xingbie: this.userInfo.xingbie !== undefined ? this.userInfo.xingbie : true,
        shouji: this.userInfo.shouji || '',
        shenfenzheng: this.userInfo.shenfenzheng || '',
        beizhu: this.userInfo.beizhu || ''
      };
    },
    
    async saveProfile() {
      if (!this.profileForm.xingming) {
        this.$message.warning('请输入姓名');
        return;
      }
      
      this.saving = true;
      
      try {
        const response = await this.$axios.put('/api/yonghuxinxi', {
          id: this.userInfo.id,
          ...this.profileForm
        });
        
        if (response.data.code === '0') {
          this.$message.success('个人信息保存成功');
          this.$emit('profile-updated', this.profileForm);
        } else {
          this.$message.error(response.data.msg || '保存失败');
        }
      } catch (error) {
        console.error('保存个人信息失败:', error);
        this.$message.error('保存失败，请稍后再试');
      } finally {
        this.saving = false;
      }
    }
  }
};
</script>

<style scoped>
.profile-edit {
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

.edit-form {
  max-width: 600px;
}

.form-row {
  display: grid;
  grid-template-columns: 1fr 1fr;
  gap: 20px;
  margin-bottom: 20px;
}

.form-group {
  display: flex;
  flex-direction: column;
}

.form-label {
  font-size: 14px;
  font-weight: 500;
  color: #374151;
  margin-bottom: 8px;
}

.form-input,
.form-select {
  padding: 12px 16px;
  border: 2px solid #e5e7eb;
  border-radius: 8px;
  font-size: 14px;
  transition: all 0.2s ease;
  background: white;
}

.form-input:focus,
.form-select:focus {
  outline: none;
  border-color: #2563eb;
  box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.1);
}

.form-input:disabled {
  background: #f9fafb;
  color: #6b7280;
  cursor: not-allowed;
}

.gender-options {
  display: flex;
  gap: 20px;
}

.gender-option {
  display: flex;
  align-items: center;
  gap: 8px;
  cursor: pointer;
}

.gender-radio {
  width: 18px;
  height: 18px;
  accent-color: #2563eb;
  cursor: pointer;
}

.gender-label {
  font-size: 14px;
  color: #374151;
  cursor: pointer;
}

.form-actions {
  text-align: center;
  margin-top: 32px;
}

.save-btn {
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

.save-btn:hover:not(:disabled) {
  background: #1d4ed8;
  transform: translateY(-1px);
}

.save-btn:disabled {
  background: #94a3b8;
  cursor: not-allowed;
  transform: none;
}

@media (max-width: 768px) {
  .form-row {
    grid-template-columns: 1fr;
    gap: 16px;
  }
  
  .profile-edit {
    padding: 20px;
  }
}
</style> 