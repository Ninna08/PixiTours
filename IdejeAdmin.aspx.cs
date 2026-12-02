
using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.Configuration;
using System.Web.UI.WebControls;

namespace PixiTours
{
    public partial class IdejeAdmin : System.Web.UI.Page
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
                UcitajIdeje();
            }
        }

        private void UcitajIdeje()
        {
            using (SqlConnection con = new SqlConnection(konekcija))
            {
                string upit = @"
                    SELECT
                        I.IdejaID,
                        I.NazivIdeje,
                        I.Destinacija,
                        I.VrstaPutovanja,
                        I.Opis,
                        I.Budzet,
                        I.DatumOd,
                        I.DatumDo,
                        I.Status,
                        I.OdgovorAdministratora,
                        I.DatumSlanja,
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
                    ORDER BY
                        CASE
                            WHEN I.Status = N'Nova' THEN 0
                            WHEN I.Status = N'U razmatranju' THEN 1
                            ELSE 2
                        END,
                        I.DatumSlanja DESC";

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

        protected void rptIdeje_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName != "Prihvati" && e.CommandName != "Odbij")
            {
                return;
            }

            int idejaID;

            if (!int.TryParse(e.CommandArgument.ToString(), out idejaID))
            {
                lblPoruka.Text = "Neispravna ideja.";
                return;
            }

            string noviStatus;

            if (e.CommandName == "Prihvati")
            {
                noviStatus = "Prihvaćena";
            }
            else
            {
                noviStatus = "Odbijena";
            }

            TextBox txtOdgovor = e.Item.FindControl("txtOdgovor") as TextBox;

            string odgovor = "";

            if (txtOdgovor != null)
            {
                odgovor = txtOdgovor.Text.Trim();
            }

            using (SqlConnection con = new SqlConnection(konekcija))
            {
                string upit = @"
                    UPDATE IdejePutovanja
                    SET Status = @Status,
                        OdgovorAdministratora = @Odgovor
                    WHERE IdejaID = @IdejaID
                    AND Status IN (N'Nova', N'U razmatranju')";

                using (SqlCommand cmd = new SqlCommand(upit, con))
                {
                    cmd.Parameters.Add("@Status", SqlDbType.NVarChar, 30).Value = noviStatus;
                    cmd.Parameters.Add("@Odgovor", SqlDbType.NVarChar).Value =
                        odgovor == "" ? (object)DBNull.Value : odgovor;
                    cmd.Parameters.Add("@IdejaID", SqlDbType.Int).Value = idejaID;

                    con.Open();

                    int brojIzmenjenih = cmd.ExecuteNonQuery();

                    if (brojIzmenjenih > 0)
                    {
                        if (noviStatus == "Prihvaćena")
                        {
                            lblPoruka.Text = "Ideja je uspešno prihvaćena.";
                        }
                        else
                        {
                            lblPoruka.Text = "Ideja je uspešno odbijena.";
                        }
                    }
                    else
                    {
                        lblPoruka.Text = "Ideja je već obrađena ili ne postoji.";
                    }
                }
            }

            UcitajIdeje();
        }
    }
}
