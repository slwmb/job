<template>
	<div class="reset-password-page">
		<div class="page-container">
			<div class="page-header">
				<div class="header-icon">
					<i class="el-icon-key"></i>
				</div>
				<div class="header-content">
					<h1 class="page-title">密码重置</h1>
					<p class="page-subtitle">为了账户安全，请设置新的登录密码</p>
				</div>
			</div>
			
			<div class="form-card">
				<el-form label-width="120px" :model="editForm" :rules="rules" ref="editForm" class="password-form">
					<div class="form-section">
						<h3 class="section-title">密码验证</h3>
						<el-form-item label="原密码" prop="password">
							<div class="input-wrapper">
								<div class="input-icon">
									<i class="el-icon-lock"></i>
								</div>
								<el-input 
									size="medium" 
									v-model="editForm.password" 
									show-password 
									auto-complete="off" 
									placeholder="请输入当前使用的密码"
									class="modern-input"
								></el-input>
							</div>
						</el-form-item>
					</div>
					
					<div class="form-section">
						<h3 class="section-title">新密码设置</h3>
						<el-form-item label="新密码" prop="newPassword">
							<div class="input-wrapper">
								<div class="input-icon">
									<i class="el-icon-key"></i>
								</div>
								<el-input 
									size="medium" 
									v-model="editForm.newPassword" 
									show-password 
									auto-complete="off" 
									placeholder="请输入新的登录密码"
									class="modern-input"
								></el-input>
							</div>
						</el-form-item>
						
						<el-form-item label="确认密码" prop="newPassword2">
							<div class="input-wrapper">
								<div class="input-icon">
									<i class="el-icon-check"></i>
								</div>
								<el-input 
									size="medium" 
									v-model="editForm.newPassword2" 
									show-password 
									auto-complete="off" 
									placeholder="请再次输入新密码"
									class="modern-input"
								></el-input>
							</div>
						</el-form-item>
					</div>
					
					<div class="password-tips">
						<div class="tip-item">
							<i class="el-icon-info"></i>
							<span>密码长度建议8-20位，包含字母和数字</span>
						</div>
						<div class="tip-item">
							<i class="el-icon-warning"></i>
							<span>修改密码后需要重新登录，请妥善保管新密码</span>
						</div>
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
						确认修改
					</el-button>
					<el-button 
						size="medium" 
						class="cancel-btn" 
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
	import Pagination from "@/layout/pagination/Pagination";
	import {Session} from "@/utils/storage";
	import {qiyexinxiUpdatePassword} from "@/api/qiyexinxi/qiyexinxiApi";	
	import {yonghuxinxiUpdatePassword} from "@/api/yonghuxinxi/yonghuxinxiApi";	
	import {guanliyuanUpdatePassword} from "@/api/guanliyuan/guanliyuanApi";
	export default {
		name: 'user',
		data() {
			return {
				loading: false, //是显示加载
				title: '',
				editFormVisible: false, //控制编辑页面显示与隐藏
				editForm: {
				},
				user:[],
				// rules表单验证
				rules: {
					password: [
						{ required: true, message: '请输入原密码', trigger: 'blur' }
					],
					newPassword: [
						{ required: true, message: '请输入新密码', trigger: 'blur' },
						{ min: 6, message: '密码长度不能少于6位', trigger: 'blur' }
					],
					newPassword2: [
						{ required: true, message: '请确认新密码', trigger: 'blur' },
						{ validator: this.validatePassword, trigger: 'blur' }
					],
				},
				// 请求数据参数
				formInline: {
					page: 1,
					limit: 10,
				},
				listData: [],

				// 选中
				checkmenu: [],
				// 分页参数
				pageparm: {
					currentPage: 1,
					pageSize: 10,
					total: 0
				}
			};
		},
		methods: {
			// 密码确认验证
			validatePassword(rule, value, callback) {
				if (value === '') {
					callback(new Error('请再次输入密码'));
				} else if (value !== this.editForm.newPassword) {
					callback(new Error('两次输入密码不一致!'));
				} else {
					callback();
				}
			},
			
			// 重置表单
			resetForm() {
				this.$refs.editForm.resetFields();
			},
			
			// 编辑、增加页面保存方法
			submitForm: function (editData) {
				this.$refs[editData].validate(valid => {
					if (valid) {
						if (this.editForm.newPassword === this.editForm.newPassword2) {
							this.loading = true;
							this.userInfo = Session.get('userInfo');
							this.editForm.id = this.userInfo.id;
							
							if (this.userInfo.roles[0] == 'guanliyuan') {
								guanliyuanUpdatePassword(this.editForm).then(res => {
									this.loading = false;
									if (res.code == "0") {
										this.$message.success('修改成功，为了安全，系统将自动清空session，请您重新登陆')
										setTimeout(() => {
											Session.clear();
											// 使用 reload 时，不需要调用 resetRoute() 重置路由
											window.location.reload();
										}, 2000);
									}
								}).catch(err => {
									this.loading = false
									this.$message.error(err)
								})
							}
							else if (this.userInfo.roles[0] == 'qiye') {
								qiyexinxiUpdatePassword(this.editForm).then(res => {
									this.loading = false;
									if (res.code == "0") {
										this.$message.success('修改成功，为了安全，系统将自动清空session，请您重新登陆')
										setTimeout(() => {
											Session.clear();
											window.location.reload();
										}, 2000);
									}
								}).catch(err => {
									this.loading = false
									this.$message.error(err)
								})
							}else if (this.userInfo.roles[0] == 'yonghu') {
								yonghuxinxiUpdatePassword(this.editForm).then(res => {
									this.loading = false;
									if (res.code == "0") {
										this.$message.success('修改成功，为了安全，系统将自动清空session，请您重新登陆')
										setTimeout(() => {
											Session.clear();
											window.location.reload();
										}, 2000);
									}
								}).catch(err => {
									this.loading = false
									this.$message.error(err)
								})
							}
							
						}
						else {
							this.$message({
								type: 'error',
								message: '两次密码输入不一致'
							})
						}
					} else {
						return false
					}
				})
			},
		}
	};
