<template>
	<div>
		<el-form :inline="true" :model="formInline" class="user-search">
			<el-form-item label=""><el-input size="small" v-model="formInline.yonghuming" placeholder="输入用户名"></el-input></el-form-item>
			<el-form-item label="">
				<el-select size="small" v-model="formInline.gangweileibie" placeholder="选择岗位类别" clearable>
					<el-option label="技术类" value="技术类"></el-option>
					<el-option label="管理类" value="管理类"></el-option>
					<el-option label="销售类" value="销售类"></el-option>
					<el-option label="服务类" value="服务类"></el-option>
					<el-option label="行政类" value="行政类"></el-option>
					<el-option label="财务类" value="财务类"></el-option>
					<el-option label="其他" value="其他"></el-option>
				</el-select>
			</el-form-item>
			
			<el-form-item>
				<el-button size="small" type="warning" icon="el-icon-search" @click="search">搜索</el-button>
				<el-button size="small" type="success" icon="el-icon-s-data" @click="daochu()" v-if="userInfo.roles[0] == 'guanliyuan'">导出</el-button>
				<el-button size="small" type="danger" icon="el-icon-delete" @click="handleDeleteList()" v-if="userInfo.roles[0] == 'guanliyuan'">批量删除</el-button>
			</el-form-item>
		</el-form>
		
		<el-table size="small" :data="listData" highlight-current-row v-loading="loading" border element-loading-text="拼命加载中" @selection-change="handleSelectionChange">
			<el-table-column align="center" type="selection" width="60"></el-table-column>
			<el-table-column sortable prop="yonghuming" label="用户名"></el-table-column>
			<el-table-column sortable prop="gangweileibie" label="岗位类别"></el-table-column>
			<el-table-column sortable prop="xinziMin" label="期望最低薪资"></el-table-column>
			<el-table-column sortable prop="xinziMax" label="期望最高薪资"></el-table-column>
			<el-table-column sortable prop="gongzuodidian" label="期望工作地点"></el-table-column>
			<el-table-column sortable prop="jingyan" label="经验要求"></el-table-column>
			<el-table-column sortable prop="xueli" label="学历要求"></el-table-column>
			
			<el-table-column sortable prop="addtime" label="创建时间" width="160">
				<template slot-scope="scope">
					<div>{{scope.row.addtime|datePipe('yyyy-MM-dd hh:mm:ss')}}</div>
				</template>
			</el-table-column>
			
			<el-table-column align="center" label="操作" min-width="160">
				<template slot-scope="scope">
					<el-button size="mini" type="success" @click="handleEdit(scope.$index, scope.row)" v-if="userInfo.roles[0] == 'guanliyuan'">编辑</el-button>
					<el-button size="mini" type="danger" @click="deleteYonghupianhao(scope.$index, scope.row)" v-if="userInfo.roles[0] == 'guanliyuan'">删除</el-button>
					<el-button size='mini' type='primary' @click="handleDetail(scope.$index, scope.row)">详细</el-button>
				</template>
			</el-table-column>
		</el-table>
		<Pagination v-bind:child-msg="pageparm" @callFather="callFather"></Pagination>
		
		<el-dialog :title="title" :visible.sync="editFormVisible" width="30%" @click="closeDialog">
			<el-form label-width="120px" :model="editForm" :rules="rules" ref="editForm">
				<el-form-item  label="用户名" prop="yonghuming"><el-input size="small" v-model="editForm.yonghuming" auto-complete="off" placeholder="请输入用户名" style='width:100%'></el-input></el-form-item>
				<el-form-item  label="岗位类别" prop="gangweileibie">
					<el-select size="small" v-model="editForm.gangweileibie" placeholder="请选择岗位类别" style='width:100%'>
						<el-option label="技术类" value="技术类"></el-option>
						<el-option label="管理类" value="管理类"></el-option>
						<el-option label="销售类" value="销售类"></el-option>
						<el-option label="服务类" value="服务类"></el-option>
						<el-option label="行政类" value="行政类"></el-option>
						<el-option label="财务类" value="财务类"></el-option>
						<el-option label="其他" value="其他"></el-option>
					</el-select>
				</el-form-item>
				<el-form-item  label="期望最低薪资" prop="xinziMin"><el-input-number size="small" v-model="editForm.xinziMin" auto-complete="off" placeholder="请输入期望最低薪资" style='width:100%'></el-input-number></el-form-item>
				<el-form-item  label="期望最高薪资" prop="xinziMax"><el-input-number size="small" v-model="editForm.xinziMax" auto-complete="off" placeholder="请输入期望最高薪资" style='width:100%'></el-input-number></el-form-item>
				<el-form-item  label="期望工作地点" prop="gongzuodidian"><el-input size="small" v-model="editForm.gongzuodidian" auto-complete="off" placeholder="请输入期望工作地点" style='width:100%'></el-input></el-form-item>
				<el-form-item  label="经验要求" prop="jingyan">
					<el-select size="small" v-model="editForm.jingyan" placeholder="请选择经验要求" style='width:100%'>
						<el-option label="无经验" value="无经验"></el-option>
						<el-option label="1年以下" value="1年以下"></el-option>
						<el-option label="1-3年" value="1-3年"></el-option>
						<el-option label="3-5年" value="3-5年"></el-option>
						<el-option label="5-10年" value="5-10年"></el-option>
						<el-option label="10年以上" value="10年以上"></el-option>
					</el-select>
				</el-form-item>
				<el-form-item  label="学历要求" prop="xueli">
					<el-select size="small" v-model="editForm.xueli" placeholder="请选择学历要求" style='width:100%'>
						<el-option label="不限" value="不限"></el-option>
						<el-option label="高中" value="高中"></el-option>
						<el-option label="中专" value="中专"></el-option>
						<el-option label="大专" value="大专"></el-option>
						<el-option label="本科" value="本科"></el-option>
						<el-option label="硕士" value="硕士"></el-option>
						<el-option label="博士" value="博士"></el-option>
					</el-select>
				</el-form-item>
			</el-form>
			<div slot="footer" class="dialog-footer">
				<el-button size="small" @click="closeDialog">取消</el-button>
				<el-button size="small" type="primary" :loading="loading" class="title" @click="submitForm('editForm')">保存</el-button>
			</div>
		</el-dialog>
	</div>
