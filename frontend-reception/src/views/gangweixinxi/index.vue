<template>
	<div>
		<el-form :inline="true" :model="formInline" class="user-search">
			<el-form-item label=""><el-input size="small" v-model="formInline.gangweimingcheng" placeholder="输入岗位名称"></el-input></el-form-item>
			<el-form-item label=""><el-input size="small" v-model="formInline.gongzuodidian" placeholder="输入工作地点"></el-input></el-form-item>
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
			<el-form-item label="">
				<el-select size="small" v-model="formInline.jingyan" placeholder="选择经验要求" clearable>
					<el-option label="无经验" value="无经验"></el-option>
					<el-option label="1年以下" value="1年以下"></el-option>
					<el-option label="1-3年" value="1-3年"></el-option>
					<el-option label="3-5年" value="3-5年"></el-option>
					<el-option label="5-10年" value="5-10年"></el-option>
					<el-option label="10年以上" value="10年以上"></el-option>
				</el-select>
			</el-form-item>
			<el-form-item label="">
				<el-select size="small" v-model="formInline.xueli" placeholder="选择学历要求" clearable>
					<el-option label="不限" value="不限"></el-option>
					<el-option label="高中" value="高中"></el-option>
					<el-option label="中专" value="中专"></el-option>
					<el-option label="大专" value="大专"></el-option>
					<el-option label="本科" value="本科"></el-option>
					<el-option label="硕士" value="硕士"></el-option>
					<el-option label="博士" value="博士"></el-option>
				</el-select>
			</el-form-item>
			
			<el-form-item>
				<el-button size="small" type="warning" icon="el-icon-search" @click="search">搜索</el-button>
				<el-button size="small" type="primary" icon="el-icon-plus" @click="handleEdit()" v-if="userInfo.roles[0] == 'qiye'">添加</el-button>
				<el-button size="small" type="success" icon="el-icon-s-data" @click="daochu()" v-if="userInfo.roles[0] == 'guanliyuan'">导出</el-button>
				<el-button size="small" type="danger" icon="el-icon-delete" @click="handleDeleteList()" v-if="userInfo.roles[0] == 'guanliyuan'">批量删除</el-button>
				
			</el-form-item>
			<el-form-item>
				<el-upload class="upload-demo" style="float: left; padding-right: 10px;" action='http://localhost:9999/gangweixinxi/upload' :headers='headers' :show-file-list='false' :on-success='handleDaoruSuccess' :before-upload='beforeDaoruUpload' ><el-button size="small" type="info" icon="el-icon-sell" v-if="userInfo.roles[0] == 'guanliyuan'">导入</el-button></el-upload>
			</el-form-item>
		</el-form>
		
		<el-table size="small" :data="listData" highlight-current-row v-loading="loading" border element-loading-text="拼命加载中" @selection-change="handleSelectionChange">
			<el-table-column align="center" type="selection" width="60"></el-table-column>
			<el-table-column sortable prop="gangweimingcheng" label="岗位名称"></el-table-column>
			<el-table-column sortable prop="gongzuodidian" label="工作地点"></el-table-column>
			<el-table-column sortable prop="gongzuoshijian" label="工作时间"></el-table-column>
			<el-table-column sortable prop="xuqiurenshu" label="需求人数"></el-table-column>
			<el-table-column sortable prop="xinzi" label="薪资"></el-table-column>
			<el-table-column sortable prop="gangweileibie" label="岗位类别"></el-table-column>
			<el-table-column sortable prop="jingyan" label="经验要求"></el-table-column>
			<el-table-column sortable prop="xueli" label="学历要求"></el-table-column>
			<el-table-column align='center' prop='tupian' label='图片' width='120'><template slot-scope='scope'><el-image :src='scope.row.tupian' style='height:70px'  v-if="scope.row.tupian"/><img src="../../../static/images/guanli.jpg" style='height:70px' v-else/></template></el-table-column>
			<el-table-column sortable prop="qiyehao" label="企业号"></el-table-column>
			<el-table-column sortable prop="qiyemingcheng" label="企业名称"></el-table-column>
			<el-table-column sortable prop="fuzeren" label="负责人"></el-table-column>
			<el-table-column sortable prop="lianxidianhua" label="联系电话"></el-table-column>
			
			<el-table-column sortable prop="addtime" label="添加时间" width="160">
				<template slot-scope="scope">
					<div>{{scope.row.addtime|datePipe('yyyy-MM-dd hh:mm:ss')}}</div>
				</template>
			</el-table-column>
			
			<el-table-column align="center" label="操作" min-width="160">
				<template slot-scope="scope">
					
					<!--liangbuan-->
					<el-button size="mini" type="success" @click="handleEdit(scope.$index, scope.row)" v-if="userInfo.roles[0] == 'guanliyuan'  || userInfo.roles[0] == 'qiye'">编辑</el-button>
					<el-button size="mini" type="danger" @click="deleteGangweixinxi(scope.$index, scope.row)" v-if="userInfo.roles[0] == 'guanliyuan'  || userInfo.roles[0] == 'qiye'">删除</el-button>
					<el-button size='mini' type='primary' @click="handleDetail(scope.$index, scope.row)">详细</el-button>
					<!--zhixfuanniu-->
					
				</template>
			</el-table-column>
		</el-table>
		<Pagination v-bind:child-msg="pageparm" @callFather="callFather"></Pagination>
		
		<el-dialog :title="title" :visible.sync="editFormVisible" width="30%" @click="closeDialog">
			<el-form label-width="120px" :model="editForm" :rules="rules" ref="editForm">
				<el-form-item  label="岗位名称" prop="gangweimingcheng"><el-input size="small" v-model="editForm.gangweimingcheng" auto-complete="off" placeholder="请输入岗位名称" style='width:100%'></el-input></el-form-item>
		<el-form-item  label="工作地点" prop="gongzuodidian"><el-input size="small" v-model="editForm.gongzuodidian" auto-complete="off" placeholder="请输入工作地点" style='width:100%'></el-input></el-form-item>
		<el-form-item  label="工作时间" prop="gongzuoshijian"><el-input size="small" v-model="editForm.gongzuoshijian" auto-complete="off" placeholder="请输入工作时间" style='width:50%'></el-input></el-form-item>
		<el-form-item  label="需求人数" prop="xuqiurenshu"><el-input-number size="small" v-model="editForm.xuqiurenshu" auto-complete="off" placeholder="请输入需求人数" style='width:50%'></el-input-number></el-form-item>
		<el-form-item  label="薪资" prop="xinzi"><el-input-number size="small" v-model="editForm.xinzi" auto-complete="off" placeholder="请输入薪资" style='width:50%'></el-input-number></el-form-item>
		<el-form-item  label="岗位描述" prop="gangweimiaoshu"><el-input type="textarea" size="small" v-model="editForm.gangweimiaoshu" auto-complete="off" placeholder="请输入岗位描述" style='width:100%'></el-input></el-form-item>
		
		<!-- 新增字段 -->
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
		
		<el-form-item  label="岗位级别" prop="jibie">
			<el-select size="small" v-model="editForm.jibie" placeholder="请选择岗位级别" style='width:100%'>
				<el-option label="初级" value="初级"></el-option>
				<el-option label="中级" value="中级"></el-option>
				<el-option label="高级" value="高级"></el-option>
				<el-option label="专家" value="专家"></el-option>
				<el-option label="管理" value="管理"></el-option>
			</el-select>
		</el-form-item>
		
		<el-form-item  label="技能标签" prop="tags">
			<el-input size="small" v-model="editForm.tags" auto-complete="off" placeholder="请输入技能标签，多个标签用逗号分隔" style='width:100%'></el-input>
		</el-form-item>
		
		<el-form-item  label='图片' prop='tupian'><el-upload class='avatar-uploader' action='http://localhost:9999/files/upload' :headers='headers' :show-file-list='false' :on-success='handleTupianSuccess' :before-upload='beforeTupianUpload'><img v-if='editForm.tupian' :src='editForm.tupian' class='avatar'><i v-else class='el-icon-plus avatar-uploader-icon'></i></el-upload></el-form-item>
		<el-form-item  label="企业号" prop="qiyehao"><el-input size="small" v-model="editForm.qiyehao" auto-complete="off" placeholder="请输入企业号" style='width:50%' disabled></el-input></el-form-item>
		<el-form-item  label="企业名称" prop="qiyemingcheng"><el-input size="small" v-model="editForm.qiyemingcheng" auto-complete="off" placeholder="请输入企业名称" style='width:50%'></el-input></el-form-item>
		<el-form-item  label="负责人" prop="fuzeren"><el-input size="small" v-model="editForm.fuzeren" auto-complete="off" placeholder="请输入负责人" style='width:50%'></el-input></el-form-item>
		<el-form-item  label="联系电话" prop="lianxidianhua"><el-input size="small" v-model="editForm.lianxidianhua" auto-complete="off" placeholder="请输入联系电话" style='width:50%'></el-input></el-form-item>
		
				
			</el-form>
			<div slot="footer" class="dialog-footer">
				<el-button size="small" @click="closeDialog">取消</el-button>
				<el-button size="small" type="primary" :loading="loading" class="title" @click="submitForm('editForm')">保存</el-button>
			</div>
		</el-dialog>
			
			
			<!--xiangxidhk-->
			<!--zhixfudhk-->
	</div>
