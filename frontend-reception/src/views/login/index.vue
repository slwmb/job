<template>
	<div class="login">
		<div class="background-pattern"></div>
		<div class="floating-shapes">
			<div class="shape shape-1"></div>
			<div class="shape shape-2"></div>
			<div class="shape shape-3"></div>
			<div class="shape shape-4"></div>
		</div>
		
		<div class="login-container">
			<div class="header-section">
				<div class="logo-area">
					<div class="logo-icon">
						<i class="el-icon-s-platform"></i>
					</div>
					<h1 class="main-title">{{ getThemeConfig.globalTitle }}</h1>
					<p class="subtitle">智能求职招聘管理平台</p>
				</div>
			</div>
			
			<div class="form-section">
				<div class="form-card">
					<div class="card-header">
						<h2>欢迎回来</h2>
						<p>请登录您的账户</p>
					</div>
					
					<el-form class="login-form" :model="ruleForm" :rules="rules" ref="ruleForm">
						<el-form-item prop="username">
							<div class="input-wrapper">
								<div class="input-icon">
									<i class="el-icon-user"></i>
								</div>
								<el-input type="text"
										:placeholder="$t('message.login.placeholder1')"
										v-model="ruleForm.username"
										clearable
										autocomplete="off"
										class="creative-input" >
								</el-input>
							</div>
						</el-form-item>
						
						<el-form-item prop="password">
							<div class="input-wrapper">
								<div class="input-icon">
									<i class="el-icon-lock"></i>
								</div>
								<el-input type="password"
										:placeholder="$t('message.login.placeholder2')"
										v-model="ruleForm.password"
										autocomplete="off"
										:show-password="true"
										class="creative-input" >
								</el-input>
							</div>
						</el-form-item>
						
						<el-form-item prop="code">
							<div class="verification-wrapper">
								<div class="input-wrapper">
									<div class="input-icon">
										<i class="el-icon-position"></i>
									</div>
									<el-input type="text"
											maxlength="4"
											:placeholder="$t('message.login.placeholder3')"
											v-model="ruleForm.code"
											clearable
											autocomplete="off"
											class="creative-input" >
									</el-input>
								</div>
								<div class="verification-code" @click="changeCode">
									<span>{{code}}</span>
								</div>
							</div>
						</el-form-item>
						
						<el-form-item prop="role" class="role-section">
							<div class="role-title">选择角色</div>
							<div class="role-options">
								<div class="role-option" 
									 :class="{ active: ruleForm.role === '管理员' }"
									 @click="ruleForm.role = '管理员'">
									<div class="role-icon">
										<i class="el-icon-s-custom"></i>
									</div>
									<span>管理员</span>
								</div>
								<div class="role-option" 
									 :class="{ active: ruleForm.role === '企业' }"
									 @click="ruleForm.role = '企业'">
									<div class="role-icon">
										<i class="el-icon-office-building"></i>
									</div>
									<span>企业</span>
								</div>
								<div class="role-option" 
									 :class="{ active: ruleForm.role === '用户' }"
									 @click="ruleForm.role = '用户'">
									<div class="role-icon">
										<i class="el-icon-user-solid"></i>
									</div>
									<span>用户</span>
								</div>
							</div>
						</el-form-item>
						
						<el-form-item class="submit-section">
							<el-button type="primary" 
									   class="login-btn" 
									   @click="submitForm('ruleForm')" 
									   :loading="submit.loading">
								<span class="btn-text">{{ $t('message.login.btnText') }}</span>
								<i class="el-icon-arrow-right"></i>
							</el-button>
						</el-form-item>
					</el-form>
				</div>
			</div>
		</div>
		
		<div class="illustration-section">
			<img src="./home-1.png" alt="扁平化插画" class="floating-illustration">
		</div>
		
		<div class="vue-particles">
			<vue-particles color="#e3f2fd" shapeType="star" linesColor="#e3f2fd" hoverMode="grab" clickMode="push" style="height: 100%"></vue-particles>
		</div>
	</div>
