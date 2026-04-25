<template>
  <div id="myLogin">
    <el-dialog 
      title="用户登录" 
      width="400px" 
      center 
      :visible.sync="isLogin"
      :close-on-click-modal="false"
      :close-on-press-escape="false"
      class="login-dialog">
      
      <div class="login-header">
        <div class="header-icon">
          <i class="el-icon-user-solid"></i>
        </div>
        <h2>欢迎回来</h2>
        <p>请登录您的账户</p>
      </div>

      <el-form :model="LoginUser" :rules="rules" status-icon ref="ruleForm" class="login-form">
        <el-form-item prop="name">
          <el-input 
            prefix-icon="el-icon-user-solid" 
            placeholder="请输入账号" 
            v-model="LoginUser.name"
            size="large"
            class="custom-input">
          </el-input>
        </el-form-item>
        
        <el-form-item prop="pass">
          <el-input
            prefix-icon="el-icon-lock"
            type="password"
            placeholder="请输入密码"
            v-model="LoginUser.pass"
            size="large"
            class="custom-input"
            show-password>
          </el-input>
        </el-form-item>
        
        <el-form-item prop="role" class="role-selection">
          <el-radio-group v-model="LoginUser.role" class="role-group">
            <el-radio label="用户" class="role-radio">
              <i class="el-icon-user"></i>
              用户
            </el-radio>
            <el-radio label="企业" class="role-radio">
              <i class="el-icon-office-building"></i>
              企业
            </el-radio>
          </el-radio-group>
        </el-form-item>
        
        <el-form-item>
          <el-button 
            size="large" 
            type="primary" 
            @click="Login" 
            :loading="loading"
            class="login-btn">
            {{ loading ? '登录中...' : '立即登录' }}
          </el-button>
        </el-form-item>
      </el-form>

      <div class="login-footer">
        <p>还没有账户？</p>
        <el-button type="text" @click="showRegister" class="register-link">
          立即注册
        </el-button>
      </div>
    </el-dialog>
  </div>
</template>
<script>
  import { mapActions } from "vuex";

  export default {
    name: "MyLogin",
    data() {
      return {
        loading: false, // 登录加载状态
        rules: {
          name: [
            {required: true, message: '请输入用户名', trigger: 'blur'}
          ],
          pass: [
            {required: true, message: '请输入密码', trigger: 'blur'}
          ],
        },
        LoginUser: {
          name: "",
          pass: "",
          role: "用户"
        },
      };
    },
    computed: {
      // 获取vuex中的showLogin，控制登录组件是否显示
      isLogin: {
        get() {
          return this.$store.getters.getShowLogin;
        },
        set(val) {
          this.$refs["ruleForm"].resetFields();
          this.setShowLogin(val);
        }
      }
    },
    methods: {
      ...mapActions(["setUser", "setShowLogin"]),
      
      // 显示注册组件
      showRegister() {
        this.isLogin = false;
        this.$emit('showRegister');
      },
      
      Login() {
        let username = this.LoginUser.name;
        let cx = this.LoginUser.role;
        
        // 通过element自定义表单校验规则，校验用户输入的用户信息
        this.$refs["ruleForm"].validate(valid => {
          //如果通过校验开始登录
          if (valid) {
            this.loading = true;

            if (this.LoginUser.role === '企业') {
              this.$axios.post("/api/front/loginqiyexinxi", {
                qiyehao: this.LoginUser.name,
                mima: this.LoginUser.pass
              })
              .then(res => {
                if (res.data.code === "0") {
                  this.isLogin = false;
                  let user = JSON.stringify(res.data.data);
                  localStorage.setItem("user", user);
                  this.setUser(res.data.data.user);
                  localStorage.setItem("username", username);
                  localStorage.setItem("cx", cx);
                  this.$message.success(res.data.msg || '登录成功');
                  this.$router.go(0);
                } else {
                  this.$refs["ruleForm"].resetFields();
                  this.$message.error(res.data.msg || '登录失败');
                }
              })
              .catch(err => {
                this.$message.error('登录失败，请稍后重试');
                return Promise.reject(err);
              })
              .finally(() => {
                this.loading = false;
              });
            }
            
            if (this.LoginUser.role === '用户') {
              this.$axios.post("/api/front/loginyonghuxinxi", {
                yonghuming: this.LoginUser.name,
                mima: this.LoginUser.pass
              })
              .then(res => {
                if (res.data.code === "0") {
                  this.isLogin = false;
                  let user = JSON.stringify(res.data.data);
                  localStorage.setItem("user", user);
                  this.setUser(res.data.data.user);
                  localStorage.setItem("username", username);
                  localStorage.setItem("cx", cx);
                  this.$message.success(res.data.msg || '登录成功');
                  this.$router.go(0);
                } else {
                  this.$refs["ruleForm"].resetFields();
                  this.$message.error(res.data.msg || '登录失败');
                }
              })
              .catch(err => {
                this.$message.error('登录失败，请稍后重试');
                return Promise.reject(err);
              })
              .finally(() => {
                this.loading = false;
              });
            }
          } else {
            return false;
          }
        });
      }
    }
  };
