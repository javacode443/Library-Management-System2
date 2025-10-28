<template>
	<div>
		<el-dialog v-model="formVisible" :title="formTitle" width="80%" destroy-on-close :fullscreen='false'>
			<el-form class="formModel_form" ref="formRef" :model="form" label-width="$template2.back.add.form.base.labelWidth" :rules="rules">
				<el-row>
					<el-col :span="24">
						<el-form-item label="借阅编号" prop="jieyuebianhao">
							<el-input class="list_inp" v-model="form.jieyuebianhao" :readonly="true" placeholder="借阅编号" />
						</el-form-item>
					</el-col>
					<el-col :span="24">
						<el-form-item label="图书编号" prop="tushubianhao">
							<el-input class="list_inp" v-model="form.tushubianhao" placeholder="图书编号"
								 type="text" 								:readonly="!isAdd||disabledForm.tushubianhao?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="24">
						<el-form-item label="图书名称" prop="tushumingcheng">
							<el-input class="list_inp" v-model="form.tushumingcheng" placeholder="图书名称"
								 type="text" 								:readonly="!isAdd||disabledForm.tushumingcheng?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="24">
						<el-form-item label="作者" prop="zuozhe">
							<el-input class="list_inp" v-model="form.zuozhe" placeholder="作者"
								 type="text" 								:readonly="!isAdd||disabledForm.zuozhe?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="24">
						<el-form-item label="出版社" prop="chubanshe">
							<el-input class="list_inp" v-model="form.chubanshe" placeholder="出版社"
								 type="text" 								:readonly="!isAdd||disabledForm.chubanshe?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="24">
						<el-form-item label="借阅时间" prop="jieyueshijian">
							<el-date-picker
								class="list_date"
								v-model="form.jieyueshijian"
								format="YYYY-MM-DD HH:mm:ss"
								value-format="YYYY-MM-DD HH:mm:ss"
								type="datetime"
								:readonly="!isAdd||disabledForm.jieyueshijian?true:false"
								placeholder="请选择借阅时间" />
						</el-form-item>
					</el-col>
					<el-col :span="24">
						<el-form-item label="借阅状态" prop="jieyuezhuangtai">
							<el-select
								class="list_sel"
								:disabled="!isAdd||disabledForm.jieyuezhuangtai?true:false"
								v-model="form.jieyuezhuangtai" 
								placeholder="请选择借阅状态"
								>
								<el-option v-for="(item,index) in jieyuezhuangtaiLists" :label="item"
									:value="item"
									>
								</el-option>
							</el-select>
						</el-form-item>
					</el-col>
					<el-col :span="24">
						<el-form-item label="读者账号" prop="duzhezhanghao">
							<el-input class="list_inp" v-model="form.duzhezhanghao" placeholder="读者账号"
								 type="text" 								:readonly="!isAdd||disabledForm.duzhezhanghao?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="24">
						<el-form-item label="读者姓名" prop="duzhexingming">
							<el-input class="list_inp" v-model="form.duzhexingming" placeholder="读者姓名"
								 type="text" 								:readonly="!isAdd||disabledForm.duzhexingming?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="24">
						<el-form-item label="手机号码" prop="shoujihaoma">
							<el-input class="list_inp" v-model="form.shoujihaoma" placeholder="手机号码"
								 type="text" 								:readonly="!isAdd||disabledForm.shoujihaoma?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="24">
						<el-form-item label="图书管理员账号" prop="tushuguanliyuanzhanghao">
							<el-input class="list_inp" v-model="form.tushuguanliyuanzhanghao" placeholder="图书管理员账号"
								 type="text" 								:readonly="!isAdd||disabledForm.tushuguanliyuanzhanghao?true:false" />
						</el-form-item>
					</el-col>

				</el-row>
			</el-form>
			<template #footer v-if="isAdd||type=='logistics'||type=='reply'">
				<span class="formModel_btn_box">
					<el-button class="formModel_cancel" @click="closeClick">取消</el-button>
					<el-button class="formModel_confirm" type="primary" @click="save"
						>
						提交
					</el-button>
				</span>
			</template>
		</el-dialog>
	</div>