</script>

<style scoped lang="scss">
.reset-password-page {
	min-height: 100vh;
	background: linear-gradient(135deg, #f8fafc 0%, #e3f2fd 100%);
	padding: 20px;
	display: flex;
	align-items: center;
	justify-content: center;
	
	.page-container {
		width: 100%;
		max-width: 600px;
		
		.page-header {
			text-align: center;
			margin-bottom: 30px;
			padding: 40px;
			background: linear-gradient(135deg, #1976d2 0%, #42a5f5 100%);
			border-radius: 20px;
			color: white;
			box-shadow: 0 12px 40px rgba(25, 118, 210, 0.25);
			
			.header-icon {
				width: 80px;
				height: 80px;
				background: rgba(255, 255, 255, 0.2);
				border-radius: 50%;
				display: flex;
				align-items: center;
				justify-content: center;
				margin: 0 auto 20px;
				backdrop-filter: blur(10px);
				
				i {
					font-size: 36px;
					color: white;
				}
			}
			
			.header-content {
				.page-title {
					font-size: 32px;
					font-weight: 700;
					margin: 0 0 15px 0;
					color: white;
				}
				
				.page-subtitle {
					font-size: 16px;
					margin: 0;
					opacity: 0.9;
					color: white;
					line-height: 1.6;
				}
			}
		}
		
		.form-card {
			background: white;
			border-radius: 20px;
			padding: 40px;
			box-shadow: 0 12px 40px rgba(25, 118, 210, 0.15);
			border: 1px solid #e3f2fd;
			
			.password-form {
				.form-section {
					margin-bottom: 30px;
					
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
					
					.input-wrapper {
						position: relative;
						
						.input-icon {
							position: absolute;
							left: 16px;
							top: 50%;
							transform: translateY(-50%);
							z-index: 10;
							width: 20px;
							height: 20px;
							display: flex;
							align-items: center;
							justify-content: center;
							
							i {
								font-size: 16px;
								color: #1976d2;
							}
						}
					}
				}
				
				.password-tips {
					background: #f8fafc;
					border: 1px solid #e3f2fd;
					border-radius: 12px;
					padding: 20px;
					margin: 30px 0;
					
					.tip-item {
						display: flex;
						align-items: center;
						gap: 10px;
						margin-bottom: 12px;
						
						&:last-child {
							margin-bottom: 0;
						}
						
						i {
							font-size: 16px;
							color: #1976d2;
							
							&.el-icon-warning {
								color: #ff9800;
							}
						}
						
						span {
							font-size: 14px;
							color: #666;
							line-height: 1.5;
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
					padding: 14px 36px;
					font-size: 16px;
					font-weight: 500;
					border-radius: 10px;
					transition: all 0.3s ease;
					
					&:hover {
						background: #1565c0;
						border-color: #1565c0;
						transform: translateY(-2px);
						box-shadow: 0 10px 30px rgba(25, 118, 210, 0.3);
					}
					
					i {
						margin-right: 8px;
					}
				}
				
				.cancel-btn {
					background: white;
					border-color: #e3f2fd;
					color: #1976d2;
					padding: 14px 36px;
					font-size: 16px;
					font-weight: 500;
					border-radius: 10px;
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
		border-radius: 12px;
		padding: 14px 16px 14px 48px;
		font-size: 14px;
		transition: all 0.3s ease;
		background: #fafbfc;
		
		&:focus {
			border-color: #1976d2;
			box-shadow: 0 0 0 3px rgba(25, 118, 210, 0.1);
			background: white;
		}
		
		&:hover {
			border-color: #42a5f5;
			background: white;
		}
	}
	
	::v-deep .el-input__suffix {
		right: 16px;
	}
}

// 响应式设计
@media (max-width: 768px) {
	.reset-password-page {
		padding: 15px;
		
		.page-container {
			.page-header {
				padding: 30px 20px;
				
				.header-icon {
					width: 60px;
					height: 60px;
					
					i {
						font-size: 28px;
					}
				}
				
				.header-content {
					.page-title {
						font-size: 24px;
					}
					
					.page-subtitle {
						font-size: 14px;
					}
				}
			}
			
			.form-card {
				padding: 30px 20px;
				
				.form-actions {
					flex-direction: column;
					align-items: center;
					
					.submit-btn,
					.cancel-btn {
						width: 100%;
						max-width: 300px;
					}
				}
			}
		}
	}
}

@media (max-width: 480px) {
	.reset-password-page {
		.page-container {
			.page-header {
				padding: 25px 15px;
				
				.header-content {
					.page-title {
						font-size: 20px;
					}
					
					.page-subtitle {
						font-size: 13px;
					}
				}
			}
			
			.form-card {
				padding: 25px 15px;
				
				.password-form {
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
