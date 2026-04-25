<template>
	<div class="detail-container">
		<el-card class="box-card">
			<div slot="header" class="clearfix">
				<span>用户偏好详情</span>
				<el-button style="float: right; padding: 3px 0" type="text" @click="goBack">返回</el-button>
			</div>
			
			<el-descriptions :column="2" border>
				<el-descriptions-item label="用户名">{{ detailData.yonghuming }}</el-descriptions-item>
				<el-descriptions-item label="岗位类别">{{ detailData.gangweileibie }}</el-descriptions-item>
				<el-descriptions-item label="期望最低薪资">{{ detailData.xinziMin }}</el-descriptions-item>
				<el-descriptions-item label="期望最高薪资">{{ detailData.xinziMax }}</el-descriptions-item>
				<el-descriptions-item label="期望工作地点">{{ detailData.gongzuodidian }}</el-descriptions-item>
				<el-descriptions-item label="经验要求">{{ detailData.jingyan }}</el-descriptions-item>
				<el-descriptions-item label="学历要求">{{ detailData.xueli }}</el-descriptions-item>
				<el-descriptions-item label="创建时间">{{ detailData.addtime | datePipe('yyyy-MM-dd hh:mm:ss') }}</el-descriptions-item>
			</el-descriptions>
		</el-card>
	</div>
</template>

<script>
import { yonghupianhaoDetail } from '@/api/yonghupianhao/yonghupianhaoApi';

export default {
	name: 'yonghupianhaodetail',
	data() {
		return {
			detailData: {},
			id: null
		};
	},
	created() {
		this.id = this.$route.params.id;
		if (this.id) {
			this.getDetail();
		}
	},
	methods: {
		getDetail() {
			yonghupianhaoDetail(this.id)
				.then(res => {
					if (res.code == '0') {
						this.detailData = res.data;
					} else {
						this.$message.error('获取详情失败');
					}
				})
				.catch(err => {
					console.log(err);
					this.$message.error('获取详情失败');
				});
		},
		goBack() {
			this.$router.go(-1);
		}
	}
};
</script>

<style scoped>
.detail-container {
	padding: 20px;
}

.box-card {
	margin-bottom: 20px;
}

.clearfix:before,
.clearfix:after {
	display: table;
	content: "";
}

.clearfix:after {
	clear: both;
}
</style> 