</template>
<script setup>
	import {
		reactive,
		ref,
		getCurrentInstance,
		nextTick,
		computed,
		defineEmits
	} from 'vue'
	const context = getCurrentInstance()?.appContext.config.globalProperties;	
	const emit = defineEmits(['formModelChange'])
	//基础信息
	const tableName = 'tushujieyue'
	const formName = '图书借阅'
	//基础信息
	//form表单
	const form = ref({})
	const disabledForm = ref({
		jieyuebianhao : false,
		tushubianhao : false,
		tushumingcheng : false,
		zuozhe : false,
		chubanshe : false,
		jieyueshijian : false,
		jieyuezhuangtai : false,
		duzhezhanghao : false,
		duzhexingming : false,
		shoujihaoma : false,
		sfsh : false,
		shhf : false,
		tushuguanliyuanzhanghao : false,
	})
	const formVisible = ref(false)
	const isAdd = ref(false)
	const formTitle = ref('')
	//表单验证
	//匹配整数
	const validateIntNumber = (rule, value, callback) => {
		if (!value) {
			callback();
		} else if (!context?.$toolUtil.isIntNumer(value)) {
			callback(new Error("请输入整数"));
		} else {
			callback();
		}
	}
	//匹配数字
	const validateNumber = (rule, value, callback) => {
		if(!value){
			callback();
		} else if (!context?.$toolUtil.isNumber(value)) {
			callback(new Error("请输入数字"));
		} else {
			callback();
		}
	}
	//匹配手机号码
	const validateMobile = (rule, value, callback) => {
		if(!value){
			callback();
		} else if (!context?.$toolUtil.isMobile(value)) {
			callback(new Error("请输入正确的手机号码"));
		} else {
			callback();
		}
	}
	//匹配电话号码
	const validatePhone = (rule, value, callback) => {
		if(!value){
			callback();
		} else if (!context?.$toolUtil.isPhone(value)) {
			callback(new Error("请输入正确的电话号码"));
		} else {
			callback();
		}
	}
	//匹配邮箱
	const validateEmail = (rule, value, callback) => {
		if(!value){
			callback();
		} else if (!context?.$toolUtil.isEmail(value)) {
			callback(new Error("请输入正确的邮箱地址"));
		} else {
			callback();
		}
	}
	//匹配身份证
	const validateIdCard = (rule, value, callback) => {
		if(!value){
			callback();
		} else if (!context?.$toolUtil.checkIdCard(value)) {
			callback(new Error("请输入正确的身份证号码"));
		} else {
			callback();
		}
	}
	//匹配网站地址
	const validateUrl = (rule, value, callback) => {
		if(!value){
			callback();
		} else if (!context?.$toolUtil.isURL(value)) {
			callback(new Error("请输入正确的URL地址"));
		} else {
			callback();
		}
	}
	const rules = ref({
		jieyuebianhao: [
		],
		tushubianhao: [
			{required: true,message: '请输入',trigger: 'blur'}, 
		],
		tushumingcheng: [
		],
		zuozhe: [
		],
		chubanshe: [
		],
		jieyueshijian: [
		],
		jieyuezhuangtai: [
		],
		duzhezhanghao: [
		],
		duzhexingming: [
		],
		shoujihaoma: [
		],
		sfsh: [
		],
		shhf: [
		],
		tushuguanliyuanzhanghao: [
		],
	})
	//表单验证
	
	const formRef = ref(null)
	const id = ref(0)
	const type = ref('')
	//借阅状态列表
	const jieyuezhuangtaiLists = ref([])
	//methods

	//获取唯一标识
	const getUUID =()=> {
      return new Date().getTime();
    }
	//重置
	const resetForm = () => {
		form.value = {
			jieyuebianhao: getUUID(),
			tushubianhao: '',
			tushumingcheng: '',
			zuozhe: '',
			chubanshe: '',
			jieyueshijian: '',
			jieyuezhuangtai: '未归还',
			duzhezhanghao: '',
			duzhexingming: '',
			shoujihaoma: '',
			sfsh: '待审核',
			shhf: '',
			tushuguanliyuanzhanghao: '',
		}
	}
	//获取info
	const getInfo = ()=>{
		context?.$http({
			url: `${tableName}/info/${id.value}`,
			method: 'get'
		}).then(res => {
			let reg=new RegExp('../../../file','g')
			form.value = res.data.data
			formVisible.value = true
		})
	}
	const crossRow = ref('')
	const crossTable = ref('')
	const crossTips = ref('')
	const crossColumnName = ref('')
	const crossColumnValue = ref('')
	//初始化
	const init=(formId=null,formType='add',formNames='',row=null,table=null,statusColumnName=null,tips=null,statusColumnValue=null)=>{
		resetForm()
			form.value.jieyueshijian = context?.$toolUtil.getCurDateTime()
		if(formId){
			id.value = formId
			type.value = formType
		}
		if(formType == 'add'){
			isAdd.value = true
			formTitle.value = '新增' + formName
			formVisible.value = true
		}else if(formType == 'info'){
			isAdd.value = false
			formTitle.value = '查看' + formName
			getInfo()
		}else if(formType == 'edit'){
			isAdd.value = true
			formTitle.value = '修改' + formName
			getInfo()
		}
		else if(formType == 'cross'){
			isAdd.value = true
			formTitle.value = formNames
			// getInfo()
			for(let x in row){
				if(x=='jieyuebianhao'){
					form.value.jieyuebianhao = row[x];
					disabledForm.value.jieyuebianhao = true;
					continue;
				}
				if(x=='tushubianhao'){
					form.value.tushubianhao = row[x];
					disabledForm.value.tushubianhao = true;
					continue;
				}
				if(x=='tushumingcheng'){
					form.value.tushumingcheng = row[x];
					disabledForm.value.tushumingcheng = true;
					continue;
				}
				if(x=='zuozhe'){
					form.value.zuozhe = row[x];
					disabledForm.value.zuozhe = true;
					continue;
				}
				if(x=='chubanshe'){
					form.value.chubanshe = row[x];
					disabledForm.value.chubanshe = true;
					continue;
				}
				if(x=='jieyueshijian'){
					form.value.jieyueshijian = row[x];
					disabledForm.value.jieyueshijian = true;
					continue;
				}
				if(x=='jieyuezhuangtai'){
					form.value.jieyuezhuangtai = row[x];
					disabledForm.value.jieyuezhuangtai = true;
					continue;
				}
				if(x=='duzhezhanghao'){
					form.value.duzhezhanghao = row[x];
					disabledForm.value.duzhezhanghao = true;
					continue;
				}
				if(x=='duzhexingming'){
					form.value.duzhexingming = row[x];
					disabledForm.value.duzhexingming = true;
					continue;
				}
				if(x=='shoujihaoma'){
					form.value.shoujihaoma = row[x];
					disabledForm.value.shoujihaoma = true;
					continue;
				}
				if(x=='tushuguanliyuanzhanghao'){
					form.value.tushuguanliyuanzhanghao = row[x];
					disabledForm.value.tushuguanliyuanzhanghao = true;
					continue;
				}
			}
			if(row){
				crossRow.value = row
			}
			if(table){
				crossTable.value = table
			}
			if(tips){
				crossTips.value = tips
			}
			if(statusColumnName){
				crossColumnName.value = statusColumnName
			}
			if(statusColumnValue){
				crossColumnValue.value = statusColumnValue
			}
			form.value.jieyuezhuangtai='未归还'
			form.value.sfsh='待审核'
			formVisible.value = true
		}

		context?.$http({
			url: `${context?.$toolUtil.storageGet('sessionTable')}/session`,
			method: 'get'
		}).then(res => {
			var json = res.data.data
			if(context?.$toolUtil.storageGet("role")!="管理员") {
				disabledForm.value.jieyuezhuangtai = true;
			}
			if(json.hasOwnProperty('duzhezhanghao')&& context?.$toolUtil.storageGet("role")!="管理员"){
				form.value.duzhezhanghao = json.duzhezhanghao
				disabledForm.value.duzhezhanghao = true;
			}
			if(json.hasOwnProperty('duzhexingming')&& context?.$toolUtil.storageGet("role")!="管理员"){
				form.value.duzhexingming = json.duzhexingming
				disabledForm.value.duzhexingming = true;
			}
			if(json.hasOwnProperty('shoujihaoma')&& context?.$toolUtil.storageGet("role")!="管理员"){
				form.value.shoujihaoma = json.shoujihaoma
				disabledForm.value.shoujihaoma = true;
			}
		})
		jieyuezhuangtaiLists.value = "已归还,未归还".split(',')
	}
	//初始化
	//声明父级调用
	defineExpose({
		init
	})
	//关闭
	const closeClick = () => {
		formVisible.value = false
	}
	//富文本
	const editorChange = (e,name) =>{
		form.value[name] = e
	}
	//提交
	const save=()=>{
		var table = crossTable.value
		var objcross = JSON.parse(JSON.stringify(crossRow.value))
		let crossUserId = ''
		let crossRefId = ''
		let crossOptNum = ''
		if(type.value == 'cross'){
			if(crossColumnName.value!=''){
				if(!crossColumnName.value.startsWith('[')){
					for(let o in objcross){
						if(o == crossColumnName.value){
							objcross[o] = crossColumnValue.value
						}
					}
					//修改跨表数据
					changeCrossData(objcross)
				}else{
					crossUserId = context?.$toolUtil.storageGet('userid')
					crossRefId = objcross['id']
					crossOptNum = crossColumnName.value.replace(/\[/,"").replace(/\]/,"")
				}
			}
		}
		formRef.value.validate((valid)=>{
			if(valid){
				if(crossUserId&&crossRefId){
					form.value.crossuserid = crossUserId
					form.value.crossrefid = crossRefId
					let params = {
						page: 1,
						limit: 1000, 
						crossuserid:form.value.crossuserid,
						crossrefid:form.value.crossrefid,
					}
					context?.$http({
						url: `${tableName}/page`,
						method: 'get', 
						params: params 
					}).then(res=>{
						if(res.data.data.total>=crossOptNum){
							context?.$toolUtil.message(`${crossTips.value}`,'error')
							return false
						}else{
							context?.$http({
								url: `${tableName}/${!form.value.id ? "save" : "update"}`,
								method: 'post', 
								data: form.value 
							}).then(res=>{
								context?.$toolUtil.message(`操作成功`,'success',()=>{
									formVisible.value = false
									emit('formModelChange')
								})
							})
						}
					})
				}else{
					context?.$http({
						url: `${tableName}/${!form.value.id ? "save" : "update"}`,
						method: 'post', 
						data: form.value 
					}).then(res=>{
						context?.$toolUtil.message(`操作成功`,'success',()=>{
							formVisible.value = false
							emit('formModelChange')
						})
					})
				}
			}
		})
	}
	//修改跨表数据
	const changeCrossData=(row)=>{
		context?.$http({
			url: `${crossTable.value}/update`,
			method: 'post',
			data: row
		}).then(res=>{})
	}
