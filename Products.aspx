<%@ Page Title="" Language="C#" MasterPageFile="~/Views/Admin/AdminMaster.master" AutoEventWireup="true" CodeFile="Products.aspx.cs" Inherits="Views_Admin_Products" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MyContent" Runat="Server">
    <div class="container-fluid">
      <div class="row">
      <div class="col">
       <h3 class="text-center">书目管理</h3>
      </div>
      </div>
      <div class="row">
         <div class="col-md-4">
           <div class="mb-3">
              <label for="" class="form-label text-success">书名</label>
              <input type="text" placeholder="" autocmplete="off" runat="server" id="PNameTb" class="form-control"/>
           </div>
           <div class="mb-3">
              <label for="" class="form-label text-success">作者</label>
              <asp:DropDownList ID="PManufactCb" runat="server" class="form-control"></asp:DropDownList>
           </div>
           <div class="mb-3">
              <label for="" class="form-label text-success">书目类型</label>
               <asp:DropDownList ID="PCatCb" runat="server" class="form-control"></asp:DropDownList>
           </div>
           <div class="mb-3">
              <label for="" class="form-label text-success">价格</label>
              <input type="text" placeholder="" autocmplete="off" runat="server" id="PriceTb" class="form-control"/>
           </div>
           <div class="mb-3">
              <label for="" class="form-label text-success">数量</label>
              <input type="text" placeholder="" autocmplete="off" runat="server" id="QtyTb" class="form-control"/>
           </div>
           <div class="row">
           <asp:Label ID="ErrMsg" runat="server" Text="" class="text-danger text-center "></asp:Label>
            <div class="col-md-4"><asp:Button ID="EditBtn" runat="server" Text="编辑" Class="btn-warning btn-block btn" Width="100px"/></div>
            <div class="col-md-4"><asp:Button ID="ServerBtn" runat="server" Text="保存" Class="btn-success btn-block btn btn" Width="100px" /></div>
            <div class="col-md-4"><asp:Button ID="DeleteBtn" runat="server" Text="删除" Class="btn-danger btn-block btn btn" Width="100px"/></div>
           </div>
         </div>
         <div class="col-md-8">
         <asp:GridView ID="ProductList" runat="server" class="table" 
                 BackColor="White" BorderColor="#DEDFDE" BorderStyle="None" BorderWidth="1px" 
                 CellPadding="4" ForeColor="Black" GridLines="Vertical" 
                 AutoGenerateSelectButton="True">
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

