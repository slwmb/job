<template>
  <div id="register">
    <el-dialog 
      title="用户注册" 
      width="400px" 
      center 
      :visible.sync="isRegister"
      :close-on-click-modal="false"
      :close-on-press-escape="false"
      class="register-dialog">
      
      <div class="register-header">
        <div class="header-icon">
          <i class="el-icon-user-solid"></i>
        </div>
        <h2>创建账户</h2>
        <p>请填写注册信息</p>
      </div>

      <el-form :model="RegisterUser" :rules="rules" status-icon ref="ruleForm" class="register-form">
        <el-form-item prop="role" class="role-selection">
          <el-radio-group v-model="RegisterUser.role" class="role-group">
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
        
        <el-form-item prop="name">
          <el-input 
            prefix-icon="el-icon-user-solid" 
            placeholder="请输入账号" 
            v-model="RegisterUser.name"
            size="large"
            class="custom-input">
          </el-input>
        </el-form-item>
        
        <el-form-item prop="pass">
          <el-input 
            prefix-icon="el-icon-lock" 
            type="password" 
            placeholder="请输入密码" 
            v-model="RegisterUser.pass"
            size="large"
            class="custom-input"
            show-password>
          </el-input>
        </el-form-item>
        
        <el-form-item prop="confirmPass">
          <el-input 
            prefix-icon="el-icon-lock" 
            type="password" 
            placeholder="请再次输入密码" 
            v-model="RegisterUser.confirmPass"
            size="large"
            class="custom-input"
            show-password>
          </el-input>
        </el-form-item>
        
        <el-form-item>
          <el-button 
            size="large" 
            type="primary" 
            @click="Register" 
            :loading="loading"
            class="register-btn">
            {{ loading ? '注册中...' : '立即注册' }}
          </el-button>
        </el-form-item>
      </el-form>

      <div class="register-footer">
        <p>已有账户？</p>
        <el-button type="text" @click="showLogin" class="login-link">
          立即登录
        </el-button>
      </div>
    </el-dialog>
  </div>
