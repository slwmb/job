<template>
	<div class="personal">
		<div class="personal-container">
			<div class="personal-header">
				<h2>企业信息设置</h2>
				<p>管理您的企业资料和基本信息</p>
			</div>
			
			<div class="personal-form-card">
				<el-form label-width="100px" ref="editForm" :model="editForm" :rules="rules" class="personal-form">
					<div class="form-section">
						<h3 class="section-title">基本信息</h3>
						<div class="form-row">
							<el-form-item label="企业号" prop="qiyehao">
								<el-input 
									size="medium" 
									v-model="editForm.qiyehao" 
									auto-complete="off" 
									placeholder="请输入企业号"
									class="modern-input"
								></el-input>
							</el-form-item>
							<el-form-item label="企业名称" prop="qiyemingcheng">
								<el-input 
									size="medium" 
									v-model="editForm.qiyemingcheng" 
									auto-complete="off" 
									placeholder="请输入企业名称"
									class="modern-input"
								></el-input>
							</el-form-item>
						</div>
						
						<div class="form-row">
							<el-form-item label="负责人" prop="fuzeren">
								<el-input 
									size="medium" 
									v-model="editForm.fuzeren" 
									auto-complete="off" 
									placeholder="请输入负责人姓名"
									class="modern-input"
								></el-input>
							</el-form-item>
							<el-form-item label="联系电话" prop="lianxidianhua">
								<el-input 
									size="medium" 
									v-model="editForm.lianxidianhua" 
									auto-complete="off" 
									placeholder="请输入联系电话"
									class="modern-input"
								></el-input>
							</el-form-item>
						</div>
						
						<div class="form-row">
							<el-form-item label="企业地址" prop="qiyedizhi">
								<el-input 
									size="medium" 
									v-model="editForm.qiyedizhi" 
									auto-complete="off" 
									placeholder="请输入企业详细地址"
									class="modern-input"
								></el-input>
							</el-form-item>
						</div>
					</div>
					
					<div class="form-section">
						<h3 class="section-title">企业形象</h3>
						<el-form-item label="企业照片" prop="qiyezhaopian">
							<div class="photo-section">
								<el-upload 
									class='avatar-uploader' 
									action='http://localhost:9999/files/upload' 
									:headers='headers' 
									:show-file-list='false' 
									:on-success='handleQiyezhaopianSuccess' 
									:before-upload='beforeQiyezhaopianUpload'
								>
									<div class="photo-container">
										<img v-if='editForm.qiyezhaopian' :src='editForm.qiyezhaopian' class='company-photo'>
										<div v-else class='photo-uploader-icon'>
											<i class="el-icon-plus"></i>
											<p>点击上传企业照片</p>
										</div>
									</div>
								</el-upload>
								<div class="photo-tips">
									<p>支持 JPG 格式，文件大小不超过 2MB</p>
									<p>建议尺寸：400x300 像素</p>
								</div>
							</div>
						</el-form-item>
					</div>
					
					<div class="form-section">
						<h3 class="section-title">企业介绍</h3>
						<el-form-item label="企业简介" prop="qiyejianjie">
							<el-input 
								type="textarea" 
								size="medium" 
								v-model="editForm.qiyejianjie" 
								auto-complete="off" 
								placeholder="请输入企业简介，包括经营范围、企业文化等"
								class="modern-textarea"
								:rows="4"
							></el-input>
						</el-form-item>
					</div>
				</el-form>
				
				<div class="form-actions">
					<el-button 
						size="medium" 
						type="primary" 
						:loading="loading" 
						class="submit-btn" 
						@click="submitForm('editForm')"
					>
						<i class="el-icon-check"></i>
						保存更改
					</el-button>
					<el-button 
						size="medium" 
						class="reset-btn" 
						@click="resetForm"
					>
						<i class="el-icon-refresh"></i>
						重置
					</el-button>
				</div>
			</div>
		</div>
	</div>
</template>

<script>
	import {qiyexinxiEdit, qiyexinxiSave,qiyexinxiDetail} from "@/api/qiyexinxi/qiyexinxiApi";
	import {Session} from "@/utils/storage";

