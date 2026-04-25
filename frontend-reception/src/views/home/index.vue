<template>
	<div class="home">
		<div class="welcome-section">
			<div class="welcome-card">
				<div class="welcome-header">
					<div class="welcome-icon">
						<i class="el-icon-s-platform"></i>
					</div>
					<div class="welcome-text">
						<h1>欢迎回来，{{ getUserInfos.username || '用户' }}</h1>
						<p>{{ currentTime }} · 祝您工作愉快</p>
					</div>
				</div>
			</div>
		</div>

		<div class="stats-section">
			<el-row :gutter="20">
				<el-col :xs="24" :sm="12" :md="6" :lg="6" :xl="6">
					<div class="stat-card">
						<div class="stat-icon">
							<i class="el-icon-user"></i>
						</div>
						<div class="stat-content">
							<div class="stat-number">1,234</div>
							<div class="stat-label">注册用户</div>
						</div>
					</div>
				</el-col>
				<el-col :xs="24" :sm="12" :md="6" :lg="6" :xl="6">
					<div class="stat-card">
						<div class="stat-icon">
							<i class="el-icon-office-building"></i>
						</div>
						<div class="stat-content">
							<div class="stat-number">567</div>
							<div class="stat-label">合作企业</div>
						</div>
					</div>
				</el-col>
				<el-col :xs="24" :sm="12" :md="6" :lg="6" :xl="6">
					<div class="stat-card">
						<div class="stat-icon">
							<i class="el-icon-document"></i>
						</div>
						<div class="stat-content">
							<div class="stat-number">2,890</div>
							<div class="stat-label">招聘职位</div>
						</div>
					</div>
				</el-col>
				<el-col :xs="24" :sm="12" :md="6" :lg="6" :xl="6">
					<div class="stat-card">
						<div class="stat-icon">
							<i class="el-icon-s-order"></i>
						</div>
						<div class="stat-content">
							<div class="stat-number">456</div>
							<div class="stat-label">成功匹配</div>
						</div>
					</div>
				</el-col>
			</el-row>
		</div>

		<div class="content-section">
			<el-row :gutter="20">
				<el-col :xs="24" :lg="16">
					<div class="main-content">
						<el-card class="feature-card" shadow="hover">
							<div class="card-header">
								<h3><i class="el-icon-star-on"></i> 系统特色功能</h3>
							</div>
							<div class="feature-grid">
								<div class="feature-item">
									<div class="feature-icon">
										<i class="el-icon-search"></i>
									</div>
									<div class="feature-text">
										<h4>智能职位匹配</h4>
										<p>基于AI算法的精准职位推荐，提高求职成功率</p>
									</div>
								</div>
								<div class="feature-item">
									<div class="feature-icon">
										<i class="el-icon-connection"></i>
									</div>
									<div class="feature-text">
										<h4>企业直连</h4>
										<p>企业与求职者直接沟通，减少中间环节</p>
									</div>
								</div>
								<div class="feature-item">
									<div class="feature-icon">
										<i class="el-icon-data-analysis"></i>
									</div>
									<div class="feature-text">
										<h4>数据分析</h4>
										<p>实时就业市场分析，掌握行业动态</p>
									</div>
								</div>
							</div>
						</el-card>
					</div>
				</el-col>
				
				<el-col :xs="24" :lg="8">
					<div class="side-content">
						<el-card class="quick-actions" shadow="hover">
							<div class="card-header">
								<h3><i class="el-icon-menu"></i> 快速操作</h3>
							</div>
							<div class="action-list">
								<div class="action-item" @click="goToJobs">
									<i class="el-icon-search"></i>
									<span>浏览职位</span>
									<i class="el-icon-arrow-right"></i>
								</div>
								<div class="action-item" @click="goToResume">
									<i class="el-icon-document"></i>
									<span>管理简历</span>
									<i class="el-icon-arrow-right"></i>
								</div>
								<div class="action-item" @click="goToApplications">
									<i class="el-icon-s-order"></i>
									<span>申请记录</span>
									<i class="el-icon-arrow-right"></i>
								</div>
								<div class="action-item" @click="goToProfile">
									<i class="el-icon-user"></i>
									<span>个人设置</span>
									<i class="el-icon-arrow-right"></i>
								</div>
							</div>
						</el-card>

						<el-card class="daily-tip" shadow="hover">
							<div class="card-header">
								<h3><i class="el-icon-lightbulb"></i> 今日小贴士</h3>
							</div>
							<div class="tip-content">
								<p>{{ dailyMessage.content || '简历是求职的敲门砖，保持简历的及时更新和真实性很重要。' }}</p>
							</div>
						</el-card>
					</div>
				</el-col>
			</el-row>
		</div>
	</div>