</script>
<style scoped>
/* 登录对话框样式 */
.login-dialog .el-dialog {
  border-radius: 16px;
  overflow: hidden;
  box-shadow: 0 20px 60px rgba(0, 0, 0, 0.15);
}

.login-dialog .el-dialog__header {
  display: none;
}

.login-dialog .el-dialog__body {
  padding: 0;
}

/* 登录头部 */
.login-header {
  background: linear-gradient(135deg, #2563eb 0%, #3b82f6 100%);
  color: white;
  text-align: center;
  padding: 40px 30px 30px 30px;
  position: relative;
}

.login-header::before {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  height: 3px;
  background: linear-gradient(90deg, #2563eb 0%, #3b82f6 50%, #60a5fa 100%);
}

.header-icon {
  margin-bottom: 20px;
}

.header-icon i {
  font-size: 48px;
  color: rgba(255, 255, 255, 0.9);
}

.login-header h2 {
  font-size: 28px;
  font-weight: 700;
  margin: 0 0 10px 0;
  color: white;
}

.login-header p {
  font-size: 16px;
  margin: 0;
  color: rgba(255, 255, 255, 0.8);
  font-weight: 400;
}

/* 登录表单 */
.login-form {
  padding: 30px;
}

.custom-input .el-input__inner {
  height: 50px;
  border-radius: 8px;
  border: 2px solid #e2e8f0;
  font-size: 16px;
  transition: all 0.3s ease;
  background: #f8fafc;
}

.custom-input .el-input__inner:focus {
  border-color: #2563eb;
  background: white;
  box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.1);
}

.custom-input .el-input__prefix {
  font-size: 18px;
  color: #64748b;
}

/* 角色选择 */
.role-selection {
  margin-bottom: 20px;
}

.role-group {
  display: flex;
  gap: 20px;
  justify-content: center;
}

.role-radio {
  margin-right: 0;
  padding: 12px 20px;
  border-radius: 8px;
  border: 2px solid #e2e8f0;
  transition: all 0.3s ease;
  background: #f8fafc;
}

.role-radio:hover {
  border-color: #2563eb;
  background: rgba(37, 99, 235, 0.05);
}

.role-radio.is-checked {
  border-color: #2563eb;
  background: rgba(37, 99, 235, 0.1);
  color: #2563eb;
}

.role-radio i {
  margin-right: 8px;
  font-size: 16px;
}

/* 登录按钮 */
.login-btn {
  width: 100%;
  height: 50px;
  background: linear-gradient(135deg, #2563eb 0%, #3b82f6 100%);
  border: none;
  border-radius: 8px;
  font-size: 16px;
  font-weight: 600;
  color: white;
  transition: all 0.3s ease;
  box-shadow: 0 4px 12px rgba(37, 99, 235, 0.3);
}

.login-btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 6px 20px rgba(37, 99, 235, 0.4);
}

.login-btn:active {
  transform: translateY(0);
}

.login-btn.is-loading {
  background: #94a3b8;
  cursor: not-allowed;
}

/* 登录底部 */
.login-footer {
  text-align: center;
  padding: 20px 30px 30px 30px;
  border-top: 1px solid #f1f5f9;
  background: #f8fafc;
}

.login-footer p {
  margin: 0 0 10px 0;
  color: #64748b;
  font-size: 14px;
}

.register-link {
  color: #2563eb;
  font-weight: 500;
  font-size: 14px;
  padding: 0;
  border: none;
  background: none;
  text-decoration: underline;
  transition: all 0.3s ease;
}

.register-link:hover {
  color: #1d4ed8;
  text-decoration: none;
}

/* 响应式设计 */
@media (max-width: 480px) {
  .login-dialog .el-dialog {
    width: 90% !important;
    margin: 20px auto;
  }
  
  .login-header {
    padding: 30px 20px 20px 20px;
  }
  
  .header-icon i {
    font-size: 40px;
  }
  
  .login-header h2 {
    font-size: 24px;
  }
  
  .login-header p {
    font-size: 14px;
  }
  
  .login-form {
    padding: 20px;
  }
  
  .custom-input .el-input__inner {
    height: 45px;
    font-size: 15px;
  }
  
  .role-group {
    gap: 15px;
  }
  
  .role-radio {
    padding: 10px 15px;
    font-size: 14px;
  }
  
  .login-btn {
    height: 45px;
    font-size: 15px;
  }
  
  .login-footer {
    padding: 15px 20px 20px 20px;
  }
}
</style>
