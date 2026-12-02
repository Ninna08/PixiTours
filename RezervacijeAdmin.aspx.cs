
using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.Configuration;

namespace PixiTours
{
    public partial class RezervacijeAdmin : System.Web.UI.Page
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
                UcitajRezervacije();
            }
        }

        private void UcitajRezervacije()
        {
            using (SqlConnection con = new SqlConnection(konekcija))
            {
                string upit = @"
                    SELECT
                        U.UpitID,
                        U.ImePrezime,
                        U.Email,
                        U.BrojOsoba,
                        U.DatumSlanja,
                        CASE
                            WHEN U.Status = N'Prihvaćen' THEN N'Rezervisano'
                            WHEN U.Status = N'Na čekanju' THEN N'Na čekanju'
                            WHEN U.Status = N'Odbijen' THEN N'Odbijeno'
                            ELSE U.Status
                        END AS StatusPrikaz,
                        P.NazivPonude,
                        P.Cena,
                        P.DatumPolaska,
                        P.DatumPovratka
                    FROM UpitiRezervacije U
                    INNER JOIN Ponude P ON U.PonudaID = P.PonudaID
                    ORDER BY U.DatumSlanja DESC";

                using (SqlCommand cmd = new SqlCommand(upit, con))
                {
                    DataTable dt = new DataTable();

                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        da.Fill(dt);
                    }

                    rptRezervacije.DataSource = dt;
                    rptRezervacije.DataBind();

                    pnlBezRezervacija.Visible = dt.Rows.Count == 0;

                    lblUkupnoRezervacija.Text = dt.Rows.Count.ToString();

                    int ukupnoOsoba = 0;

                    foreach (DataRow red in dt.Rows)
                    {
                        if (red["BrojOsoba"] != DBNull.Value)
                        {
                            ukupnoOsoba += Convert.ToInt32(red["BrojOsoba"]);
                        }
                    }

                    lblUkupnoOsoba.Text = ukupnoOsoba.ToString();
                }
            }
        }
    }
}
