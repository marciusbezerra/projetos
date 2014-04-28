using System;
using System.Data;
using System.Configuration;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Web.UI.HtmlControls;
using dsTableAdapters;

/// <summary>
/// Summary description for Util
/// </summary>
public class Util
{
    public Util()
    {
        //
        // TODO: Add constructor logic here
        //
    }

    public static string GetDescricaoProjeto(object id)
    {
        if (id == null) return "Nenhum";
        ProjetosTableAdapter a = new ProjetosTableAdapter();
        ds.ProjetosDataTable p = a.GetDataById((int)id);
        if (p.Count == 0) return "Nenhum";
        return p[0].descricao;
    }

    public static string GetDescricaoStatus(object id)
    {
        if (id == null) return "Nenhum";
        StatusTableAdapter a = new StatusTableAdapter();
        ds.StatusDataTable s = a.GetDataById((int)id);
        if (s.Count == 0) return "Nenhum";
        return s[0].Descricao;
    }

    public static string GetDescricaoPrioridade(object id, bool icone)
    {
        if (id == null) return "Nenhum";
        switch (id.ToString())
        {
            case "1":
                if (icone)
                    return "~/images/urgente.gif";
                else
                    return "Urgente";
            case "2":
                if (icone)
                    return "~/images/importante.gif";
                else
                    return "Importante";
            case "3":
                if (icone)
                    return "~/images/casual.gif";
                else
                    return "Casual";
        }
        if (icone)
            return "~/images/indefinido.gif";
        else
            return "Nenhum";
    }

    public static string GetDescricaoTarefa(object id)
    {
        if (id == null) return "Nova Dependência";
        TarefasTableAdapter a = new TarefasTableAdapter();
        ds.TarefasDataTable s = a.GetDataById((int)id);
        if (s.Count == 0) return "Nova Dependência";
        return s[0].Descricao;
    }

    public static bool DataVadida(string data)
    {
        DateTime d;
        return DateTime.TryParse(data, out d);
    }
}
