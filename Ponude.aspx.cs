
using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.Configuration;
using System.Web.UI.WebControls;

namespace PixiTours
{
    public partial class Ponude : System.Web.UI.Page
    {
        string konekcija = WebConfigurationManager.ConnectionStrings["PixiTours"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                UcitajPonude();
            }
        }

        private void UcitajPonude()
        {
            try
            {
                using (SqlConnection con = new SqlConnection(konekcija))
                {
                    string upit = @"
                        SELECT
                            p.PonudaID,
                            p.NazivPonude,
                            p.KratakOpis,
                            p.Cena,
                            p.BrojDana,
                            p.BrojNocenja,
                            p.Slika,
                            d.Naziv AS Destinacija,
                            d.Drzava
                        FROM Ponude p
                        INNER JOIN Destinacije d
                            ON p.DestinacijaID = d.DestinacijaID
                        WHERE p.Dostupnost = 1
                        ORDER BY p.DatumPolaska";

                    using (SqlCommand cmd = new SqlCommand(upit, con))
                    {
                        DataTable dt = new DataTable();

                        using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                        {
                            da.Fill(dt);
                        }

                        rptPonude.DataSource = dt;
                        rptPonude.DataBind();

                        pnlBezPonuda.Visible = dt.Rows.Count == 0;
                    }
                }
            }
            catch (Exception)
            {
                lblGreska.Text = "Došlo je do greške prilikom učitavanja ponuda.";
            }
        }

        public string VratiSliku(object putanja)
        {
            string slika = Convert.ToString(putanja);

            if (string.IsNullOrWhiteSpace(slika))
            {
                return "https://placehold.co/600x400/0b291e/34d399?text=PixiTours";
            }

            slika = slika.Trim();

            if (slika.StartsWith("https://", StringComparison.OrdinalIgnoreCase) ||
                slika.StartsWith("http://", StringComparison.OrdinalIgnoreCase))
            {
                return slika;
            }

            if (slika.StartsWith("~/"))
            {
                return ResolveUrl(slika);
            }

            if (slika.StartsWith("/"))
            {
                return ResolveUrl("~" + slika);
            }

            return ResolveUrl("~/" + slika);
        }

        protected void rptPonude_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName != "Rezervisi")
            {
                return;
            }

            lblGreska.Text = "";
            lblRezultat.Text = "";

            if (Session["KorisnikID"] == null)
            {
                lblGreska.Text = "Morate se prijaviti da biste rezervisali putovanje.";
                return;
            }

            int korisnikID;
            int ponudaID;
            int brojOsoba;

            if (!int.TryParse(Session["KorisnikID"].ToString(), out korisnikID) ||
                !int.TryParse(e.CommandArgument.ToString(), out ponudaID) ||
                !int.TryParse(hfBrojOsoba.Value, out brojOsoba) ||
                brojOsoba < 1)
            {
                lblGreska.Text = "Podaci za rezervaciju nisu ispravni.";
                return;
            }

            try
            {
                using (SqlConnection con = new SqlConnection(konekcija))
                {
                    string upit = @"
                        INSERT INTO UpitiRezervacije
                        (
                            KorisnikID,
                            PonudaID,
                            ImePrezime,
                            Email,
                            Telefon,
                            BrojOsoba,
                            DatumSlanja,
                            Status
                        )
                        SELECT
                            K.KorisnikID,
                            P.PonudaID,
                            K.Ime + N' ' + K.Prezime,
                            K.Email,
                            N'',
                            @BrojOsoba,
                            GETDATE(),
                            N'Prihvaćen'
                        FROM Korisnici K
                        INNER JOIN Ponude P ON P.PonudaID = @PonudaID
                        WHERE K.KorisnikID = @KorisnikID
                            AND K.Aktivan = 1
                            AND P.Dostupnost = 1";

                    using (SqlCommand cmd = new SqlCommand(upit, con))
                    {
                        cmd.Parameters.Add("@KorisnikID", SqlDbType.Int).Value = korisnikID;
                        cmd.Parameters.Add("@PonudaID", SqlDbType.Int).Value = ponudaID;
                        cmd.Parameters.Add("@BrojOsoba", SqlDbType.Int).Value = brojOsoba;

                        con.Open();

                        int rezultat = cmd.ExecuteNonQuery();

                        if (rezultat > 0)
                        {
                            lblRezultat.Text = "Uspešno ste rezervisali putovanje za " +
                                brojOsoba + (brojOsoba == 1 ? " osobu!" : " osoba!");

                            hfBrojOsoba.Value = "";
                        }
                        else
                        {
                            lblGreska.Text = "Ponuda više nije dostupna ili korisnički nalog nije aktivan.";
                        }
                    }
                }
            }
            catch (Exception)
            {
                lblGreska.Text = "Došlo je do greške prilikom rezervacije. Pokušajte ponovo.";
            }
        }
    }
}
