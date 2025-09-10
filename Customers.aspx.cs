using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Views_Admin_Customers : System.Web.UI.Page
{
    Models Con;
    protected void Page_Load(object sender, EventArgs e)
    {
        Con = new Models();
        ShowCustomers();
    }
    private void ShowCustomers()
    {
        string Query ="Select * from CustomerTb1";
        CustomerList.DataSource = Con.GetData(Query);
        CustomerList.DataBind();
        CustomerList.HeaderRow.Cells[1].Text = "序号";
        CustomerList.HeaderRow.Cells[2].Text = "读者名";
        CustomerList.HeaderRow.Cells[3].Text = "电子邮箱";
        CustomerList.HeaderRow.Cells[4].Text = "电话号码";
        CustomerList.HeaderRow.Cells[5].Text = "地址";

    }
    protected void SaveBtn_Click(object sender, EventArgs e)
    {
        try
        {
            if (CNameTb.Value == "" || EmailTb.Value == "" || PhoneTb.Value == "" || PassTb.Value == "")
            {
                ErrMsg.Text = "信息缺失";
            }
            else
            {
                string CName = CNameTb.Value;
                string CEmail = EmailTb.Value;
                string CPhone = PhoneTb.Value;
                string CAdd = PassTb.Value;

                string Query = "insert into CustomerTbl values('{0}','{1}','{2}','{3}')";
                Query = string.Format(Query, CName, CEmail, CPhone, CAdd);
                Con.SetData(Query);
                ShowCustomers();
                ErrMsg.Text = "用户信息已添加";
                CNameTb.Value = "";
                PhoneTb.Value = "";
                EmailTb.Value = "";
                PassTb.Value = "";
            }
        }
        catch (Exception Ex)
        {
            ErrMsg.Text = Ex.Message;
        }
    }
    int Key =0;
    protected void CustomerList_SelectedIndexChanged(object sender, EventArgs e)
    {
        CNameTb.Value = CustomerList.SelectedRow.Cells[2].Text;
        EmailTb.Value = CustomerList.SelectedRow.Cells[3].Text;
        PhoneTb.Value = CustomerList.SelectedRow.Cells[4].Text;
        PassTb.Value = CustomerList.SelectedRow.Cells[5].Text;

        if (CNameTb.Value == "")
        {
            Key = 0;
        }
        else
        {
            Key  = Convert.ToInt32(CustomerList.SelectedRow.Cells[1].Text);
        }
    }
    protected void EditBtn_Click(object sender, EventArgs e)
    {
        try
        {
            if (CNameTb.Value == "" || EmailTb.Value == "" || PhoneTb.Value == "" || PassTb.Value == "")
            {
                ErrMsg.Text = "信息缺失";
            }
            else
            {
                string CName = CNameTb.Value;
                string CEmail = EmailTb.Value;
                string CPhone = PhoneTb.Value;
                string CAdd = PassTb.Value;

                string Query = "Update CustomerTbl set CustName = '{0}',CustPhone='{1}',CustPhone='{2}',CustPassress='{3}' where CustId = {4}";
                Query = string.Format(Query, CName, CEmail, CPhone, CAdd, CustomerList.SelectedRow.Cells[1].Text);
                Con.SetData(Query);
                ShowCustomers();
                ErrMsg.Text = "用户信息已更新";
                CNameTb.Value = "";
                PhoneTb.Value = "";
                EmailTb.Value = "";
                PassTb.Value = "";
            }
        }
        catch (Exception Ex)
        {
            ErrMsg.Text = Ex.Message;
        }
    }
}
