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
using System.Drawing;
using System.Data.OleDb;

public partial class tarefas : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!User.Identity.IsAuthenticated) Response.Redirect("login.aspx");
        if (!IsPostBack)
        {
            ckStatus.DataBind();
            foreach (ListItem it in ckStatus.Items)
            {
                it.Selected = (it.Value != "3" && it.Value != "4" && it.Value != "5");
            }
            MostraDados();
        }
    }

    private void MostraDados()
    {
        lbErro.Text = string.Empty;
        try
        {
            gvTarefas.DataSource = DBUtil.GetFiltrado(int.Parse(dpProjeto.SelectedValue),
                ckStatus.Items, ckLivres.Checked, cbFixa.Value == "1");
            gvTarefas.DataBind();
        }
        catch (Exception ex)
        {
            lbErro.Text = ex.Message;
        }
    }
    protected void lbNovo_Click(object sender, EventArgs e)
    {
        TarefasTableAdapter a = new TarefasTableAdapter();
        ds.TarefasDataTable t = new ds.TarefasDataTable();
        ds.TarefasRow tr = t.NewTarefasRow();
        tr.Data = DateTime.Now;
        tr.Descricao = "Nova Tarefa";
        tr.Prioridade = 3;
        tr.Privativa = true;
        tr.Projeto = 0;
        tr.Status = 1;
        tr.UltData = DateTime.Now;
        tr.UltUsuario = User.Identity.Name;
        tr.EndEdit();
        t.AddTarefasRow(tr);
        a.Update(t);
        MostraDados();
    }
    protected void gvTarefas_RowUpdating(object sender, GridViewUpdateEventArgs e)
    {
        gvTarefas.SelectedIndex = e.RowIndex;
        int id = (int)gvTarefas.SelectedValue;
        DropDownList dp = (DropDownList)gvTarefas.SelectedRow.FindControl("dpStatus");
        TarefasTableAdapter a = new TarefasTableAdapter();
        ds.TarefasDataTable t = a.GetDataById(id);
        if (t.Count > 0)
        {
            t[0].Status = int.Parse(dp.SelectedValue);
            t[0].DataConclusao = DateTime.Now;
            t[0].UltUsuario = User.Identity.Name;
            t[0].UltData = DateTime.Now;
            a.Update(t);
        }
        gvTarefas.EditIndex = -1;
        MostraDados();
    }

    protected void gvTarefas_RowEditing(object sender, GridViewEditEventArgs e)
    {
        gvTarefas.EditIndex = e.NewEditIndex;
        MostraDados();
    }
    protected void gvTarefas_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
    {
        gvTarefas.EditIndex = -1;
        MostraDados();
    }
    protected void gvTarefas_RowDeleting(object sender, GridViewDeleteEventArgs e)
    {
        try
        {
            gvTarefas.SelectedIndex = e.RowIndex;
            int id = (int)gvTarefas.SelectedValue;
            TarefasTableAdapter a = new TarefasTableAdapter();
            ds.TarefasDataTable t = a.GetDataById(id);
            if (t.Count > 0)
            {
                t[0].Delete();
                a.Update(t);
            }
            DependenciasTableAdapter da = new DependenciasTableAdapter();
            ds.DependenciasDataTable d = da.GetDataByIdTarefa(id);
            foreach (ds.DependenciasRow dr in d)
            {
                dr.Delete();
            }
            da.Update(d);
            d = da.GetDataByIdTarefaDependente(id);
            foreach (ds.DependenciasRow dr in d)
            {
                dr.Delete();
            }
            da.Update(d);
            MostraDados();
        }
        catch (Exception ex)
        {
            lbErro.Text = ex.Message;
            e.Cancel = true;
        }
    }
    protected void gvTarefas_RowDataBound(object sender, GridViewRowEventArgs e)
    {
        HiddenField Dt = (HiddenField)e.Row.FindControl("Dt");
        if (Dt != null && Dt.Value != string.Empty) e.Row.BackColor = Color.LightBlue;
        HiddenField Pri = (HiddenField)e.Row.FindControl("Pri");
        if (Pri != null && Pri.Value == "1") e.Row.BackColor = Color.LightCyan;
        HiddenField St = (HiddenField)e.Row.FindControl("St");
        if (St != null && (St.Value == "4" || St.Value == "5")) e.Row.BackColor = Color.Gainsboro;
    }

    protected void btConsultar_Click(object sender, EventArgs e)
    {
        MostraDados();
    }
}
