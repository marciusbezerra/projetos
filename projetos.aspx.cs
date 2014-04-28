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
        ProjetosTableAdapter a = new ProjetosTableAdapter();
        ds.ProjetosDataTable prodTable = new ds.ProjetosDataTable();
        prodTable.AddProjetosRow("Novo Projeto", 1);
        a.Update(prodTable);
        gvProjetos.DataBind();
    }
    protected void gvProjetos_RowDeleting(object sender, GridViewDeleteEventArgs e)
    {
        try
        {
            gvProjetos.SelectedIndex = e.RowIndex;
            int id = 0;
            if (gvProjetos.SelectedValue == null || !int.TryParse(gvProjetos.SelectedValue.ToString(), out id))
            {
                e.Cancel = true;
                return;
            }
            TarefasTableAdapter a = new TarefasTableAdapter();
            ds.TarefasDataTable t = a.GetDataByProjeto(id);
            foreach (ds.TarefasRow tr in t)
            {
                tr.Projeto = 0;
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
    protected void gvProjetos_DataBound(object sender, EventArgs e)
    {
        lbErro.Text = string.Empty;
    }
}
