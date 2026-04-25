<template>
  <div class="resume-submit-page">
    <!-- 面包屑导航 -->
    <div class="breadcrumb-section">
      <div class="container">
        <el-breadcrumb separator-class="el-icon-arrow-right">
          <el-breadcrumb-item to="/">首页</el-breadcrumb-item>
          <el-breadcrumb-item to="/gangweixinxilisttp">岗位信息</el-breadcrumb-item>
          <el-breadcrumb-item :to="`/gangweixinxidetail/${$route.params.id}`">岗位详情</el-breadcrumb-item>
          <el-breadcrumb-item>投递简历</el-breadcrumb-item>
        </el-breadcrumb>
      </div>
    </div>

    <!-- 蓝色头部区域 -->
    <div class="blue-header">
      <div class="container">
        <div class="header-content">
          <!-- 左侧岗位图片 -->
          <div class="job-image">
            <img :src="`/api/`+gangweixinxi.tupian" :alt="gangweixinxi.gangweimingcheng" />
          </div>
          
          <!-- 中间岗位信息 -->
          <div class="job-info">
            <h1 class="job-title">{{gangweixinxi.gangweimingcheng}}</h1>
            <div class="job-location">
              <i class="el-icon-location"></i>
              <span>{{gangweixinxi.gongzuodidian}}</span>
            </div>
          </div>
          
          <!-- 右侧薪资信息 -->
          <div class="salary-info">
            <div class="salary-amount">{{gangweixinxi.xinzi}}</div>
            <div class="salary-label">薪资待遇</div>
          </div>
          
          <!-- 右上角返回按钮 -->
          <div class="back-button">
            <el-button type="primary" icon="el-icon-arrow-left" @click="goBack" circle></el-button>
          </div>
        </div>
      </div>
    </div>

    <!-- 白色内容区域 -->
    <div class="white-content">
      <div class="container">
        <!-- 简历投递表单 -->
        <div class="resume-form-section">
          <h2 class="section-title">简历投递</h2>
          <p class="section-subtitle">请填写您的个人信息和上传简历文件</p>
          
          <el-form label-width="120px" ref="editForm" :model="editForm" :rules="rules" class="resume-form">
            <!-- 岗位信息区域 -->
            <div class="form-section">
              <h3 class="subsection-title">岗位信息</h3>
              <div class="info-grid">
                <div class="info-item">
                  <span class="label">岗位名称：</span>
                  <span class="value">{{editForm.gangweimingcheng}}</span>
                </div>
                <div class="info-item">
                  <span class="label">工作时间：</span>
                  <span class="value">{{editForm.gongzuoshijian}}</span>
                </div>
                <div class="info-item">
                  <span class="label">企业号：</span>
                  <span class="value">{{editForm.qiyehao}}</span>
                </div>
                <div class="info-item">
                  <span class="label">企业名称：</span>
                  <span class="value">{{editForm.qiyemingcheng}}</span>
                </div>
                <div class="info-item">
                  <span class="label">负责人：</span>
                  <span class="value">{{editForm.fuzeren}}</span>
                </div>
                <div class="info-item">
                  <span class="label">用户名：</span>
                  <span class="value">{{editForm.yonghuming}}</span>
                </div>
              </div>
            </div>

            <!-- 个人信息区域 -->
            <div class="form-section">
              <h3 class="subsection-title">个人信息</h3>
              <div class="form-grid">
                <el-form-item label="姓名" prop="xingming">
                  <el-input v-model="editForm.xingming" placeholder="请输入您的姓名"></el-input>
                </el-form-item>
                <el-form-item label="手机号码" prop="shouji">
                  <el-input v-model="editForm.shouji" placeholder="请输入您的手机号码"></el-input>
                </el-form-item>
              </div>
            </div>

            <!-- 简历文件上传区域 -->
            <div class="form-section">
              <h3 class="subsection-title">简历文件</h3>
              <div class="upload-section">
                <el-form-item label="上传简历" prop="jianliwenjian">
                  <div class="upload-area">
                    <el-upload 
                      class="resume-uploader" 
                      action="/api/files/front/uploadwenjian" 
                      :headers="headers" 
                      :show-file-list="false" 
                      :on-success="handleJianliwenjianSuccess"
                      :before-upload="beforeUpload">
                      <div class="upload-content">
                        <i class="el-icon-upload"></i>
                        <div class="upload-text">
                          <p>点击上传简历文件</p>
                          <span>支持 PDF、Word、TXT 格式，文件大小不超过 10MB</span>
                        </div>
                      </div>
                    </el-upload>
                    <div v-if="editForm.jianliwenjian" class="file-info">
                      <i class="el-icon-document"></i>
                      <span>简历文件已上传</span>
                      <el-button type="text" @click="downloadFile" size="small">下载</el-button>
                    </div>
                  </div>
                </el-form-item>
              </div>
            </div>

            <!-- 提交按钮 -->
            <div class="form-actions">
              <el-button type="primary" :loading="loading" @click="submitForm('editForm')" class="submit-btn">
                <i class="el-icon-check"></i>
                提交投递
              </el-button>
              <el-button @click="goBack" class="cancel-btn">
                <i class="el-icon-arrow-left"></i>
                返回岗位详情
              </el-button>
            </div>
        </el-form>
        </div>
      </div>
    </div>
  </div>
