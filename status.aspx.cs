using System;
using System.Data;
using System.Configuration;
using System.Collections;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Web.UI.HtmlControls;
using dsTableAdapters;

public partial class Default2 : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!User.Identity.IsAuthenticated) Response.Redirect("login.aspx");
    }
    protected void lbNovo_Click(object sender, EventArgs e)
    {
        StatusTableAdapter a = new StatusTableAdapter();
        ds.StatusDataTable statusTable = new ds.StatusDataTable();
        statusTable.AddStatusRow("Novo Status");
        a.Update(statusTable);
        gvStatus.DataBind();
    }
    protected void gvStatus_RowDeleting(object sender, GridViewDeleteEventArgs e)
    {
        try
        {
            gvStatus.SelectedIndex = e.RowIndex;
            int id = 0;
            if (gvStatus.SelectedValue == null || !int.TryParse(gvStatus.SelectedValue.ToString(), out id))
            {
                e.Cancel = true;
                return;
            }
            TarefasTableAdapter a = new TarefasTableAdapter();
            ds.TarefasDataTable t = a.GetDataByStatus(id);
            foreach (ds.TarefasRow tr in t)
            {
                tr.Status = 5;
                tr.EndEdit();
            }
            a.Update(t);
        }
        catch (Exception ex)
        {
            e.Cancel = true;
            lbErro.Text = ex.Message;
        }
    }
    protected void gvStatus_DataBound(object sender, EventArgs e)
    {
        lbErro.Text = string.Empty;
    }
}