</template>
<script>
export default {
  name: "MyRegister",
  props: ["register"],
  data() {
    // 用户名的校验方法
    let validateName = (rule, value, callback) => {
      if (!value) {
        return callback(new Error("请输入用户名"));
      }
      // 用户名以字母开头,长度在5-16之间,允许字母数字下划线
      const userNameRule = /^[a-zA-Z][a-zA-Z0-9_]{4,15}$/;
      if (userNameRule.test(value)) {
        //判断数据库中是否已经存在该用户名
        let bb = this.RegisterUser.role;
        if (bb === '用户') {
          this.$axios
            .post("/api/front/findyonghuxinxiyonghuming", {yonghuming: this.RegisterUser.name})
            .then(res => {
              // "0"代表用户名不存在，可以注册
              if (res.data.code == "0") {
                return callback();
              } else {
                return callback(new Error(res.data.msg));
              }
            })
            .catch(err => {
              return Promise.reject(err);
            });
        }
        if (bb === '企业') {
          this.$axios
            .post("/api/front/findqiyexinxiqiyehao", {qiyehao: this.RegisterUser.name})
            .then(res => {
              // "0"代表用户名不存在，可以注册
              if (res.data.code == "0") {
                return callback();
              } else {
                return callback(new Error(res.data.msg));
              }
            })
            .catch(err => {
              return Promise.reject(err);
            });
        }
      } else {
        return callback(new Error("字母开头,长度5-16之间,允许字母数字下划线"));
      }
    };
    
    // 密码的校验方法
    let validatePass = (rule, value, callback) => {
      if (value === "") {
        return callback(new Error("请输入密码"));
      }
      // 密码以字母开头,长度在6-18之间,允许字母数字和下划线
      const passwordRule = /^[a-zA-Z]\w{5,17}$/;
      if (passwordRule.test(value)) {
        return callback();
      } else {
        return callback(
          new Error("字母开头,长度6-18之间,允许字母数字和下划线")
        );
      }
    };
    
    // 确认密码的校验方法
    let validateConfirmPass = (rule, value, callback) => {
      if (value === "") {
        return callback(new Error("请输入确认密码"));
      }
      // 校验是否与密码一致
      if (this.RegisterUser.pass != "" && value === this.RegisterUser.pass) {
        return callback();
      } else {
        return callback(new Error("两次输入的密码不一致"));
      }
    };
    
    return {
      loading: false, // 注册加载状态
      isRegister: false, // 控制注册组件是否显示
      RegisterUser: {
        name: "",
        pass: "",
        confirmPass: "",
        role: "用户"
      },
      // 用户信息校验规则,validator(校验方法),trigger(触发方式),blur为在组件 Input 失去焦点时触发
      rules: {
        name: [{ validator: validateName, trigger: "blur" }],
        pass: [{ validator: validatePass, trigger: "blur" }],
        confirmPass: [{ validator: validateConfirmPass, trigger: "blur" }]
      }
    };
  },
  watch: {
    // 监听父组件传过来的register变量，设置this.isRegister的值
    register: function(val) {
      if (val) {
        this.isRegister = val;
      }
    },
    // 监听this.isRegister变量的值，更新父组件register变量的值
    isRegister: function(val) {
      if (!val) {
        this.$refs["ruleForm"].resetFields();
        this.$emit("fromChild", val);
      }
    }
  },
  methods: {
    // 显示登录组件
    showLogin() {
      this.isRegister = false;
      this.$emit('showLogin');
    },
    
    Register() {
      let aa = this.RegisterUser.role;
      // 通过element自定义表单校验规则，校验用户输入的用户信息
      this.$refs["ruleForm"].validate(valid => {
        //如果通过校验开始注册
        if (valid) {
          this.loading = true;
          
          if (aa === '用户') {
            this.$axios
              .post("/api/front/zhuceyonghuxinxi", {
                yonghuming: this.RegisterUser.name,
                mima: this.RegisterUser.pass,
              })
              .then(res => {
                // "0"代表注册成功，其他的均为失败
                if (res.data.code === "0") {
                  // 隐藏注册组件
                  this.isRegister = false;
                  // 弹出通知框提示注册成功信息
                  this.$message.success(res.data.msg || '注册成功');
                } else {
                  // 弹出通知框提示注册失败信息
                  this.$message.error(res.data.msg || '注册失败');
                }
              })
              .catch(err => {
                this.$message.error('注册失败，请稍后重试');
                return Promise.reject(err);
              })
              .finally(() => {
                this.loading = false;
              });
          }
          
          if (aa === '企业') {
            this.$axios
              .post("/api/front/zhuceqiyexinxi", {
                qiyehao: this.RegisterUser.name,
                mima: this.RegisterUser.pass,
              })
              .then(res => {
                // "0"代表注册成功，其他的均为失败
                if (res.data.code === "0") {
                  // 隐藏注册组件
                  this.isRegister = false;
                  // 弹出通知框提示注册成功信息
                  this.$message.success(res.data.msg || '注册成功');
                } else {
                  // 弹出通知框提示注册失败信息
                  this.$message.error(res.data.msg || '注册失败');
                }
              })
              .catch(err => {
                this.$message.error('注册失败，请稍后重试');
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
/* 注册对话框样式 */
.register-dialog .el-dialog {
  border-radius: 16px;
  overflow: hidden;
  box-shadow: 0 20px 60px rgba(0, 0, 0, 0.15);
}

.register-dialog .el-dialog__header {
  display: none;
}

.register-dialog .el-dialog__body {
  padding: 0;
}

/* 注册头部 */
.register-header {
  background: linear-gradient(135deg, #059669 0%, #10b981 100%);
  color: white;
  text-align: center;
  padding: 40px 30px 30px 30px;
  position: relative;
}

.register-header::before {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  height: 3px;
  background: linear-gradient(90deg, #059669 0%, #10b981 50%, #34d399 100%);
}

.header-icon {
  margin-bottom: 20px;
}

.header-icon i {
  font-size: 48px;
  color: rgba(255, 255, 255, 0.9);
}

.register-header h2 {
  font-size: 28px;
  font-weight: 700;
  margin: 0 0 10px 0;
  color: white;
}

.register-header p {
  font-size: 16px;
  margin: 0;
  color: rgba(255, 255, 255, 0.8);
  font-weight: 400;
}

/* 注册表单 */
.register-form {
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
  border-color: #059669;
  background: white;
  box-shadow: 0 0 0 3px rgba(5, 150, 105, 0.1);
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
  border-color: #059669;
  background: rgba(5, 150, 105, 0.05);
}

.role-radio.is-checked {
  border-color: #059669;
  background: rgba(5, 150, 105, 0.1);
  color: #059669;
}

.role-radio i {
  margin-right: 8px;
  font-size: 16px;
}

/* 注册按钮 */
.register-btn {
  width: 100%;
  height: 50px;
  background: linear-gradient(135deg, #059669 0%, #10b981 100%);
  border: none;
  border-radius: 8px;
  font-size: 16px;
  font-weight: 600;
  color: white;
  transition: all 0.3s ease;
  box-shadow: 0 4px 12px rgba(5, 150, 105, 0.3);
}

.register-btn:hover {
  transform: translateY(-2px);
  box-shadow: 0 6px 20px rgba(5, 150, 105, 0.4);
}

.register-btn:active {
  transform: translateY(0);
}

.register-btn.is-loading {
  background: #94a3b8;
  cursor: not-allowed;
}

/* 注册底部 */
.register-footer {
  text-align: center;
  padding: 20px 30px 30px 30px;
  border-top: 1px solid #f1f5f9;
  background: #f8fafc;
}

.register-footer p {
  margin: 0 0 10px 0;
  color: #64748b;
  font-size: 14px;
}

.login-link {
  color: #059669;
  font-weight: 500;
  font-size: 14px;
  padding: 0;
  border: none;
  background: none;
  text-decoration: underline;
  transition: all 0.3s ease;
}

.login-link:hover {
  color: #047857;
  text-decoration: none;
}

/* 响应式设计 */
@media (max-width: 480px) {
  .register-dialog .el-dialog {
    width: 90% !important;
    margin: 20px auto;
  }
  
  .register-header {
    padding: 30px 20px 20px 20px;
  }
  
  .header-icon i {
    font-size: 40px;
  }
  
  .register-header h2 {
    font-size: 24px;
  }
  
  .register-header p {
    font-size: 14px;
  }
  
  .register-form {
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
  
  .register-btn {
    height: 45px;
    font-size: 15px;
  }
  
  .register-footer {
    padding: 15px 20px 20px 20px;
  }
}
</style>