</template>
<script>

  export default {
    data() {
      return {
        dis: false, // 控制“加入购物车按钮是否可用”
		username:'',
        cx:'',
		//xiabiaoduan2
		gangweixinxiID:'',
gangweixinxi:'',
loading: false,
headers: {
  'X-Token': localStorage.getItem('token') || ''
},
        rules: {
          xingming: [
            { required: true, message: '请输入姓名', trigger: 'blur' }
          ],
          shouji: [
            { required: true, message: '请输入手机号码', trigger: 'blur' },
            { pattern: /^1[3-9]\d{9}$/, message: '请输入正确的手机号码', trigger: 'blur' }
          ],
          jianliwenjian: [
            { required: true, message: '请上传简历文件', trigger: 'change' }
          ]
        },
        editForm: {
          avater:'',
          gangweimingcheng:'',
gongzuoshijian:'',
qiyehao:'',
qiyemingcheng:'',
fuzeren:'',
yonghuming:'',
xingming:'',
shouji:'',
jianliwenjian:'',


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
      if (localStorage.getItem("user")) {
            // 如果已经登录，设置vuex登录状态
            //this.setUser(JSON.parse(localStorage.getItem("user")));
			this.userInfo=JSON.parse(localStorage.getItem("user"));
            this.username = localStorage.getItem("username");
            this.cx = localStorage.getItem("cx");
        }
		this.editForm.yonghuming= this.username;
		//xiabiaoduan3
	  this.editForm.xingming= this.userInfo.xingming;
				this.editForm.shouji= this.userInfo.shouji;
				
	  
	  let id = this.$route.params.id;this.getDetails(id);
    },
    methods: {
	//xiabiaoduan4
	//xia2sui1
      getProjectNum () {
        const projectTime = new Date() // 当前中国标准时间
        const Year = projectTime.getFullYear() // 获取当前年份 支持IE和火狐浏览器.
        const Month = projectTime.getMonth() + 1 // 获取中国区月份
        const Day = projectTime.getDate() // 获取几号
        var CurrentDate = Year
        if (Month >= 10) { // 判断月份和几号是否大于10或者小于10
          CurrentDate += Month
        } else {
          CurrentDate += '0' + Month
        }
        if (Day >= 10) {
          CurrentDate += Day
        } else {
          CurrentDate += '0' + Day
        }
        return CurrentDate
      },
	  //qixuzhijixsuan3
	  getDetails(id){
			this.$axios
                .get("/api/front/getgangweixinxidetail/"+id,)
                .then(res => {
                  this.gangweixinxi = res.data.data;
                  this.editForm.gangweimingcheng = this.gangweixinxi.gangweimingcheng;
					this.editForm.gongzuoshijian = this.gangweixinxi.gongzuoshijian;
					this.editForm.qiyehao = this.gangweixinxi.qiyehao;
					this.editForm.qiyemingcheng = this.gangweixinxi.qiyemingcheng;
					this.editForm.fuzeren = this.gangweixinxi.fuzeren;
				
                  this.editForm.yonghuming= this.username;
                })
                .catch(err => {
                  return Promise.reject(err);
                });
			
		},
	  beforeUpload(file) {
      const isValidType = ['application/pdf', 'application/msword', 'application/vnd.openxmlformats-officedocument.wordprocessingml.document', 'text/plain'].includes(file.type);
      const isLt10M = file.size / 1024 / 1024 < 10;

      if (!isValidType) {
        this.$message.error('只能上传 PDF、Word、TXT 格式的文件!');
        return false;
      }
      if (!isLt10M) {
        this.$message.error('文件大小不能超过 10MB!');
        return false;
      }
      return true;
		},
	  handleJianliwenjianSuccess(res, file) {
				if(res.code == "0") {
					this.editForm.jianliwenjian = "/files/download/"+res.data.id
					this.$message({
						type: 'success',
						message: '简历文件上传成功！'
					})
				}
				else {
					this.$message({
						type: 'error',
						message: res.msg || '文件上传失败'
					})
				}
			},
			downloadFile() {
      if (this.editForm.jianliwenjian) {
        window.open(this.editForm.jianliwenjian, '_blank');
      }
		},
				
      submitForm(editData) {
        this.$refs[editData].validate(valid => {
          if (valid) {
            this.loading = true;
              this.$axios
                      .post("/api/front/postjianlitoudi/",this.editForm)
                      .then(res => {
                        this.loading = false;
                        if (res.data.code == '0') {
						//kuabiaogaizhi1
                          this.$message({
                            type: 'success',
                            message: '简历投递成功！'
                          })
                        }
						
						else {
                          this.$message({
                            type: 'error',
                            message: res.data.msg || '投递失败'
                          })
                        }
                      }).catch(err => {
                this.loading = false;
                  this.$message.error('操作失败，请稍后再试！')
              })
          } else {
            return false;
          }
        });
      },
      goBack() {
        this.$router.go(-1);
      },
    }
  };
</script>
<style scoped>
/* 页面整体样式 */
.resume-submit-page {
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
  justify-content: space-between;
  max-width: 1200px;
    margin: 0 auto;
  padding: 0 20px;
}

.job-image img {
  width: 120px;
  height: 120px;
  border-radius: 8px;
  object-fit: cover;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
}

.job-info {
  flex-grow: 1;
  margin-left: 40px;
}

.job-title {
  font-size: 36px;
  font-weight: 700;
  margin: 0 0 10px 0;
  line-height: 1.2;
  color: white;
}

.job-location {
  display: flex;
  align-items: center;
  font-size: 16px;
  color: #e0e7ff;
  opacity: 0.9;
}

.job-location i {
  margin-right: 8px;
  font-size: 20px;
  color: #e0e7ff;
}

.salary-info {
  text-align: right;
  margin-left: 40px;
}

.salary-amount {
  font-size: 32px;
  font-weight: 700;
  color: white;
}

.salary-label {
  font-size: 16px;
  color: #e0e7ff;
  opacity: 0.9;
  margin-top: 5px;
  }

.back-button {
  margin-left: 20px;
}

.back-button .el-button {
  background: rgba(255, 255, 255, 0.2);
  border-color: rgba(255, 255, 255, 0.3);
  color: white;
}

.back-button .el-button:hover {
  background: rgba(255, 255, 255, 0.3);
  border-color: rgba(255, 255, 255, 0.4);
  color: white;
}

/* 白色内容区域 */
.white-content {
  background: white;
  border-radius: 12px;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
  border: 1px solid #e2e8f0;
  overflow: hidden;
  margin-bottom: 40px;
}

/* 简历投递表单 */
.resume-form-section {
  padding: 40px;
}

.section-title {
  font-size: 28px;
  font-weight: 700;
  color: #1e293b;
  margin: 0 0 10px 0;
  line-height: 1.2;
}

.section-subtitle {
  font-size: 16px;
  color: #64748b;
  margin: 0 0 30px 0;
}

/* 表单区域 */
.form-section {
  margin-bottom: 40px;
}

.form-section:last-child {
  margin-bottom: 0;
}

.subsection-title {
  font-size: 20px;
  font-weight: 600;
  color: #1e293b;
  margin: 0 0 20px 0;
  padding-bottom: 10px;
  border-bottom: 2px solid #2563eb;
  display: inline-block;
}

/* 信息网格 */
.info-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
  gap: 15px;
  margin-bottom: 20px;
}

.info-item {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 12px 0;
  border-bottom: 1px solid #f1f5f9;
}

.info-item:last-child {
  border-bottom: none;
}

.info-item .label {
  font-weight: 600;
  color: #475569;
  font-size: 14px;
}

.info-item .value {
  color: #1e293b;
  font-size: 14px;
  text-align: right;
  flex: 1;
  margin-left: 20px;
}

/* 表单网格 */
.form-grid {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
  gap: 20px;
}

/* 表单项样式 */
.el-form-item {
  margin-bottom: 20px;
}

.el-form-item__label {
  font-weight: 600;
  color: #475569;
  font-size: 14px;
}

.el-input__inner {
  border-radius: 8px;
  border: 1px solid #e2e8f0;
  transition: all 0.3s ease;
  font-size: 14px;
}

.el-input__inner:focus {
  border-color: #2563eb;
  box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.1);
}

