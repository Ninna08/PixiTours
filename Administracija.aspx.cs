
using System;

namespace PixiTours
{
    public partial class Administracija : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["KorisnikID"] == null ||
                Session["Uloga"] == null ||
                Session["Uloga"].ToString() != "Administrator")
            {
                Response.Redirect("Pocetna.aspx");
                return;
            }
        }
    }
}
