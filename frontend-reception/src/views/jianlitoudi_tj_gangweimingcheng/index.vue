<template>
	<div class="statistics-page">
		<div class="page-header">
			<div class="header-content">
				<h1 class="page-title">
					<i class="el-icon-data-analysis"></i>
					简历投递统计
				</h1>
				<p class="page-subtitle">按岗位名称统计简历投递情况，直观展示各岗位的受欢迎程度</p>
			</div>
		</div>
		
		<div class="statistics-container">
			<el-row :gutter="24">
				<el-col :md="24" :lg="12" :xl="12" class="chart-col">
					<div class="chart-card">
						<div class="card-header">
							<div class="header-icon">
								<i class="el-icon-pie-chart"></i>
							</div>
							<div class="header-content">
								<h3 class="card-title">岗位分布统计</h3>
								<p class="card-subtitle">饼图展示各岗位占比情况</p>
							</div>
						</div>
						<div class="chart-container">
							<div id="ref1" class="chart-area"></div>
						</div>
					</div>
				</el-col>
				
				<el-col :md="24" :lg="12" :xl="12" class="chart-col">
					<div class="chart-card">
						<div class="card-header">
							<div class="header-icon">
								<i class="el-icon-s-data"></i>
							</div>
							<div class="header-content">
								<h3 class="card-title">岗位数量统计</h3>
								<p class="card-subtitle">柱状图展示各岗位具体数量</p>
							</div>
						</div>
						<div class="chart-container">
							<div id="ref2" class="chart-area"></div>
						</div>
					</div>
				</el-col>
			</el-row>
		</div>
	</div>
</template>

<script>
	import * as echarts from "echarts";
	import Pagination from "@/layout/pagination/Pagination";
	import {Session} from "@/utils/storage";
	import {jianlitoudi_tj_gangweimingcheng} from "@/api/jianlitoudi/jianlitoudiApi";
export default {
	name: 'user',
	data() {
		return {
			loading: false, //是显示加载
			user:[],
		};
	},
	computed:{
		headers(){
			return {"token":Session.get("token")}
		}
	},
	watch: {
			'$route' (to, from) {
				// 路由发生变化页面刷新
				this.$router.go(0);
			}
		},
	components: {
		Pagination
	},
	created() {
		if (!Session.get('userInfo')) return false;
		this.userInfo = Session.get('userInfo');
		this.initChart();
	},
	methods: {
		initChart() {
			jianlitoudi_tj_gangweimingcheng().then(res=>{
				let data = res.data
				let value = []
				data.forEach(item=>{
					value.push({name:item.aa,value:item.bb})
				})
				let xData = []
				let yData = []
				data.forEach(item=>{
					xData.push(item.aa)
					yData.push(item.bb)
				})
				
				// 饼图配置
				let chart = echarts.init(document.getElementById("ref1"));
				const option = {
					title: {
						text: '岗位分布统计',
						left: 'center',
						top: 20,
						textStyle: {
							color: '#1976d2',
							fontSize: 16,
							fontWeight: 600
						}
					},
					tooltip: {
						trigger: 'item',
						backgroundColor: 'rgba(255, 255, 255, 0.95)',
						borderColor: '#e3f2fd',
						borderWidth: 1,
						textStyle: {
							color: '#333'
						},
						formatter: '{a} <br/>{b}: {c} ({d}%)'
					},
					legend: {
						orient: 'vertical',
						left: 'left',
						top: 'middle',
						textStyle: {
							color: '#1976d2',
							fontSize: 12
						}
					},
					series: [
						{
							name: '岗位名称',
							type: 'pie',
							radius: ['40%', '70%'],
							center: ['60%', '50%'],
							data: value,
							itemStyle: {
								borderRadius: 8,
								borderColor: '#fff',
								borderWidth: 2
							},
							label: {
								show: true,
								position: 'outside',
								formatter: '{b}\n{d}%',
								fontSize: 12,
								color: '#1976d2'
							},
							emphasis: {
								itemStyle: {
									shadowBlur: 20,
									shadowOffsetX: 0,
									shadowColor: 'rgba(25, 118, 210, 0.3)'
								}
							},
							color: ['#1976d2', '#42a5f5', '#64b5f6', '#90caf9', '#bbdefb', '#e3f2fd']
						}
					]
				};
				chart.setOption(option);
				window.addEventListener('resize', () => {
					chart.resize();
				});
				
				// 柱状图配置
				let chart2 = echarts.init(document.getElementById("ref2"));
				const option2 = {
					title: {
						text: '岗位数量统计',
						left: 'center',
						top: 20,
						textStyle: {
							color: '#1976d2',
							fontSize: 16,
							fontWeight: 600
						}
					},
					grid: {
						left: '8%',
						right: '8%',
						bottom: '15%',
						top: '20%',
						containLabel: true
					},
					tooltip: {
						trigger: 'axis',
						axisPointer: {
							type: 'shadow'
						},
						backgroundColor: 'rgba(255, 255, 255, 0.95)',
						borderColor: '#e3f2fd',
						borderWidth: 1,
						textStyle: {
							color: '#333'
						}
					},
					xAxis: {
						type: 'category',
						data: xData,
						axisLine: {
							lineStyle: {
								color: '#e3f2fd'
							}
						},
						axisLabel: {
							color: '#1976d2',
							fontSize: 12,
							rotate: 45
						}
					},
					yAxis: {
						type: 'value',
						axisLine: {
							lineStyle: {
								color: '#e3f2fd'
							}
						},
						axisLabel: {
							color: '#1976d2',
							fontSize: 12
						},
						splitLine: {
							lineStyle: {
								color: '#f0f8ff'
							}
						}
					},
					series: [
						{
							type: 'bar',
							data: yData,
							itemStyle: {
								color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
									{ offset: 0, color: '#1976d2' },
									{ offset: 1, color: '#42a5f5' }
								]),
								borderRadius: [4, 4, 0, 0]
							},
							emphasis: {
								itemStyle: {
									color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
										{ offset: 0, color: '#1565c0' },
										{ offset: 1, color: '#1976d2' }
									])
								}
							}
						}
					]
				};
				chart2.setOption(option2);
				window.addEventListener('resize', () => {
					chart2.resize();
				});
			})
		},
	},
};
</script>

