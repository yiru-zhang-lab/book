<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Login.aspx.cs" Inherits="Views_Customer_Default" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <link rel="Stylesheet" href="../../Assets/lib/css/bootstrap.min.css" />
</head>
<body>
      <div class="container-fluid">
           <div class="row mt-5 mb-5">\

           </div>
           <div class="row">
                <div class="col-md-4">
           </div>
           <div class="col-md-4">
  <form id="form2" runat="server">
  <div>
     <div class="row">
      <div class="col-md-3"></div>
      <div class="col-md-9">
       <img src="../../Assets/Images/商店.jpg" style="height:195px; width:162px" />
      </div>
    </div>
  </div> 
<div class="mt-3">
  <label for="" class="form-label">用户名</label>
  <input type="password" placeholder="管理员账号：123456" autocomplete="off" class="form-control" runat="server"
        id="Uname" />
</div>
<div class="mt-3">
  <label for="" class="form-label">密码</label>
  <input type="password" placeholder="管理员密码：abcd" autocomplete="off" 
        class="form-control" runat="server"
        id="Password" />
</div>
<div class="mt-3 d-grid">
    <asp:Label ID="ErrMsg" runat="server" Text="" class="text-danger text-center "></asp:Label>
    <asp:Button ID="LoginBtn" runat="server" Text="登录" class="btn-success btn" 
        onclick="LoginBtn_Click"/>
    </div>
    </form>
    </div>
    <div class="col-md-4"></div>
    </div> 
    <li><a href="Lndex.html">网上书店原网址链接（用户）</a>
</body>
</html>
