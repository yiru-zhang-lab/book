using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Views_Admin_Products : System.Web.UI.Page
{
    Models Con;
    protected void Page_Load(object sender, EventArgs e)
    {
        Con = new Models();
        if (!IsPostBack)
        {
            ShowProducts();

        }
    }
    private void ShowProducts()
    {
        string Query = "Select * from ProductTb1";
        ProductList.DataSource = Con.GetData(Query);
        ProductList.DataBind();
        ProductList.HeaderRow.Cells[1].Text = "序号";
        ProductList.HeaderRow.Cells[2].Text = "书名";
        ProductList.HeaderRow.Cells[3].Text = "作者";
        ProductList.HeaderRow.Cells[4].Text = "书目类型";
        ProductList.HeaderRow.Cells[5].Text = "库存总量";
        ProductList.HeaderRow.Cells[6].Text = "书目价格";
    }

  

    protected void ServerBtn_Click(object sender, EventArgs e)
    {

    }
}