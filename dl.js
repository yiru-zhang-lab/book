  var a = document.getElementById('a')
  var b = document.getElementById('b')
  var c = document.getElementById('c')
  c.onclick = function () {
    if (a.value) {

    } else {
      alert('请输入账号')
      return
    }
    if (b.value) {

    } else {
      alert('请输入密码')
      return
    }
	window.localStorage.setItem('sys_book', JSON.stringify({name: a.value, isAdmin: a.value == 'admin', userData: {}}))
    alert('登录成功')
    window.location.href = './index.html'
  }


  

  var span = document.getElementById('span')
  span.onclick = function () {
      ran()
  }
  ran()

  function ran() {
      let max = 9999;
      let min = 1234;
      let num = Math.floor(Math.random() * (max - min)) + min;
      span.innerHTML=num
  }




