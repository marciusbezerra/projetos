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

public partial class usuarios : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        //if (!User.Identity.IsAuthenticated) Response.Redirect("login.aspx");
        //if (!User.Identity.Name.ToUpper().Equals("ADMIN")) Response.Redirect("login.aspx");
    }
    protected void CreateUserWizard1_CreatedUser(object sender, EventArgs e)
    {
        usuariosTableAdapter a = new usuariosTableAdapter();
        ds.usuariosDataTable u = new ds.usuariosDataTable();
        ds.usuariosRow ur = u.NewusuariosRow();
        ur.email = CreateUserWizard1.Email;
        ur.nome = CreateUserWizard1.UserName;
        u.AddusuariosRow(ur);
        a.Update(u);
    }
}