</template>
<script>
import { Session } from '@/utils/storage';
import { formatDate, formatAxis } from '@/utils/formatTime';
import { PrevLoading } from '@/utils/loading.js';
import { quotationsList } from './mock';
import { login } from '../../api/login/index.js'
export default {
	name: 'login',
	data() {
		return {
			quotationsList,
			quotations: {},
			isView: false,
			submit: {
				loading: false,
			},
			ruleForm: {
				username: '',
				password: '',
				code: '',
				role: '管理员'
			},
			time: {
				txt: '',
				fun: null,
			},
			rules: {
				username: [{ required: true, message: '请输入用户名', trigger: 'blur' }],
				password: [{ required: true, message: '请输入密码', trigger: 'blur' }],
				code: [{ required: true,trigger: 'blur',validator: this.codeValidator }],
				role:[{required:true,message:'请选择角色'}]
			},
			code:'',
		};
	},
	computed: {
		currentTime() {
			return formatAxis(new Date());
		},
		getThemeConfig() {
			return this.$store.state.themeConfig.themeConfig;
		},
	},
	created() {
		this.initCode();
	},
	mounted() {

	},
	methods: {
		codeValidator(rule,value,callback){
			let res
			if(!value) {
				res = rule.required ? new Error('请输入验证码信息') : undefined
			} else {
				const val = value.trim();
				if(val != this.code){
					res = new Error("验证码信息不正确")
				}
			}
			callback(res)
		},

		zhuce(){
				this.$router.push({name:'register'})
		},
		initCode(){
			let code = Math.floor(Math.random()*(9999-1000))+1000;
			this.code = code;
		},
		changeCode(){
			this.initCode();
		},
		submitForm(formName) {
			this.$refs[formName].validate(valid => {
				if (valid) {
					this.submit.loading = true;
					login(this.ruleForm).then(res=> {
							let defaultRoles = [];
							let defaultAuthBtnList = [];
							// admin 页面权限标识，对应路由 meta.roles
							let guanliyuanRoles = ['guanliyuan'];
							let qiyeRoles = ['qiye'];
let yonghuRoles = ['yonghu'];

							// admin 按钮权限标识
							let adminAuthBtnList = ['btn.add', 'btn.del', 'btn.edit', 'btn.link'];
							if (this.ruleForm.role === '管理员') {defaultRoles = guanliyuanRoles;defaultAuthBtnList = adminAuthBtnList;}
							if (this.ruleForm.role === '企业') {defaultRoles = qiyeRoles;defaultAuthBtnList = adminAuthBtnList;}
if (this.ruleForm.role === '用户') {defaultRoles = yonghuRoles;defaultAuthBtnList = adminAuthBtnList;}

							let user = res.data.user;
							localStorage.setItem("username",this.ruleForm.username);
							localStorage.setItem("cx", this.ruleForm.role);
							user = {...user,time: new Date().getTime(),
								roles: defaultRoles,
								authBtnList: defaultAuthBtnList}
							Session.set('token', res.data.token);
							Session.set('userInfo',user);
							this.$store.dispatch('userInfos/setUserInfos',user);
							PrevLoading.start();
							this.submit.loading = false;
							this.$router.push('/');
							setTimeout(() => {
								this.$message.success(`${this.currentTime}，${this.$t('message.login.signInText')}`);
							}, 300);
					}).catch(msg =>{
						this.submit.loading = false;
						this.$message({
							type: 'error',
							message: msg
						})
					})
				}
			})
		},
	},
	destroyed() {
		clearInterval(this.time.fun);
	},
};
</script>
<style scoped lang="scss">
	.login {
		min-height: 100vh;
		width: 100%;
		position: relative;
		background: linear-gradient(135deg, #e3f2fd 0%, #bbdefb 100%);
		display: flex;
		align-items: center;
		justify-content: center;
		overflow: hidden;
		
		.background-pattern {
			position: absolute;
			top: 0;
			left: 0;
			width: 100%;
			height: 100%;
			background-image: 
				radial-gradient(circle at 20% 80%, rgba(25, 118, 210, 0.1) 0%, transparent 50%),
				radial-gradient(circle at 80% 20%, rgba(66, 165, 245, 0.08) 0%, transparent 50%),
				radial-gradient(circle at 40% 40%, rgba(25, 118, 210, 0.06) 0%, transparent 50%);
		}
		
		.floating-shapes {
			position: absolute;
			top: 0;
			left: 0;
			width: 100%;
			height: 100%;
			pointer-events: none;
			
			.shape {
				position: absolute;
				border-radius: 50%;
				background: rgba(25, 118, 210, 0.08);
				animation: float 6s ease-in-out infinite;
				
				&.shape-1 {
					width: 60px;
					height: 60px;
					top: 15%;
					left: 15%;
					animation-delay: 0s;
				}
				
				&.shape-2 {
					width: 80px;
					height: 80px;
					top: 25%;
					right: 20%;
					animation-delay: 2s;
				}
				
				&.shape-3 {
					width: 40px;
					height: 40px;
					bottom: 25%;
					left: 25%;
					animation-delay: 4s;
				}
				
				&.shape-4 {
					width: 70px;
					height: 70px;
					bottom: 15%;
					right: 15%;
					animation-delay: 1s;
				}
			}
		}
		
		.login-container {
			position: relative;
			z-index: 2;
			width: 100%;
			max-width: 1000px;
			padding: 20px;
			display: flex;
			flex-direction: column;
			align-items: center;
		}
		
		.header-section {
			text-align: center;
			margin-bottom: 30px;
			
			.logo-area {
				.logo-icon {
					width: 60px;
					height: 60px;
					margin: 0 auto 15px;
					background: rgba(25, 118, 210, 0.15);
					border-radius: 16px;
					display: flex;
					align-items: center;
					justify-content: center;
					backdrop-filter: blur(10px);
					border: 1px solid rgba(25, 118, 210, 0.2);
					
					i {
						font-size: 30px;
						color: #1976d2;
					}
				}
				
				.main-title {
					font-size: 36px;
					font-weight: 700;
					color: #1976d2;
					margin: 0 0 10px 0;
					letter-spacing: 2px;
					text-shadow: 0 2px 4px rgba(25, 118, 210, 0.2);
				}
				
				.subtitle {
					font-size: 16px;
					color: #546e7a;
					margin: 0;
					font-weight: 400;
					letter-spacing: 1px;
				}
			}
		}
		
		.form-section {
			width: 100%;
			max-width: 450px;
			margin-bottom: 30px;
			
			.form-card {
				background: rgba(255, 255, 255, 0.95);
				backdrop-filter: blur(20px);
				border-radius: 20px;
				padding: 35px 30px;
				box-shadow: 0 15px 40px rgba(25, 118, 210, 0.1);
				border: 1px solid rgba(255, 255, 255, 0.3);
				
				.card-header {
					text-align: center;
					margin-bottom: 30px;
					
					h2 {
						font-size: 28px;
						font-weight: 600;
						color: #1976d2;
						margin: 0 0 8px 0;
					}
					
					p {
						font-size: 14px;
						color: #666;
						margin: 0;
						font-weight: 400;
					}
				}
				
				.login-form {
					.input-wrapper {
						position: relative;
						margin-bottom: 20px;
						
						.input-icon {
							position: absolute;
							left: 16px;
							top: 50%;
							transform: translateY(-50%);
							width: 20px;
							height: 20px;
							display: flex;
							align-items: center;
							justify-content: center;
							color: #1976d2;
							z-index: 2;
							pointer-events: none;
						}
						
						.creative-input {
							::v-deep .el-input__inner {
								height: 48px !important;
								border: 2px solid #e3f2fd !important;
								border-radius: 12px !important;
								padding-left: 60px !important;
								padding-right: 16px !important;
								font-size: 14px !important;
								background: #f8f9fa !important;
								transition: all 0.3s ease !important;
								
								&:focus {
									border-color: #1976d2 !important;
									background: white !important;
									box-shadow: 0 0 0 3px rgba(25, 118, 210, 0.1) !important;
								}
								
								&:hover {
									border-color: #42a5f5 !important;
									background: white !important;
								}
							}
						}
					}
					
					.verification-wrapper {
						display: flex;
						gap: 12px;
						align-items: flex-start;
						
						.input-wrapper {
							flex: 1;
							margin-bottom: 0;
						}
						
						.verification-code {
							width: 100px;
							height: 48px;
							background: linear-gradient(135deg, #1976d2, #42a5f5);
							border-radius: 12px;
							display: flex;
							align-items: center;
							justify-content: center;
							color: white;
							font-size: 18px;
							font-weight: 600;
							cursor: pointer;
							transition: all 0.3s ease;
							box-shadow: 0 4px 12px rgba(25, 118, 210, 0.2);
							flex-shrink: 0;
							
							&:hover {
								transform: translateY(-1px);
								box-shadow: 0 6px 20px rgba(25, 118, 210, 0.3);
							}
						}
					}
					
					.role-section {
						margin: 25px 0;
						
						.role-title {
							font-size: 14px;
							font-weight: 500;
							color: #333;
							margin-bottom: 15px;
							text-align: center;
						}
						
						.role-options {
							display: flex;
							gap: 10px;
							justify-content: center;
							
							.role-option {
								flex: 1;
								height: 70px;
								background: #f8f9fa;
								border: 2px solid #e3f2fd;
								border-radius: 12px;
								display: flex;
								flex-direction: column;
								align-items: center;
								justify-content: center;
								cursor: pointer;
								transition: all 0.3s ease;
								padding: 8px 4px;
								
								&:hover {
									border-color: #42a5f5;
									background: #e3f2fd;
									transform: translateY(-1px);
								}
								
								&.active {
									border-color: #1976d2;
									background: #1976d2;
									color: white;
									transform: translateY(-1px);
									box-shadow: 0 6px 20px rgba(25, 118, 210, 0.25);
								}
								
								.role-icon {
									font-size: 20px;
									margin-bottom: 8px;
									color: #1976d2;
								}
								
								span {
									font-size: 12px;
									font-weight: 500;
									line-height: 1.2;
								}
								
								&.active {
									.role-icon,
									span {
										color: white;
									}
								}
							}
						}
					}
					
					.submit-section {
						margin-top: 30px;
						
						.login-btn {
							width: 100%;
							height: 48px;
							border-radius: 12px;
							font-size: 16px;
							font-weight: 600;
							background: linear-gradient(135deg, #1976d2, #42a5f5);
							border: none;
							color: white;
							display: flex;
							align-items: center;
							justify-content: center;
							gap: 8px;
							transition: all 0.3s ease;
							box-shadow: 0 6px 20px rgba(25, 118, 210, 0.25);
							
							&:hover {
								transform: translateY(-2px);
								box-shadow: 0 10px 30px rgba(25, 118, 210, 0.35);
							}
							
							&:active {
								transform: translateY(0);
							}
							
							.btn-text {
								font-size: 16px;
							}
							
							i {
								font-size: 18px;
								transition: transform 0.3s ease;
							}
							
							&:hover i {
								transform: translateX(3px);
							}
						}
					}
				}
			}
		}
		
		.illustration-section {
			position: absolute;
			right: 8%;
			top: 50%;
			transform: translateY(-50%);
			z-index: 1;
			
			.floating-illustration {
				width: 280px;
				height: auto;
				filter: drop-shadow(0 15px 30px rgba(0, 0, 0, 0.15));
				opacity: 0.9;
				animation: float-illustration 8s ease-in-out infinite;
			}
		}
		
		.vue-particles {
			position: absolute;
			top: 0;
			left: 0;
			width: 100%;
			height: 100%;
			background: transparent;
		}
	}
	
	@keyframes float {
		0%, 100% {
			transform: translateY(0px) rotate(0deg);
		}
		50% {
			transform: translateY(-15px) rotate(180deg);
		}
	}
	
	@keyframes float-illustration {
		0%, 100% {
			transform: translateY(-50%) translateX(0px);
		}
		50% {
			transform: translateY(-50%) translateX(-8px);
		}
	}
	
	// 响应式设计
	@media (max-width: 1200px) {
		.login {
			.illustration-section {
				right: 5%;
				
				.floating-illustration {
					width: 240px;
				}
			}
		}
	}
	
	@media (max-width: 900px) {
		.login {
			.login-container {
				padding: 15px;
			}
			
			.header-section {
				margin-bottom: 25px;
				
				.logo-area {
					.main-title {
						font-size: 28px;
					}
					
					.subtitle {
						font-size: 14px;
					}
				}
			}
			
			.form-section {
				max-width: 100%;
				
				.form-card {
					padding: 30px 25px;
				}
			}
			
			.illustration-section {
				position: relative;
				right: auto;
				top: auto;
				transform: none;
				margin-top: 20px;
				text-align: center;
				
				.floating-illustration {
					width: 180px;
					animation: none;
					opacity: 0.8;
				}
			}
		}
	}
	
	@media (max-width: 600px) {
		.login {
			.form-section {
				.form-card {
					padding: 25px 20px;
					
					.card-header h2 {
						font-size: 24px;
					}
				}
				
				.role-options {
					flex-direction: column;
					
					.role-option {
						height: 60px;
					}
				}
				
				.verification-wrapper {
					flex-direction: column;
					gap: 10px;
					
					.verification-code {
						width: 100%;
						height: 48px;
					}
				}
			}
		}
	}
	
	// 覆盖Element UI的默认样式
	.login {
		.el-input--suffix .el-input__inner {
			padding-left: 60px !important;
			padding-right: 16px !important;
		}
		
		.el-input__inner {
			padding-left: 60px !important;
			padding-right: 16px !important;
		}
	}
	
	// 强制覆盖Element UI的默认样式
	.login {
		::v-deep .el-input--suffix .el-input__inner {
			padding-left: 60px !important;
			padding-right: 16px !important;
		}
		
		::v-deep .el-input__inner {
			padding-left: 60px !important;
			padding-right: 16px !important;
		}
		
		::v-deep .el-input .el-input__inner {
			padding-left: 60px !important;
			padding-right: 16px !important;
		}
	}
	
	// 全局强制覆盖
	body .login .el-input__inner {
		padding-left: 60px !important;
		padding-right: 16px !important;
	}
	
	body .login .el-input--suffix .el-input__inner {
		padding-left: 60px !important;
		padding-right: 16px !important;
	}
</style>
