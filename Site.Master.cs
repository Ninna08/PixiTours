
using System;

namespace PixiTours
{
    public partial class SiteMaster : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["KorisnikID"] != null)
            {
                pnlGost.Visible = false;
                pnlKorisnik.Visible = true;

                if (Session["Uloga"] != null &&
                    Session["Uloga"].ToString() == "Administrator")
                {
                    lnkAdministracija.Visible = true;
                }
                else
                {
                    lnkAdministracija.Visible = false;
                }
            }
            else
            {
                pnlGost.Visible = true;
                pnlKorisnik.Visible = false;
            }
        }

        protected void btnOdjava_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();

            Response.Redirect("Pocetna.aspx");
        }
    }
}
