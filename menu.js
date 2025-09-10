var user = window.localStorage.getItem('sys_book');
var appendMenus = undefined
var menu = document.getElementById('menuAppend')
// <a href="reg.html">注册</a><a href="login.html">登录</a>
function changeMenu() {
	if(!user) {
		appendMenus = [{link: 'reg', name: '注册'}, {link: 'login', name: '登录'}]
	}else {
		user = JSON.parse(user);
		if(user.isAdmin) {
			appendMenus = [{link: 'manager', name: '商品管理'}]
		}else {
			appendMenus = [{link: 'mine', name: '个人中心'}, {link: 'shoppingcar', name: '购物车'}]
		}
	}
	appendMenus.map(i => {
		let a = document.createElement('a')
		a.setAttribute('href', i.link+'.html');
		a.innerText = i.name
		menu.appendChild(a)
	})
}
changeMenu()