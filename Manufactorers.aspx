
<%@ Page Title="" Language="C#" MasterPageFile="~/Views/Admin/AdminMaster.master" AutoEventWireup="true" CodeFile="Manufactorers.aspx.cs" Inherits="Views_Admin_Default" %>

<asp:Content ID="Content3" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="MyContent" Runat="Server">
<div class="container-fluid">
      <div class="row">
      <div class="col">
       <h3 class="text-center">作者管理</h3>
      </div>
      </div>
      <div class="row">
         <div class="col-md-4">
           <div class="mb-3">
              <label for="" class="form-label text-success">作者名称</label>
              <input type="text" placeholder="" autocmplete="off" class="form-control" runat="server" id="MNameTb"/>
           </div>
           <div class="mb-3">
              <label for="" class="form-label text-success">作者编号</label>
              <input type="text" placeholder="" autocmplete="off" class="form-control" runat="server" id="PermNumTb"/>
           </div>
           <div class="mb-3">
              <label for="" class="form-label text-success">地址</label>
               <asp:DropDownList ID="PlaceCb" runat="server" class="form-control">
               <asp:ListItem>东北</asp:ListItem>
               <asp:ListItem>西北</asp:ListItem>
               <asp:ListItem>华东</asp:ListItem>
               <asp:ListItem>华北</asp:ListItem>
               <asp:ListItem>华南</asp:ListItem>
               <asp:ListItem>华中</asp:ListItem>
               <asp:ListItem>西南</asp:ListItem>
               <asp:ListItem>海外</asp:ListItem>
               </asp:DropDownList>
           </div>
          
           <div class="row">
               <asp:Label ID="ErrMsg" runat="server" Text="" class="text-danger text-center "></asp:Label>
            <div class="col-md-4"><asp:Button ID="EditBtn" runat="server" Text="编辑" 
                    Class="btn-warning btn-block btn" Width="100px" onclick="EditBtn_Click"/></div>
            <div class="col-md-4"><asp:Button ID="SaveBtn" runat="server" Text="保存"  
                    Class="btn-success btn-block btn btn" Width="100px" onclick="SaveBtn_Click1"/></div>
            <div class="col-md-4"><asp:Button ID="DeleteBtn" runat="server" Text="删除" 
                    Class="btn-danger btn-block btn btn" Width="100px" onclick="DeleteBtn_Click"/></div>
           </div>
         </div>
         <div class="col-md-8">
         <asp:GridView ID="ManufactList" runat="server" class="table" 
                 BackColor="White" BorderColor="#DEDFDE" BorderStyle="None" BorderWidth="1px" 
                 CellPadding="4" ForeColor="Black" GridLines="Vertical" 
                 AutoGenerateSelectButton="True" 
                 onselectedindexchanged="ManufactList_SelectedIndexChanged1">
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