</script>
<style lang="scss" scoped>
	// 表单
	.formModel_form{
		border-radius: 6px;
		padding: 30px;
		// form item
		:deep(.el-form-item) {
			margin: 0 0 20px 0;
			display: flex;
			//label
			.el-form-item__label {
			 color: #9E9E9E;
			 display: block;
			 width: 90px;
			 text-align: center;
			}
			// 内容盒子
			.el-form-item__content {
				display: flex;
				width: calc(100% - 90px);
				justify-content: flex-start;
				align-items: center;
				flex-wrap: wrap;
				// 输入框
				.list_inp {
					border: 2px solid #5FB7FF;
					border-radius: 20px;
					padding: 0 10px;
					background: #fff;
					width: 100%;
					line-height: 36px;
					box-sizing: border-box;
					height: 36px;
					//去掉默认样式
					.el-input__wrapper{
						border: none;
						box-shadow: none;
						background: none;
						border-radius: 0;
						height: 100%;
						padding: 0;
					}
					.is-focus {
						box-shadow: none !important;
					}
				}
				//日期选择器
				.list_date {
					border: 2px solid #5FB7FF;
					border-radius: 20px;
					background: #fff;
					width: 100%;
					line-height: 36px;
					box-sizing: border-box;
					//去掉默认样式
					.el-input__wrapper{
						border: none;
						box-shadow: none;
						background: none;
						border-radius: 0;
						height: 100%;
					}
				}
				// 下拉框
				.list_sel {
					border: 2px solid #5FB7FF;
					border-radius: 20px;
					padding: 0 10px;
					background: #fff;
					width: 100%;
					line-height: 36px;
					box-sizing: border-box;
					//去掉默认样式
					.select-trigger{
						height: 100%;
						.el-input{
							height: 100%;
							.el-input__wrapper{
								border: none;
								box-shadow: none;
								background: none;
								border-radius: 0;
								height: 100%;
								padding: 0;
							}
							.is-focus {
								box-shadow: none !important;
							}
						}
					}
				}
			}
		}
	}
	// 按钮盒子
	.formModel_btn_box {
		display: flex;
		width: 100%;
		justify-content: center;
		align-items: center;
		.formModel_cancel {
			border: 0;
			cursor: pointer;
			border-radius: 4px;
			padding: 0 24px;
			margin: 0 10px 0 0;
			outline: none;
			color: #B8B8B8;
			background: #CDE9FF;
			width: auto;
			font-size: 14px;
			height: 40px;
		}
		.formModel_cancel:hover {
			color: #333;
			background: rgba(205, 233, 255, 0.5);
			font-size: 16px;
		}
		
		.formModel_confirm {
			border: 0;
			cursor: pointer;
			border-radius: 4px;
			padding: 0 24px;
			box-shadow: inset 0px 4px 10px 0px rgba(147,147,147,0.302);
			outline: 4px solid #EAF5FF;
			margin: 0 20px;
			color: #2C2C2C;
			background: #96C6EE;
			width: auto;
			font-size: 14px;
			height: 40px;
		}
		.formModel_confirm:hover {
			background: rgba(150, 198, 238, 0.5);
			font-size: 16px;
		}
	}
</style>