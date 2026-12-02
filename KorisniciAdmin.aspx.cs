
using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.Configuration;

namespace PixiTours
{
    public partial class KorisniciAdmin : System.Web.UI.Page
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
                UcitajKorisnike();
            }
        }

        private void UcitajKorisnike()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(konekcija))
                {
                    string upit = @"
                        SELECT
                            Ime,
                            Prezime,
                            KorisnickoIme,
                            Email,
                            Uloga,
                            DatumRegistracije,
                            CASE
                                WHEN Aktivan = 1 THEN N'Da'
                                ELSE N'Ne'
                            END AS Aktivan
                        FROM Korisnici
                        ORDER BY DatumRegistracije DESC";

                    using (SqlCommand cmd = new SqlCommand(upit, con))
                    {
                        DataTable dt = new DataTable();

                        using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                        {
                            da.Fill(dt);
                        }

                        gvKorisnici.DataSource = dt;
                        gvKorisnici.DataBind();

                        lblPoruka.Text = "Ukupan broj registrovanih korisnika: " + dt.Rows.Count;
                    }
                }
            }
            catch (Exception)
            {
                lblPoruka.Text = "Došlo je do greške prilikom učitavanja korisnika.";
            }
        }
    }
}