.el-input__inner:disabled {
  background-color: #f8fafc;
  color: #64748b;
  cursor: not-allowed;
}

/* 上传区域 */
.upload-section {
  margin-top: 20px;
}

.upload-area {
  border: 2px dashed #cbd5e1;
  border-radius: 12px;
  padding: 30px;
  text-align: center;
  transition: all 0.3s ease;
  background: #f8fafc;
}

.upload-area:hover {
  border-color: #2563eb;
  background: #f0f9ff;
}

.upload-content {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 15px;
}

.upload-content i {
  font-size: 48px;
  color: #94a3b8;
  transition: all 0.3s ease;
}

.upload-area:hover .upload-content i {
  color: #2563eb;
}

.upload-text p {
  font-size: 16px;
  font-weight: 600;
  color: #1e293b;
  margin: 0 0 5px 0;
}

.upload-text span {
  font-size: 14px;
  color: #64748b;
}

/* 文件信息 */
.file-info {
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 10px;
  margin-top: 15px;
  padding: 15px;
  background: #f0f9ff;
  border-radius: 8px;
  border: 1px solid #bae6fd;
}

.file-info i {
  color: #2563eb;
  font-size: 20px;
  }

.file-info span {
  color: #1e293b;
  font-weight: 500;
}

/* 表单操作 */
.form-actions {
  display: flex;
  gap: 15px;
  justify-content: center;
  margin-top: 40px;
  padding-top: 30px;
  border-top: 1px solid #e2e8f0;
}

