using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Views_Admin_Default : System.Web.UI.Page
{
    Models Con;
    protected void Page_Load(object sender, EventArgs e)
    {
        Con = new Models();
        ShowManufactures();
    }
    private void ShowManufactures()
    {
        string Query = "Select * from ManufactorTb1";
        ManufactList.DataSource = Con.GetData(Query);
        ManufactList.DataBind();
        ManufactList.HeaderRow.Cells[1].Text = "序号";
        ManufactList.HeaderRow.Cells[2].Text = "作者名称";
        ManufactList.HeaderRow.Cells[3].Text = "作者编号";
        ManufactList.HeaderRow.Cells[4].Text = "地址";
    }


    protected void SaveBtn_Click1(object sender, EventArgs e)
    {
        try
        {
            if (MNameTb.Value == "" || PermNumTb.Value == "" || PlaceCb.SelectedIndex == -1)
            {
                ErrMsg.Text = "信息缺失";
            }
            else
            {
                string MName = MNameTb.Value;
                string PermNum = PermNumTb.Value;
                string Place = PlaceCb.SelectedItem.ToString();

                string Query = "insert into ManufactorTbl values('{0}','{1}','{2}')";
                Query = string.Format(Query, MName, PermNum, Place);
                Con.SetData(Query);
                ShowManufactures();
                ErrMsg.Text = "生成商已添加";
                MNameTb.Value = "";
                PlaceCb.SelectedIndex = -1;
            }
        }
        catch (Exception Ex)
        {
            ErrMsg.Text = Ex.Message;
        }
    }
    int key = 0;
    protected void ManufactList_SelectedIndexChanged(object sender, EventArgs e)
    {
        MNameTb.Value = ManufactList.SelectedRow.Cells[2].Text;
        PermNumTb.Value = ManufactList.SelectedRow.Cells[3].Text;
        PlaceCb.SelectedValue = ManufactList.SelectedRow.Cells[4].Text;
        if (MNameTb.Value == "")
        {
            key = 0;
        }
        else
        {
            key = Convert.ToInt32(ManufactList.SelectedRow.Cells[1].Text );
        }
    }
    protected void EditBtn_Click(object sender, EventArgs e)
    {
        try
        {
            if (MNameTb.Value == "" || PermNumTb.Value == "" || PlaceCb.SelectedIndex == -1)
            {
                ErrMsg.Text = "信息缺失";
            }
            else
            {
                string MName = MNameTb.Value;
                string PermNum = PermNumTb.Value;
                string Place = PlaceCb.SelectedItem.ToString();

                string Query = "update ManufactorTbl set ManufactName = '{0}',ManufactPermNum = '{1}',ManufactPlace = '{2}' where ManufactId ='{3}'";
                Query = string.Format(Query, MName, PermNum, Place, ManufactList.SelectedRow.Cells[1].Text);
                Con.SetData(Query);
                ShowManufactures();
                ErrMsg.Text = "生成商已更新";
                MNameTb.Value = "";
                PlaceCb.SelectedIndex = -1;
            }
        }
        catch (Exception Ex)
        {
            ErrMsg.Text = Ex.Message;
        }
    }
    protected void DeleteBtn_Click(object sender, EventArgs e)
    {
        try
        {
            if (MNameTb.Value == "" || PermNumTb.Value == "" || PlaceCb.SelectedIndex == -1)
            {
                ErrMsg.Text = "请选择数据";
            }
            else
            {
                string MName = MNameTb.Value;
                string PermNum = PermNumTb.Value;
                string Place = PlaceCb.SelectedItem.ToString();

                string Query = "update ManufactorTbl where ManufactId ='{0}'";
                Query = string.Format(Query,ManufactList.SelectedRow.Cells[1].Text);
                Con.SetData(Query);
                ShowManufactures();
                ErrMsg.Text = "删除成功";
                MNameTb.Value = "";
                PlaceCb.SelectedIndex = -1;
            }
        }
        catch (Exception Ex)
        {
            ErrMsg.Text = Ex.Message;
        }
    }
    protected void ManufactList_SelectedIndexChanged1(object sender, EventArgs e)
    {

    }
}
