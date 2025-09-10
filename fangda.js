
var imgs = document.getElementById('imgs')
var imgslist = imgs.getElementsByTagName('img')
console.log(imgslist);
for (var i = 0; i < imgslist.length; i++) {
    console.log(123);


    imgslist[i].addEventListener('mouseover', function () {
        console.log(123);
        this.style.transform = 'scale(1.1)'; // 放大1.5倍  
    });
    imgslist[i].addEventListener('mouseout', function () {
        this.style.transform = 'scale(1)'; // 放大1.5倍  
    });
}