.submit-btn, .cancel-btn {
  min-width: 140px;
  height: 48px;
  font-weight: 500;
  border-radius: 8px;
  transition: all 0.3s ease;
  font-size: 15px;
}

.submit-btn {
  background: #2563eb;
  border-color: #2563eb;
}

.submit-btn:hover {
  background: #1d4ed8;
  border-color: #1d4ed8;
  transform: translateY(-2px);
}

.cancel-btn {
  background: #f8fafc;
  border-color: #e2e8f0;
  color: #64748b;
}

.cancel-btn:hover {
  background: #f1f5f9;
  border-color: #cbd5e1;
  color: #475569;
  transform: translateY(-2px);
}

/* 响应式设计 */
@media (max-width: 1024px) {
  .header-content {
    flex-direction: column;
    align-items: flex-start;
    gap: 20px;
  }
  
  .job-image img {
    width: 100px;
    height: 100px;
  }
  
  .job-info {
    margin-left: 0;
    text-align: center;
  }
  
  .salary-info {
    text-align: center;
    margin-left: 0;
  }
  
  .back-button {
    position: absolute;
    top: 20px;
    right: 20px;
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
  
  .job-image img {
    width: 80px;
    height: 80px;
  }
  
  .job-info {
    margin-left: 0;
    text-align: center;
  }
  
  .job-title {
    font-size: 28px;
  }
  
  .salary-info {
    text-align: center;
    margin-left: 0;
  }
  
  .salary-amount {
    font-size: 28px;
  }
  
  .back-button {
    position: absolute;
    top: 15px;
    right: 15px;
  }
  
  .resume-form-section {
    padding: 30px 20px;
  }
  
  .section-title {
    font-size: 24px;
  }
  
  .section-subtitle {
    font-size: 14px;
  }
  
  .info-grid {
    grid-template-columns: 1fr;
    gap: 10px;
  }
  
  .form-grid {
    grid-template-columns: 1fr;
    gap: 15px;
  }
  
  .form-actions {
    flex-direction: column;
    gap: 10px;
  }
  
  .submit-btn, .cancel-btn {
    width: 100%;
  }
  
  .upload-area {
    padding: 20px;
  }
  
  .upload-content i {
    font-size: 36px;
  }
  
  .upload-text p {
    font-size: 14px;
  }
  
  .upload-text span {
    font-size: 12px;
  }
}

@media (max-width: 480px) {
  .blue-header {
    padding: 25px 0;
  }
  
  .header-content {
    padding: 0 15px;
  }
  
  .job-image img {
    width: 60px;
    height: 60px;
  }
  
  .job-info {
    margin-left: 0;
    text-align: center;
  }
  
  .job-title {
    font-size: 24px;
  }
  
  .salary-info {
    text-align: center;
    margin-left: 0;
  }
  
  .salary-amount {
    font-size: 24px;
  }
  
  .back-button {
    position: absolute;
    top: 10px;
    right: 10px;
  }
  
  .resume-form-section {
    padding: 25px 15px;
  }
  
  .section-title {
    font-size: 20px;
  }

  .section-subtitle {
    font-size: 13px;
  }
  
  .subsection-title {
    font-size: 18px;
  }
  
  .form-section {
    margin-bottom: 30px;
  }
  
  .info-item {
    flex-direction: column;
    align-items: flex-start;
    gap: 5px;
  }
  
  .info-item .value {
    text-align: left;
    margin-left: 0;
  }
  
  .upload-area {
    padding: 15px;
  }
  
  .upload-content i {
    font-size: 32px;
  }
  
  .file-info {
    padding: 10px;
  }
}
</style>