</template>

<script>
import * as echarts from 'echarts';
import Scroll from 'vue-seamless-scroll';
import { CountUp } from 'countup.js';
import { Session } from '@/utils/storage';
import { formatAxis, formatDate } from '@/utils/formatTime';
import { recommendList, chartsRightList, newsInfoList, dailyMessage } from './mock';
export default {
	name: 'home',
	components: { Scroll },
	data() {
		return {
			recommendList,
			userInfo: {},
			dailyMessage: {},
			charts: {
				theme: '',
				bgColor: '',
			},
			global: {
				homeChartOne: null,
				homeChartTwo: null,
				homeCharThree: null,
				dispose: [null, '', undefined],
			},
		};
	},
	created() {
		this.initUserInfo();
		this.initDailyMessage();
	},
	computed: {
		currentTime() {
			return formatAxis(new Date());
		},
		optionSingleHeight() {
			return {
				singleHeight: 28,
				limitMoveNum: 8,
				waitTime: 2000,
			};
		},
		getUserInfos() {
			return this.$store.state.userInfos.userInfos;
		},
	},
	methods: {
		// 随机语录
		initDailyMessage() {
			this.dailyMessage = dailyMessage[Math.floor(Math.random() * dailyMessage.length)];
		},
		// 初始化登录信息
		initUserInfo() {
			if (!Session.get('userInfo')) return false;
			this.userInfo = Session.get('userInfo');
			this.userInfo.time = formatDate(new Date(this.userInfo.time), 'YYYY-mm-dd HH:MM:SS');
		},
		// 消息通知当前项点击
		onNewsInfoListClick(v) {
			window.open(v.link);
		},
		// 快速操作导航
		goToJobs() {
			this.$router.push('/jobs');
		},
		goToResume() {
			this.$router.push('/resume');
		},
		goToApplications() {
			this.$router.push('/applications');
		},
		goToProfile() {
			this.$router.push('/profile');
		},
	},
	watch: {
		// 监听 vuex 数据变化
		'$store.state.themeConfig.themeConfig.isIsDark': {
			handler(isIsDark) {
				this.$nextTick(() => {
					this.charts.theme = isIsDark ? 'dark' : '';
					this.charts.bgColor = isIsDark ? 'transparent' : '';
					setTimeout(() => {
						//this.initHomeStock();
					}, 500);
					setTimeout(() => {
						//this.initHomeLaboratory();
					}, 700);
					setTimeout(() => {
						//this.initHomeOvertime();
					}, 1000);
				});
			},
			deep: true,
			immediate: true,
		},
	},
};
</script>

