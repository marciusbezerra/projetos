using System;
using System.Data;
using System.Configuration;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Web.UI.HtmlControls;
using System.Data.OleDb;
using System.Runtime.Remoting.Contexts;
using System.Text;

/// <summary>
/// Summary description for DBUtil
/// </summary>
public class DBUtil
{
	public DBUtil()
	{
		//
		// TODO: Add constructor logic here
		//
	}

    public static ds.TarefasDataTable GetFiltrado(int projeto, ListItemCollection itens, bool livre, bool fixa)
    {
        string cnString = ConfigurationManager.ConnectionStrings["projectdbConnectionString"].ConnectionString;
        StringBuilder cb = new StringBuilder();
        cb.AppendLine("SELECT * FROM Tarefas");
        string sIn = "-1,";
        foreach (ListItem it in itens)
        {
            if (it.Selected) sIn += it.Value + ",";
        }
        sIn = sIn.Substring(0, sIn.Length - 1);
        cb.AppendLine("where status in (" + sIn + ")");

        if (projeto > 0) cb.AppendLine("and projeto = " + projeto.ToString());

        if (fixa) 
            cb.AppendLine("and fixa = true");
        else
            cb.AppendLine("and (fixa = false or fixa is null)");

        if (livre)
        {
            cb.AppendLine("and id not in (SELECT d.CodTarefa");
            cb.AppendLine("FROM Dependencias AS d INNER JOIN Tarefas AS t ON d.CodDependencia = t.id");
            cb.AppendLine("WHERE (((t.Status) Not In (4,5,6))))");
        }
        cb.AppendLine("order by prioridade, dataconclusao, projeto");

        OleDbDataAdapter a = new OleDbDataAdapter(cb.ToString(), cnString);
        ds.TarefasDataTable t = new ds.TarefasDataTable();
        a.Fill(t);
        return t;
    }
}
