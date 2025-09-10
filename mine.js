var initData = {
	img: './images/b7.jpg',
	nickName: '',
	userName: '',
	brethtime: '',
	sex: [],
	location: '华北',
	phone: '',
	tel: '',
	email: '',
	kind: [],
	perfornTxt: '',
	signTxt: ''
}
var userData = {
	...initData
}
var keys = ['nickName','userName','brethtime','location','phone','tel','email','perfornTxt','signTxt']
var errors = ['昵称','用户名','出生日期','所在地','电话','座机','邮箱','个人简介','签名']

function getImgFile(e) {
	var _e = window.event || e;
	var id = Date.now();
	var data = _e.target.files[0];
	var reader = new FileReader();
	var img  = document.getElementById('userImg')
	reader.readAsDataURL(data);
	reader.onloadend = function(e) {
		console.log(e)
		img.setAttribute('src', e.target.result)
		userData.img = e.target.result;
	}
}

function handleImg() {
	var file = document.getElementById('imgFile');
	file.click()
}

function saveData() {
	var kinds = document.querySelectorAll("input[type='checkbox']");
	var kind = []
	var isOk = true
	for(let i = 0; i < kinds.length; i++) {
		if(kinds[i].checked){
			kind.push(kinds[i].value)
		}
	}
	var sexs = document.querySelectorAll("input[name='sex']");
	var sex = undefined;
	for(let i = 0; i < sexs.length; i++) {
		if(sexs[i].checked){
			sex = sexs[i].value
		}
	}
	for(let index = 0; index < keys.length; index ++) {
		let i = keys[index]
		let dom = document.getElementById(i);
		if(dom.value) {
			userData[i] = dom.value
		}
		
	}

	userData.sex = sex;
	userData.kind = kind;
	var user = window.localStorage.getItem('sys_book')
	user = JSON.parse(user);
	user.userData = userData
	window.localStorage.setItem('sys_book', JSON.stringify(user))
	freshData()
	alert('保存成功')
}

function freshData() {
	var user = window.localStorage.getItem('sys_book')
	user = JSON.parse(user);
	userData = user.userData
	if(userData.nickName == undefined || userData.nickName == '') userData = {...initData}
	var img  = document.getElementById('userImg')
	img.setAttribute('src', userData.img);
	var kinds = document.querySelectorAll("input[type='checkbox']");
	for(let i = 0; i < kinds.length; i++) {
		if(userData.kind.includes(kinds[i].value)) {
			kinds[i].checked = true;
		}
	}
	var sexs = document.querySelectorAll("input[name='sex']");
	for(let i = 0; i < sexs.length; i++) {
		if(userData.sex == sexs[i].value) {
			sexs[i].checked = true
		}
	}
	keys.map(i => {
		let dom = document.getElementById(i);
		dom.value = userData[i]
	})
}

function resetData() {
	userData = {...initData};
	var user = window.localStorage.getItem('sys_book')
	user = JSON.parse(user);
	user.userData = userData
	window.localStorage.setItem('sys_book', JSON.stringify(user))
	freshData()
}

function loginOut() {
	window.localStorage.removeItem('sys_book')
	window.location.href = './index.html'
}

freshData()