</template>

<script>
import Pagination from "@/layout/pagination/Pagination";
import { gangweixinxiList, gangweixinxiSave, gangweixinxiDelete,gangweixinxiEdit,gangweixinxiDeleteList } from '@/api/gangweixinxi/gangweixinxiApi';


import {Session} from "@/utils/storage";
import axios from 'axios';
export default {
	name: 'user',
	data() {
		return {
			loading: false, //是显示加载
			title: '',
			
			editFormVisible: false, //控制编辑页面显示与隐藏
			payVisible: false,
			tempdingdanxinxi: '',
			id: '',
			radio: '',
			//detaitFormVsisisble
			
			
			
			editForm: {
				gangweimingcheng: '',
				gongzuodidian: '',
				gongzuoshijian: '',
				xuqiurenshu: '',
				xinzi: '',
				gangweimiaoshu: '',
				gangweileibie: '',
				jingyan: '',
				xueli: '',
				jibie: '',
				tags: '',
				tupian: '',
				qiyehao: '',
				qiyemingcheng: '',
				fuzeren: '',
				lianxidianhua: ''
			},
			user:[],
			username:'',
			cx:'',
			
			rules: {
				gangweimingcheng: [{ required: true, message: '请输入岗位名称', trigger: 'blur' }],
				gongzuodidian: [{ required: true, message: '请输入工作地点', trigger: 'blur' }],
				gangweileibie: [{ required: true, message: '请选择岗位类别', trigger: 'change' }],
				jingyan: [{ required: true, message: '请选择经验要求', trigger: 'change' }],
				xueli: [{ required: true, message: '请选择学历要求', trigger: 'change' }],
				xuqiurenshu: [{ type: 'number', message: '需求人数必须为数字'}],
				xinzi: [{ required: true, message: '请输入薪资', trigger: 'blur' },
				{ type: 'number', message: '薪资必须为数字'}],
			},
			
			formInline: {
				page: 1,
				limit: 10,
				gangweimingcheng: '',
				gongzuodidian: '',
				gangweileibie: '',
				jingyan: '',
				xueli: ''
			},
			
			
			listData: [],
			gangweixinxis:[],
			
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
		this.username=localStorage.getItem("username");
		this.cx=localStorage.getItem("cx");
		if(this.userInfo.roles[0] == 'qiye'){this.formInline.qiyehao= this.username;}
		
		this.getdata(this.formInline)
		
	},
	methods: {
		
		//zxhifuff
		handleShenheList(){
				const gangweixinxis = this.gangweixinxis;
				if(gangweixinxis.length == 0){
					this.$message({
						type: 'error',
						message: '请至少选择一项'
					})
				}else {
					this.$confirm('确定要批量审核吗?', '信息', {
						confirmButtonText: '确定',
						cancelButtonText: '取消',
						type: 'warning'
					}).then(() => {
						gangweixinxis.forEach(item=> {
							let data = {...item, issh: 1}
							gangweixinxiEdit(data).then(res => {})
						})
						this.getdata(this.formInline)
						this.$message({
							type: 'success',
							message: '批量审核成功！'
						})
					}).catch(() => {
						this.$message({
							type: 'info',
							message: '已取消批量审核'
						})
					})
				}
			},
		getdata(parameter) {
			gangweixinxiList(parameter)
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
		
		// 分页插件事件
		callFather(parm) {
			this.formInline.page = parm.currentPage
			this.formInline.limit = parm.pageSize
			this.getdata(this.formInline)
		},
		
		// 搜索事件
		search() {
			this.formInline.page = 1
			this.getdata(this.formInline)
		},
		//显示编辑界面
		handleEdit(index, row) {
			this.editFormVisible = true
			if (row) {
				this.title = '修改岗位信息'
				this.editForm = Object.assign({}, row)
			} else {
				this.title = '添加岗位信息'
				this.editForm = {
					gangweimingcheng: '',
					gongzuodidian: '',
					gongzuoshijian: '',
					xuqiurenshu: '',
					xinzi: '',
					gangweimiaoshu: '',
					gangweileibie: '',
					jingyan: '',
					xueli: '',
					jibie: '',
					tags: '',
					tupian: '',
					qiyehao: this.username,
					qiyemingcheng: '',
					fuzeren: '',
					lianxidianhua: ''
				}
			}
		},
		daochu(){
			axios.get('/gangweixinxi/getExcel', {
				responseType: 'blob',
				headers: { token: Session.get("token"), 'Content-Type': 'application/x-download' }
			}).then((res) => {
				if (res.status === 200) {
					var a = document.createElement('a')
					var blob = new Blob([res.data], { type: 'application/vnd.ms-excel' })
					var href = window.URL.createObjectURL(blob)
					a.href = href
					a.download = '岗位信息.xlsx'
					document.body.appendChild(a)
					a.click() 
					document.body.removeChild(a) 
					window.URL.revokeObjectURL(href)
				}
			}).catch((err) => {
				console.log(err)
			})
		},
		handleDaoruSuccess(res, file) {
				if(res.code == "0") {
					this.$message({
						type: 'success',
						message: '导入成功!'
					})
					this.getdata(this.formInline);
				}
			},
		beforeDaoruUpload(file) {
			const isJPG = file.type === 'application/vnd.ms-excel';
			if (!isJPG) {
				this.$message.error('上传只能是 excel 格式!');
			}
			return isJPG;
		},
		//zixdonxgbianxhao2
		
		handleDetail(index, row) {const w = window.open("about:blank");w.location.href = 'http://localhost:8080/#/gangweixinxidetail/'+row.id;},
		//liangbuedit
		// 编辑、增加页面保存方法
		submitForm(editData) {
			
			this.$refs[editData].validate(valid => {
				if (valid) {
					if(this.editForm.id){
						gangweixinxiEdit(this.editForm).then(res => {
							this.editFormVisible = false
							
							this.loading = false
							if (res.code == '0') {
								this.getdata(this.formInline)
								this.$message({
									type: 'success',
									message: '岗位信息修改成功！'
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
						gangweixinxiSave(this.editForm).then(res => {
							this.editFormVisible = false
							this.loading = false
							if (res.code == '0') {
								
								this.getdata(this.formInline)
								this.$message({
									type: 'success',
									message: '岗位信息添加成功！'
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
		// 删除公司
		deleteGangweixinxi(index, row) {
			this.$confirm('确定要删除吗?', '信息', {
				confirmButtonText: '确定',
				cancelButtonText: '取消',
				type: 'warning'
			}).then(() => {
				gangweixinxiDelete(row.id).then(res => {
					if (res.code == '0') {
						this.$message({
								type: 'success',
							message: '岗位信息已删除!'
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
			this.gangweixinxis = val;
		},
		handleDeleteList(){
			const gangweixinxis = this.gangweixinxis;
			if(gangweixinxis.length == 0){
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
					gangweixinxiDeleteList(gangweixinxis).then(res => {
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
		//xuaxnzeshxifou
		
		
		
		handleTupianSuccess(res, file) {
				if(res.code == "0") {
					this.editForm.tupian = "/files/download/"+res.data.id
				}
			},
			beforeTupianUpload(file) {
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
				
		//youscwexnjiaxn
		// 关闭编辑、增加弹出框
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