<style scoped lang="scss">
.home {
	padding: 20px;
	background: #f8f9fa;
	min-height: calc(100vh - 60px);
	
	.welcome-section {
		margin-bottom: 30px;
		
		.welcome-card {
			background: linear-gradient(135deg, #1976d2 0%, #42a5f5 100%);
			border-radius: 16px;
			padding: 30px;
			color: white;
			box-shadow: 0 8px 32px rgba(25, 118, 210, 0.15);
			
			.welcome-header {
				display: flex;
				align-items: center;
				gap: 20px;
				
				.welcome-icon {
					width: 60px;
					height: 60px;
					background: rgba(255, 255, 255, 0.2);
					border-radius: 16px;
					display: flex;
					align-items: center;
					justify-content: center;
					
					i {
						font-size: 30px;
						color: white;
					}
				}
				
				.welcome-text {
					h1 {
						font-size: 28px;
						font-weight: 600;
						margin: 0 0 8px 0;
					}
					
					p {
						font-size: 16px;
						margin: 0;
						opacity: 0.9;
					}
				}
			}
		}
	}
	
	.stats-section {
		margin-bottom: 30px;
		
		.stat-card {
			background: white;
			border-radius: 12px;
			padding: 24px;
			display: flex;
			align-items: center;
			gap: 16px;
			box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
			transition: all 0.3s ease;
			margin-bottom: 20px;
			
			&:hover {
				transform: translateY(-2px);
				box-shadow: 0 8px 30px rgba(0, 0, 0, 0.12);
			}
			
			.stat-icon {
				width: 50px;
				height: 50px;
				background: linear-gradient(135deg, #e3f2fd 0%, #bbdefb 100%);
				border-radius: 12px;
				display: flex;
				align-items: center;
				justify-content: center;
				
				i {
					font-size: 24px;
					color: #1976d2;
				}
			}
			
			.stat-content {
				flex: 1;
				
				.stat-number {
					font-size: 24px;
					font-weight: 700;
					color: #1976d2;
					margin-bottom: 4px;
				}
				
				.stat-label {
					font-size: 14px;
					color: #666;
				}
			}
		}
	}
	
	.content-section {
		.main-content {
			margin-bottom: 20px;
			
			.feature-card {
				border-radius: 16px;
				border: none;
				
				.card-header {
					border-bottom: 1px solid #e3f2fd;
					padding-bottom: 16px;
					margin-bottom: 24px;
					
					h3 {
						font-size: 20px;
						font-weight: 600;
						color: #1976d2;
						margin: 0;
						display: flex;
						align-items: center;
						gap: 8px;
						
						i {
							color: #ffc107;
						}
					}
				}
				
				.feature-grid {
					display: grid;
					grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
					gap: 20px;
					
					.feature-item {
						display: flex;
						align-items: flex-start;
						gap: 16px;
						padding: 20px;
						background: #f8f9fa;
						border-radius: 12px;
						transition: all 0.3s ease;
						
						&:hover {
							background: #e3f2fd;
							transform: translateY(-2px);
						}
						
						.feature-icon {
							width: 40px;
							height: 40px;
							background: #1976d2;
							border-radius: 10px;
							display: flex;
							align-items: center;
							justify-content: center;
							flex-shrink: 0;
							
							i {
								font-size: 20px;
								color: white;
							}
						}
						
						.feature-text {
							h4 {
								font-size: 16px;
								font-weight: 600;
								color: #1976d2;
								margin: 0 0 8px 0;
							}
							
							p {
								font-size: 14px;
								color: #666;
								margin: 0;
								line-height: 1.5;
							}
						}
					}
				}
			}
		}
		
		.side-content {
			.quick-actions, .daily-tip {
				border-radius: 16px;
				border: none;
				margin-bottom: 20px;
				
				.card-header {
					border-bottom: 1px solid #e3f2fd;
					padding-bottom: 16px;
					margin-bottom: 20px;
					
					h3 {
						font-size: 18px;
						font-weight: 600;
						color: #1976d2;
						margin: 0;
						display: flex;
						align-items: center;
						gap: 8px;
						
						i {
							color: #ffc107;
						}
					}
				}
			}
			
			.action-list {
				.action-item {
					display: flex;
					align-items: center;
					gap: 12px;
					padding: 16px;
					border-radius: 10px;
					cursor: pointer;
					transition: all 0.3s ease;
					margin-bottom: 8px;
					
					&:hover {
						background: #e3f2fd;
						transform: translateX(5px);
					}
					
					i:first-child {
						width: 20px;
						color: #1976d2;
					}
					
					span {
						flex: 1;
						font-size: 14px;
						color: #333;
					}
					
					i:last-child {
						color: #ccc;
						font-size: 12px;
					}
				}
			}
			
			.tip-content {
				p {
					font-size: 14px;
					color: #666;
					line-height: 1.6;
					margin: 0;
					font-style: italic;
				}
			}
		}
	}
}

// 响应式设计
@media (max-width: 768px) {
	.home {
		padding: 15px;
		
		.welcome-section .welcome-card {
			padding: 20px;
			
			.welcome-header {
				flex-direction: column;
				text-align: center;
				gap: 15px;
				
				.welcome-text h1 {
					font-size: 24px;
				}
			}
		}
		
		.stats-section .stat-card {
			padding: 20px;
			
			.stat-icon {
				width: 40px;
				height: 40px;
				
				i {
					font-size: 20px;
				}
			}
			
			.stat-content .stat-number {
				font-size: 20px;
			}
		}
		
		.content-section .feature-grid {
			grid-template-columns: 1fr;
		}
	}
}
</style>
