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
        if (!IsPostBack)
        {
            MostraDados();
        }
    }

    private void MostraDados()
    {
        lbErro.Text = string.Empty;
        try
        {
            int id = int.Parse(Request.QueryString["id"]);
            if (id > 0)
            {
                lbTarefa.Text = Util.GetDescricaoTarefa(id).ToUpper();
                DependenciasTableAdapter a = new DependenciasTableAdapter();
                gvDependencias.DataSource = a.GetDataByIdTarefa(id);
                gvDependencias.DataBind();
            }
        }
        catch (Exception ex)
        {
            lbErro.Text = ex.Message;
        }
    }
    protected void lbNovo_Click(object sender, EventArgs e)
    {
        DependenciasTableAdapter a = new DependenciasTableAdapter();
        ds.DependenciasDataTable d = new ds.DependenciasDataTable();
        ds.DependenciasRow dr = d.NewDependenciasRow();
        dr.CodTarefa = int.Parse(Request.QueryString["id"]);
        dr.CodDependencia = 0;
        dr.EndEdit();
        d.AddDependenciasRow(dr);
        a.Update(d);
        MostraDados();
    }

    protected void gvDependencias_RowEditing(object sender, GridViewEditEventArgs e)
    {
        gvDependencias.EditIndex = e.NewEditIndex;
        MostraDados();
    }
    protected void gvDependencias_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
    {
        gvDependencias.EditIndex = -1;
        MostraDados();
    }
    protected void gvDependencias_RowUpdating(object sender, GridViewUpdateEventArgs e)
    {
        try
        {
            gvDependencias.SelectedIndex = e.RowIndex;
            int id = (int)gvDependencias.SelectedValue;
            int idTarefa = int.Parse(Request.QueryString["id"]);
            DropDownList dp = (DropDownList)gvDependencias.SelectedRow.FindControl("dpDependencia");
            int idDep = int.Parse(dp.SelectedValue);
            if (idDep == 0)
            {
                lbErro.Text = "É necessário informar a tarefa dependente";
                e.Cancel = true;
                return;
            }
            if (idDep == idTarefa)
            {
                lbErro.Text = "Não é possível criar dependência para a mesma tarefa";
                e.Cancel = true;
                return;
            }
            DependenciasTableAdapter a = new DependenciasTableAdapter();
            ds.DependenciasDataTable d = a.GetDataByIdTarefa(idTarefa);
            foreach (ds.DependenciasRow r in d)
            {
                if (r.CodDependencia == idDep && r.Codigo != id)
                {
                    lbErro.Text = "Esta dependencia já foi incluída";
                    e.Cancel = true;
                    return;
                }
            }
            d = a.GetDataById(id);
            if (d.Count > 0)
            {
                d[0].CodDependencia = idDep;
                d[0].EndEdit();
                a.Update(d);
            }
            gvDependencias.EditIndex = -1;
            MostraDados();
        }
        catch (Exception ex)
        {
            lbErro.Text = ex.Message;
        }
    }
    protected void gvDependencias_RowDeleting(object sender, GridViewDeleteEventArgs e)
    {
        lbErro.Text = string.Empty;
        gvDependencias.SelectedIndex = e.RowIndex;
        int id = (int)gvDependencias.SelectedValue;
        DependenciasTableAdapter a = new DependenciasTableAdapter();
        ds.DependenciasDataTable d = a.GetDataById(id);
        if (d.Count > 0)
        {
            d[0].Delete();
            a.Update(d);
        }
        MostraDados();
    }
}
