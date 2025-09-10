<%@ Page Title="" Language="C#" MasterPageFile="~/Views/Admin/AdminMaster.master" AutoEventWireup="true" CodeFile="Customers.aspx.cs" Inherits="Views_Admin_Customers" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MyContent" Runat="Server">
<div class="container-fluid">
      <div class="row">
      <div class="col">
       <h3 class="text-center">读者管理</h3>
      </div>
      </div>
      <div class="row">
         <div class="col-md-4">
           <div class="mb-3">
              <label for="" class="form-label text-success">读者名</label>
              <input type="text" placeholder="" autocmplete="off" runat="server" id="CNameTb" class="form-control"/>
           </div>
           <div class="mb-3">
              <label for="" class="form-label text-success">电子邮箱</label>
              <input type="text" placeholder="" autocmplete="off" runat="server" id="EmailTb" class="form-control"/>
           </div>
           <div class="mb-3">
              <label for="" class="form-label text-success">电话号码</label>
               <input type="text" placeholder="" autocmplete="off" runat="server" id="PhoneTb" class="form-control"/>
           </div>
           <div class="mb-3">
              <label for="" class="form-label text-success">地址</label>
              <input type="text" placeholder="" autocmplete="off" runat="server" id="PassTb" class="form-control"/>
           </div>

           <div class="row">
           <asp:Label ID="ErrMsg" runat="server" Text="" class="text-danger text-center "></asp:Label>
            <div class="col-md-4"><asp:Button ID="EditBtn" runat="server" Text="编辑" 
                    Class="btn-warning btn-block btn" Width="100px" onclick="EditBtn_Click"/></div>
            <div class="col-md-4"><asp:Button ID="SaveBtn" runat="server" Text="保存" 
                    Class="btn-success btn-block btn btn" Width="100px" onclick="SaveBtn_Click"/></div>
            <div class="col-md-4"><asp:Button ID="DeleteBtn" runat="server" Text="删除" Class="btn-danger btn-block btn btn" Width="100px"/></div>
           </div>
         </div>
         <div class="col-md-8">
         <asp:GridView ID="CustomerList" runat="server" class="table" 
                 BackColor="White" BorderColor="#DEDFDE" BorderStyle="None" BorderWidth="1px" 
                 CellPadding="4" ForeColor="Black" GridLines="Vertical" 
                 AutoGenerateSelectButton="True" 
                 onselectedindexchanged="CustomerList_SelectedIndexChanged"  >
             <AlternatingRowStyle BackColor="White" />
             <FooterStyle BackColor="#CCCC99" />
             <HeaderStyle BackColor="#6B696B" Font-Bold="True" ForeColor="White" />
             <PagerStyle BackColor="#F7F7DE" ForeColor="Black" HorizontalAlign="Right" />
             <RowStyle BackColor="#F7F7DE" />
             <SelectedRowStyle BackColor="#CE5D5A" Font-Bold="True" ForeColor="White" />
             <SortedAscendingCellStyle BackColor="#FBFBF2" />
             <SortedAscendingHeaderStyle BackColor="#848384" />
             <SortedDescendingCellStyle BackColor="#EAEAD3" />
             <SortedDescendingHeaderStyle BackColor="#575357" />
             </asp:GridView>
         </div>
      </div>
    </div>
</asp:Content>

