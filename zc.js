var a = document.getElementById('a')
var b = document.getElementById('b')
var d = document.getElementById('d')
var c = document.getElementById('c')
c.onclick = function () {
    if (a.value == 'admin') {
		alert('该账号已被注册')
		return
    } else if(!a.value) {
        alert('请输入账号')
        return
    }
    if (b.value) {

    } else {
        alert('请输入密码')
        return
    }
    if (d.value ) {

    } else {
        alert('请输入再次密码')
        return
    }
	if(b.value == d.value) {
		
	}else {
		alert('两次密码不一致');
		return
	}
	window.localStorage.setItem('sys_book', JSON.stringify({name: a.value, isAdmin: false, userData: {}}))
    alert('注册成功')
    window.location.href = './index.html'
}