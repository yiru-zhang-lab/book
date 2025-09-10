var abc = document.getElementById('abc')
function times() {
    const today = new Date();
    const year = today.getFullYear();
    const month = today.getMonth() + 1; // getMonth() 返回的数字范围从0到11，因此需要加1来得到正确的月份  
    const day = today.getDate();
    const hours = today.getHours();
    const minutes = today.getMinutes();
    const seconds = today.getSeconds();

    return `今天是${year}年${month}月${day}日${hours}:${minutes}:${seconds}`
}

abc.innerHTML = times()
setInterval(function(){
    abc.innerHTML = times()
},1000)