</template>

<script>
import Pagination from "@/layout/pagination/Pagination";
import { yonghupianhaoList, yonghupianhaoSave, yonghupianhaoDelete, yonghupianhaoEdit, yonghupianhaoDeleteList } from '@/api/yonghupianhao/yonghupianhaoApi';

import {Session} from "@/utils/storage";
export default {
	name: 'yonghupianhao',
	data() {
		return {
			loading: false,
			title: '',
			editFormVisible: false,
			editForm: {
				yonghuming: '',
				gangweileibie: '',
				xinziMin: '',
				xinziMax: '',
				gongzuodidian: '',
				jingyan: '',
				xueli: ''
			},
			rules: {
				yonghuming: [{ required: true, message: '请输入用户名', trigger: 'blur' }],
				gangweileibie: [{ required: true, message: '请选择岗位类别', trigger: 'change' }],
				xinziMin: [{ required: true, message: '请输入期望最低薪资', trigger: 'blur' }],
				xinziMax: [{ required: true, message: '请输入期望最高薪资', trigger: 'blur' }],
				gongzuodidian: [{ required: true, message: '请输入期望工作地点', trigger: 'blur' }],
				jingyan: [{ required: true, message: '请选择经验要求', trigger: 'change' }],
				xueli: [{ required: true, message: '请选择学历要求', trigger: 'change' }]
			},
			formInline: {
				page: 1,
				limit: 10,
				yonghuming: '',
				gangweileibie: ''
			},
			listData: [],
			yonghupianhaos: [],
			checkmenu: [],
			pageparm: {
				currentPage: 1,
				pageSize: 10,
				total: 0
			}
		};
	},
	computed:{
		headers(){
			return {"token":Session.get("token")}
		}
	},
	watch: {
		'$route' (to, from) {
			this.$router.go(0);
		}
	},
	components: {
		Pagination
	},
	created() {
		if (!Session.get('userInfo')) return false;
		this.userInfo = Session.get('userInfo');
		this.getdata(this.formInline)
	},
	methods: {
		getdata(parameter) {
			yonghupianhaoList(parameter)
				.then(res => {
					this.loading = false
					if (res.success == false) {
						this.$message({
							type: 'info',
							message: res.msg
						})
					} else {
						this.listData = res.data.list
						this.pageparm.currentPage = res.data.current
						this.pageparm.pageSize = res.data.currentNum
						this.pageparm.total = res.data.total
					}
				})
				.catch(err => {
					this.loading = false
					console.log(err)
				})
		},
		search() {
			this.formInline.page = 1
			this.getdata(this.formInline)
		},
		callFather(parm) {
			this.formInline.page = parm.currentPage
			this.formInline.limit = parm.pageSize
			this.getdata(this.formInline)
		},
		handleEdit(index, row) {
			this.editFormVisible = true
			if (row) {
				this.title = '修改用户偏好'
				this.editForm = Object.assign({}, row)
			} else {
				this.title = '添加用户偏好'
				this.editForm = {
					yonghuming: '',
					gangweileibie: '',
					xinziMin: '',
					xinziMax: '',
					gongzuodidian: '',
					jingyan: '',
					xueli: ''
				}
			}
		},
		submitForm(editData) {
			this.$refs[editData].validate(valid => {
				if (valid) {
					if(this.editForm.id){
						yonghupianhaoEdit(this.editForm).then(res => {
							this.editFormVisible = false
							this.loading = false
							if (res.code == '0') {
								this.getdata(this.formInline)
								this.$message({
									type: 'success',
									message: '用户偏好修改成功！'
								})
							} else {
								this.$message({
									type: 'info',
									message: res.msg
								})
							}
						}).catch(err => {
							this.editFormVisible = false
							this.loading = false
							this.getdata(this.formInline)
							if(err){
								this.$message.error(err)
							}else {
								this.$message.error('操作失败，请稍后再试！')
							}
						})
					}else {
						yonghupianhaoSave(this.editForm).then(res => {
							this.editFormVisible = false
							this.loading = false
							if (res.code == '0') {
								this.getdata(this.formInline)
								this.$message({
									type: 'success',
									message: '用户偏好添加成功！'
								})
							} else {
								this.$message({
									type: 'info',
									message: res.msg
								})
							}
						}).catch(err => {
							this.editFormVisible = false
							this.loading = false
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
		deleteYonghupianhao(index, row) {
			this.$confirm('确定要删除吗?', '信息', {
				confirmButtonText: '确定',
				cancelButtonText: '取消',
				type: 'warning'
			}).then(() => {
				yonghupianhaoDelete(row.id).then(res => {
					if (res.code == '0') {
						this.$message({
							type: 'success',
							message: '用户偏好已删除!'
						})
						this.getdata(this.formInline)
					} else {
						this.$message({
							type: 'info',
							message: res.msg
						})
					}
				}).catch(err => {
					this.loading = false
					this.$message.error('操作失败，请稍后再试')
				})
			}).catch(() => {
				this.$message({
					type: 'info',
					message: '已取消删除'
				})
			})
		},
		handleSelectionChange(val){
			this.yonghupianhaos = val;
		},
		handleDeleteList(){
			const yonghupianhaos = this.yonghupianhaos;
			if(yonghupianhaos.length == 0){
				this.$message({
					type: 'error',
					message: '请至少选择一项进行删除'
				})
			}else {
				this.$confirm('确定要批量删除吗?', '信息', {
					confirmButtonText: '确定',
					cancelButtonText: '取消',
					type: 'warning'
				}).then(() => {
					yonghupianhaoDeleteList(yonghupianhaos).then(res => {
						if (res.code == '0') {
							this.$message({
								type: 'success',
								message: '批量删除成功!'
							})
							this.getdata(this.formInline)
						} else {
							this.$message({
								type: 'info',
								message: res.msg
							})
						}
					}).catch(err => {
						this.loading = false
						this.$message.error('操作失败，请稍后再试')
					})
				}).catch(() => {
					this.$message({
						type: 'info',
						message: '已取消删除'
					})
				})
			}
		},
		handleDetail(index, row) {
			const w = window.open("about:blank");
			w.location.href = 'http://localhost:8080/#/yonghupianhaodetail/'+row.id;
		},
		daochu(){
			// 使用正确的API接口导出Excel
			window.open('http://localhost:9999/yonghupianhao/getExcel', '_blank');
		},
		closeDialog() {
			this.getdata(this.formInline)
			this.editFormVisible = false
		}
	},
};
</script>

<style scoped lang="scss">
	@import './index.scss';
</style> 