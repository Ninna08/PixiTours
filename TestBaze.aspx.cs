using System;
using System.Data.SqlClient;

namespace PixiTours
{
    public partial class TestBaze : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnProveri_Click(object sender, EventArgs e)
        {
            string connString = System.Configuration.ConfigurationManager
                                .ConnectionStrings["PixiTours"].ConnectionString;

            try
            {
                using (SqlConnection conn = new SqlConnection(connString))
                {
                    conn.Open();

                    string query = @"SELECT d.Naziv, d.Drzava, COUNT(p.PonudaID) AS BrojPonuda
                                     FROM Destinacije d
                                     LEFT JOIN Ponude p ON p.DestinacijaID = d.DestinacijaID
                                     GROUP BY d.DestinacijaID, d.Naziv, d.Drzava
                                     ORDER BY d.DestinacijaID";

                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            gvDestinacije.DataSource = reader;
                            gvDestinacije.DataBind();
                        }
                    }
                }

                lblPoruka.Text = "Veza sa bazom je uspešna. Prikazano destinacija: "
                                 + gvDestinacije.Rows.Count;
            }
            catch (SqlException ex)
            {
                gvDestinacije.DataSource = null;
                gvDestinacije.DataBind();

                // Detalj greške prikazujemo samo na ovoj privremenoj test stranici.
                lblPoruka.Text = "Greška pri radu sa bazom: " + Server.HtmlEncode(ex.Message);
            }
        }
    }
}