export default {
	name: 'personal',
	data() {
		return {
			loading: false,
			rules: {
				qiyehao: [{ required: true, message: '请输入企业号', trigger: 'blur' }],
				lianxidianhua: [{ pattern: /^[1][3,4,5,7,8][0-9]{9}$/,required: true,message: '请输入正确的手机号',trigger: 'blur'}],
			},
			editForm: {
				avater:''
			},
		};
	},
	created() {
		this.getDetail()
	},
	computed: {
		headers(){
			return {"token":Session.get("token")}
		},
	},
	methods:{
		getDetail(){
			if (!Session.get('userInfo')) return false;
			this.userInfo = Session.get('userInfo');
			console.log(this.userInfo);
			qiyexinxiDetail(this.userInfo.id).then(res=>{
				if (res.code == '0') {
					this.editForm = res.data;
				}
			}).catch(err => {
				if(err){
					this.$message.error(err)
				}else {
					this.$message.error('操作失败，请稍后再试！')
				}
			})
		},
		
		// 重置表单
		resetForm() {
			this.$refs.editForm.resetFields();
			this.getDetail();
		},
		
		// 编辑、增加页面保存方法
		submitForm(editData) {
			this.$refs[editData].validate(valid => {
				if (valid) {
					this.loading = true;
					if(this.editForm.id){
						qiyexinxiEdit(this.editForm).then(res => {
							this.loading = false;
							if (res.code == '0') {
								this.getDetail()
								this.$message({
									type: 'success',
									message: '企业信息修改成功！'
								})
								this.$store.dispatch('userInfos/setUserInfos',this.editForm);
							} else {
								this.$message({
									type: 'info',
									message: res.msg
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
					}else {
						qiyexinxiSave(this.editForm).then(res => {
							this.loading = false;
							if (res.code == '0') {
								this.getDetail()
								this.$message({
									type: 'success',
									message: '企业信息添加成功！'
								})
							} else {
								this.$message({
									type: 'info',
									message: res.msg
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
					}
				} else {
					return false
				}
			})
		},
		handleQiyezhaopianSuccess(res, file) {
				if(res.code == "0") {
					this.editForm.qiyezhaopian = "/files/download/"+res.data.id
				}
			},
			beforeQiyezhaopianUpload(file) {
				const isJPG = file.type === 'image/jpeg';
				const isLt2M = file.size / 1024 / 1024 < 2;

				if (!isJPG) {
					this.$message.error('上传图片只能是 JPG 格式!');
				}
				if (!isLt2M) {
					this.$message.error('上传图片大小不能超过 2MB!');
				}
				return isJPG && isLt2M;
			},				
	}
};
</script>

<style scoped lang="scss">
.personal {
	min-height: 100vh;
	background: linear-gradient(135deg, #f8fafc 0%, #e3f2fd 100%);
	padding: 20px;
	
	.personal-container {
		max-width: 900px;
		margin: 0 auto;
		
		.personal-header {
			text-align: center;
			margin-bottom: 30px;
			padding: 30px;
			background: linear-gradient(135deg, #1976d2 0%, #42a5f5 100%);
			border-radius: 16px;
			color: white;
			box-shadow: 0 8px 32px rgba(25, 118, 210, 0.2);
			
			h2 {
				font-size: 28px;
				font-weight: 600;
				margin: 0 0 10px 0;
				color: white;
			}
			
			p {
				font-size: 16px;
				margin: 0;
				opacity: 0.9;
				color: white;
			}
		}
		
		.personal-form-card {
			background: white;
			border-radius: 16px;
			padding: 40px;
			box-shadow: 0 8px 32px rgba(25, 118, 210, 0.1);
			border: 1px solid #e3f2fd;
			
			.personal-form {
				.form-section {
					margin-bottom: 40px;
					
					.section-title {
						font-size: 18px;
						font-weight: 600;
						color: #1976d2;
						margin: 0 0 20px 0;
						padding-bottom: 10px;
						border-bottom: 2px solid #e3f2fd;
						position: relative;
						
						&::after {
							content: '';
							position: absolute;
							bottom: -2px;
							left: 0;
							width: 40px;
							height: 2px;
							background: #1976d2;
						}
					}
					
					.form-row {
						display: flex;
						gap: 20px;
						margin-bottom: 20px;
						
						.el-form-item {
							flex: 1;
							margin-bottom: 0;
						}
					}
					
					.photo-section {
						.photo-container {
							display: inline-block;
							cursor: pointer;
							
							.company-photo {
								width: 200px;
								height: 150px;
								border-radius: 12px;
								object-fit: cover;
								border: 4px solid #e3f2fd;
								transition: all 0.3s ease;
								box-shadow: 0 4px 16px rgba(25, 118, 210, 0.1);
								
								&:hover {
									border-color: #1976d2;
									transform: scale(1.02);
									box-shadow: 0 8px 24px rgba(25, 118, 210, 0.2);
								}
							}
							
							.photo-uploader-icon {
								width: 200px;
								height: 150px;
								border: 2px dashed #e3f2fd;
								border-radius: 12px;
								display: flex;
								flex-direction: column;
								align-items: center;
								justify-content: center;
								cursor: pointer;
								transition: all 0.3s ease;
								background: #f8fafc;
								
								&:hover {
									border-color: #1976d2;
									background: #e3f2fd;
								}
								
								i {
									font-size: 32px;
									color: #1976d2;
									margin-bottom: 12px;
								}
								
								p {
									font-size: 14px;
									color: #1976d2;
									margin: 0;
									text-align: center;
									line-height: 1.4;
								}
							}
						}
						
						.photo-tips {
							margin-top: 16px;
							
							p {
								font-size: 12px;
								color: #666;
								margin: 0 0 4px 0;
								line-height: 1.4;
							}
						}
					}
				}
			}
			
			.form-actions {
				display: flex;
				justify-content: center;
				gap: 20px;
				margin-top: 40px;
				padding-top: 30px;
				border-top: 1px solid #e3f2fd;
				
				.submit-btn {
					background: #1976d2;
					border-color: #1976d2;
					padding: 12px 30px;
					font-size: 16px;
					font-weight: 500;
					border-radius: 8px;
					transition: all 0.3s ease;
					
					&:hover {
						background: #1565c0;
						border-color: #1565c0;
						transform: translateY(-2px);
						box-shadow: 0 8px 25px rgba(25, 118, 210, 0.3);
					}
					
					i {
						margin-right: 8px;
					}
				}
				
				.reset-btn {
					background: white;
					border-color: #e3f2fd;
					color: #1976d2;
					padding: 12px 30px;
					font-size: 16px;
					font-weight: 500;
					border-radius: 8px;
					transition: all 0.3s ease;
					
					&:hover {
						background: #f8fafc;
						border-color: #1976d2;
						color: #1976d2;
					}
					
					i {
						margin-right: 8px;
					}
				}
			}
		}
	}
}

// 现代化输入框样式
.modern-input {
	::v-deep .el-input__inner {
		border: 2px solid #e3f2fd;
		border-radius: 8px;
		padding: 12px 16px;
		font-size: 14px;
		transition: all 0.3s ease;
		
		&:focus {
			border-color: #1976d2;
			box-shadow: 0 0 0 3px rgba(25, 118, 210, 0.1);
		}
		
		&:hover {
			border-color: #42a5f5;
		}
	}
}

.modern-textarea {
	::v-deep .el-textarea__inner {
		border: 2px solid #e3f2fd;
		border-radius: 8px;
		padding: 16px;
		font-size: 14px;
		transition: all 0.3s ease;
		
		&:focus {
			border-color: #1976d2;
			box-shadow: 0 0 0 3px rgba(25, 118, 210, 0.1);
		}
		
		&:hover {
			border-color: #42a5f5;
		}
	}
}

// 响应式设计
@media (max-width: 768px) {
	.personal {
		padding: 10px;
		
		.personal-container {
			.personal-form-card {
				padding: 20px;
				
				.personal-form {
					.form-section {
						.form-row {
							flex-direction: column;
							gap: 0;
						}
						
						.photo-section {
							.photo-container {
								.company-photo,
								.photo-uploader-icon {
									width: 100%;
									height: 120px;
								}
							}
						}
					}
				}
				
				.form-actions {
					flex-direction: column;
					align-items: center;
				}
			}
		}
	}
}

@media (max-width: 480px) {
	.personal {
		.personal-container {
			.personal-header {
				padding: 20px 15px;
				
				h2 {
					font-size: 24px;
				}
				
				p {
					font-size: 14px;
				}
			}
			
			.personal-form-card {
				padding: 15px;
				
				.personal-form {
					.form-section {
						.section-title {
							font-size: 16px;
						}
					}
				}
			}
		}
	}
}
</style>
