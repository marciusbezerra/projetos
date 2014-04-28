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

public partial class login : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        Login1.DestinationPageUrl = "tarefas.aspx";
    }
    protected void Login1_LoggedIn(object sender, EventArgs e)
    {
        try
        {
            usuariosTableAdapter a = new usuariosTableAdapter();
            ds.usuariosDataTable u = a.GetDataByNome(Login1.UserName);
            if (u.Count > 0)
            {
                u[0].datalogin = DateTime.Now;
                string ip = Request.ServerVariables["HTTP_X_FORWARDED_FOR"];
                if (ip == string.Empty) ip = Request.ServerVariables["REMOTE_ADDR"];
                u[0].iplogin = ip;
                a.Update(u);
            }
        }
        catch
        {
        }
    }
}
