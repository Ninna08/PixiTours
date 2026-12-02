
using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.Configuration;

namespace PixiTours
{
    public partial class Ideje : System.Web.UI.Page
    {
        string konekcija = WebConfigurationManager.ConnectionStrings["PixiTours"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                UcitajIdeje();
            }
        }

        private void UcitajIdeje()
        {
            using (SqlConnection con = new SqlConnection(konekcija))
            {
                string upit = @"
                    SELECT
                        I.NazivIdeje,
                        I.Destinacija,
                        I.VrstaPutovanja,
                        I.Opis,
                        I.Budzet,
                        I.DatumOd,
                        I.DatumDo,
                        K.Ime,
                        K.Prezime,
                        SI.Putanja
                    FROM IdejePutovanja I
                    INNER JOIN Korisnici K ON I.KorisnikID = K.KorisnikID
                    OUTER APPLY
                    (
                        SELECT TOP 1 Putanja
                        FROM SlikeIdeja
                        WHERE IdejaID = I.IdejaID
                        ORDER BY SlikaID
                    ) SI
                    ORDER BY I.DatumSlanja DESC";

                using (SqlCommand cmd = new SqlCommand(upit, con))
                {
                    DataTable dt = new DataTable();

                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        da.Fill(dt);
                    }

                    rptIdeje.DataSource = dt;
                    rptIdeje.DataBind();

                    pnlBezIdeja.Visible = dt.Rows.Count == 0;
                }
            }
        }
    }
}
