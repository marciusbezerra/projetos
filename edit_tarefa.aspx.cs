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
        if (!IsPostBack) PreencheDados();
    }

    private void PreencheDados()
    {
        int id = 0;

        if (int.TryParse(Request.QueryString["id"], out id))
        {
            TarefasTableAdapter a = new TarefasTableAdapter();
            ds.TarefasDataTable t = a.GetDataById(id);
            if (t.Count > 0)
            {
                ds.TarefasRow tr = t[0];
                if (!tr.IsDescricaoNull()) txDescricao.Value = tr.Descricao;
                if (!tr.IsDataNull()) txData.Text = tr.Data.ToString("dd/MM/yyyy");
                if (!tr.IsObsNull()) txObs.Value = tr.Obs;
                if (!tr.IsProjetoNull()) dpProjeto.SelectedValue = tr.Projeto.ToString();
                if (!tr.IsStatusNull()) dpStatus.SelectedValue = tr.Status.ToString();
                if (!tr.IsDataConclusaoNull()) txConclusao.Text = tr.DataConclusao.ToString("dd/MM/yyyy");
                lbUsuario.Text = User.Identity.Name;
                lbDtModificacao.Text = DateTime.Now.ToString("dd/MM/yyyy");
                if (!tr.IsPrioridadeNull()) dpPrioridade.SelectedValue = tr.Prioridade.ToString();
                if (!tr.IsPrivativaNull()) ckPrivativa.Checked = tr.Privativa;
                if (!tr.IsFixaNull()) ckFixa.Checked = tr.Fixa;
            }
        }
    }

    private void Validacao()
    {
        txDescricao.Value = txDescricao.Value.Trim();
        txData.Text = txData.Text.Trim();
        txConclusao.Text = txConclusao.Text.Trim();
        if (txDescricao.Value.Trim().Equals(string.Empty))
            throw new Exception("Informe a descrição");
        if (!Util.DataVadida(txData.Text)) 
        throw new Exception("Informe uma data válida");
    if (txConclusao.Text != string.Empty && !Util.DataVadida(txConclusao.Text))
        throw new Exception("Informe uma data de prazo válida");
    if (txConclusao.Text.Equals(string.Empty) && !Util.DataVadida(txData.Text))
            throw new Exception("Informe uma data de conclusão válida");
    }

    protected void dpStatus_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (dpStatus.SelectedValue == "4" || dpStatus.SelectedValue == "5")
        {
            if (txConclusao.Text.Equals(string.Empty)) txConclusao.Text = DateTime.Now.ToString("dd/MM/yyyy");
        }
    }
    protected void lnkSalvar_Click(object sender, EventArgs e)
    {
        try
        {
            SalvarDados();
            Response.Redirect("tarefas.aspx");
        }
        catch (Exception ex)
        {
            lbErro.Text = ex.Message;
        }
    }

    private void SalvarDados()
    {
        Validacao();
        TarefasTableAdapter a = new TarefasTableAdapter();
        ds.TarefasDataTable t = a.GetDataById(int.Parse(Request.QueryString["id"]));
        if (t.Count > 0)
        {
            ds.TarefasRow tr = t[0];
            tr.Descricao = txDescricao.Value;
            tr.Data = Convert.ToDateTime(txData.Text);
            tr.Obs = txObs.Value;
            tr.Projeto = int.Parse(dpProjeto.SelectedValue);
            tr.Status = int.Parse(dpStatus.SelectedValue);
            if (txConclusao.Text != string.Empty)
                tr.DataConclusao = Convert.ToDateTime(txConclusao.Text);
            else
                tr.SetDataConclusaoNull();
            tr.UltUsuario = lbUsuario.Text;
            tr.UltData = Convert.ToDateTime(lbDtModificacao.Text);
            tr.Prioridade = int.Parse(dpPrioridade.SelectedValue);
            tr.Privativa = ckPrivativa.Checked;
            tr.Fixa = ckFixa.Checked;
            tr.EndEdit();
            a.Update(t);
        }
    }
    protected void lnkCancelar_Click(object sender, EventArgs e)
    {
        Response.Redirect("tarefas.aspx");
    }
}
