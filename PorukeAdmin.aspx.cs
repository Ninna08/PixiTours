
using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.Configuration;

namespace PixiTours
{
    public partial class PorukeAdmin : System.Web.UI.Page
    {
        string konekcija = WebConfigurationManager.ConnectionStrings["PixiTours"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["KorisnikID"] == null ||
                Session["Uloga"] == null ||
                Session["Uloga"].ToString() != "Administrator")
            {
                Response.Redirect("Pocetna.aspx");
                return;
            }

            if (!IsPostBack)
            {
                UcitajPoruke();
            }
        }

        private void UcitajPoruke()
        {
            using (SqlConnection con = new SqlConnection(konekcija))
            {
                string upit = @"
                    SELECT
                        PorukaID,
                        ImePrezime,
                        Email,
                        Telefon,
                        Naslov,
                        Poruka,
                        DatumSlanja
                    FROM KontaktPoruke
                    ORDER BY DatumSlanja DESC";

                using (SqlCommand cmd = new SqlCommand(upit, con))
                {
                    DataTable dt = new DataTable();

                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        da.Fill(dt);
                    }

                    rptPoruke.DataSource = dt;
                    rptPoruke.DataBind();

                    pnlBezPoruka.Visible = dt.Rows.Count == 0;
                }
            }
        }
    }
}
