using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Views_Customer_Default : System.Web.UI.Page
{
    Models Con;
    protected void Page_Load(object sender, EventArgs e)
    {
        Con = new Models();
    }
    public static string UName = "";
    public static int User;

    protected void LoginBtn_Click(object sender, EventArgs e)
    {
        if (Uname.Value == "" || Password.Value == "")
        {
            ErrMsg.Text = "请正确输入用户名和密码";
        }
        else if (Uname.Value == "123456" && Password.Value == "abcd")
        {
            Response.Redirect("Categories.aspx");
        }
    }
}