<style scoped lang="scss">
.statistics-page {
	min-height: 100vh;
	background: linear-gradient(135deg, #f8fafc 0%, #e3f2fd 100%);
	padding: 20px;
	
	.page-header {
		background: linear-gradient(135deg, #1976d2 0%, #42a5f5 100%);
		border-radius: 16px;
		padding: 40px;
		margin-bottom: 30px;
		text-align: center;
		box-shadow: 0 8px 32px rgba(25, 118, 210, 0.2);
		
		.header-content {
			.page-title {
				font-size: 32px;
				font-weight: 700;
				color: white;
				margin: 0 0 15px 0;
				display: flex;
				align-items: center;
				justify-content: center;
				gap: 15px;
				
				i {
					font-size: 36px;
					opacity: 0.9;
				}
			}
			
			.page-subtitle {
				font-size: 16px;
				color: rgba(255, 255, 255, 0.9);
				margin: 0;
				line-height: 1.6;
			}
		}
	}
	
	.statistics-container {
		.chart-col {
			margin-bottom: 24px;
			
			.chart-card {
				background: white;
				border-radius: 16px;
				box-shadow: 0 8px 32px rgba(25, 118, 210, 0.1);
				border: 1px solid #e3f2fd;
				overflow: hidden;
				transition: all 0.3s ease;
				
				&:hover {
					transform: translateY(-4px);
					box-shadow: 0 16px 48px rgba(25, 118, 210, 0.15);
				}
				
				.card-header {
					background: linear-gradient(135deg, #f8fafc 0%, #e3f2fd 100%);
					padding: 24px;
					border-bottom: 1px solid #e3f2fd;
					display: flex;
					align-items: center;
					gap: 16px;
					
					.header-icon {
						width: 48px;
						height: 48px;
						background: linear-gradient(135deg, #1976d2 0%, #42a5f5 100%);
						border-radius: 12px;
						display: flex;
						align-items: center;
						justify-content: center;
						box-shadow: 0 4px 16px rgba(25, 118, 210, 0.2);
						
						i {
							font-size: 24px;
							color: white;
						}
					}
					
					.header-content {
						flex: 1;
						
						.card-title {
							font-size: 18px;
							font-weight: 600;
							color: #1976d2;
							margin: 0 0 5px 0;
						}
						
						.card-subtitle {
							font-size: 14px;
							color: #666;
							margin: 0;
							opacity: 0.8;
						}
					}
				}
				
				.chart-container {
					padding: 20px;
					
					.chart-area {
						width: 100%;
						height: 400px;
						border-radius: 8px;
						background: #fafbfc;
					}
				}
			}
		}
	}
}

// 响应式设计
@media (max-width: 768px) {
	.statistics-page {
		padding: 10px;
		
		.page-header {
			padding: 30px 20px;
			
			.header-content {
				.page-title {
					font-size: 24px;
					flex-direction: column;
					gap: 10px;
					
					i {
						font-size: 28px;
					}
				}
				
				.page-subtitle {
					font-size: 14px;
				}
			}
		}
		
		.statistics-container {
			.chart-col {
				.chart-card {
					.card-header {
						padding: 20px;
						flex-direction: column;
						text-align: center;
						gap: 12px;
						
						.header-content {
							text-align: center;
						}
					}
					
					.chart-container {
						padding: 15px;
						
						.chart-area {
							height: 300px;
						}
					}
				}
			}
		}
	}
}

@media (max-width: 480px) {
	.statistics-page {
		.page-header {
			padding: 20px 15px;
			
			.header-content {
				.page-title {
					font-size: 20px;
				}
				
				.page-subtitle {
					font-size: 13px;
				}
			}
		}
		
		.statistics-container {
			.chart-col {
				.chart-card {
					.chart-container {
						.chart-area {
							height: 250px;
						}
					}
				}
			}
		}
	}
}
</style>
