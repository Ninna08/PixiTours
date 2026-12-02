
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Globalization;
using System.IO;
using System.Web;
using System.Web.Configuration;

namespace PixiTours
{
    public partial class MojaIdeja : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["KorisnikID"] == null)
            {
                Response.Redirect("Prijava.aspx");
                return;
            }

            Page.Form.Enctype = "multipart/form-data";
        }

        protected void btnPosalji_Click(object sender, EventArgs e)
        {
            lblPoruka.ForeColor = System.Drawing.Color.DarkRed;

            if (txtNaziv.Text.Trim() == "" ||
                txtDestinacija.Text.Trim() == "" ||
                ddlVrsta.SelectedValue == "" ||
                txtOpis.Text.Trim() == "")
            {
                lblPoruka.Text = "Popuni sva obavezna polja.";
                return;
            }

            decimal budzet = 0;
            bool imaBudzet = false;

            if (txtBudzet.Text.Trim() != "")
            {
                if (!decimal.TryParse(txtBudzet.Text.Trim(), NumberStyles.Number, CultureInfo.InvariantCulture, out budzet) || budzet <= 0)
                {
                    lblPoruka.Text = "Unesi ispravan budžet.";
                    return;
                }

                imaBudzet = true;
            }

            DateTime datumOd;
            DateTime datumDo;

            bool imaDatumOd = DateTime.TryParse(txtDatumOd.Text, out datumOd);
            bool imaDatumDo = DateTime.TryParse(txtDatumDo.Text, out datumDo);

            if (imaDatumOd && imaDatumDo && datumDo < datumOd)
            {
                lblPoruka.Text = "Datum završetka ne može biti pre datuma početka.";
                return;
            }

            if (fuSlike.HasFiles && fuSlike.PostedFiles.Count > 5)
            {
                lblPoruka.Text = "Možeš dodati najviše 5 fotografija.";
                return;
            }

            List<HttpPostedFile> slike = new List<HttpPostedFile>();

            foreach (HttpPostedFile slika in fuSlike.PostedFiles)
            {
                string ekstenzija = Path.GetExtension(slika.FileName).ToLower();

                if (ekstenzija != ".jpg" && ekstenzija != ".jpeg" &&
                    ekstenzija != ".png" && ekstenzija != ".webp")
                {
                    lblPoruka.Text = "Dozvoljene su samo JPG, JPEG, PNG i WEBP fotografije.";
                    return;
                }

                if (slika.ContentLength > 5 * 1024 * 1024)
                {
                    lblPoruka.Text = "Pojedinačna fotografija ne sme biti veća od 5 MB.";
                    return;
                }

                slike.Add(slika);
            }

            string konekcija = WebConfigurationManager.ConnectionStrings["PixiTours"].ConnectionString;
            string folder = Server.MapPath("~/SlikeIdeja/");
            List<string> sacuvanePutanje = new List<string>();

            try
            {
                if (!Directory.Exists(folder))
                {
                    Directory.CreateDirectory(folder);
                }

                using (SqlConnection con = new SqlConnection(konekcija))
                {
                    con.Open();

                    using (SqlTransaction trans = con.BeginTransaction())
                    {
                        try
                        {
                            string upit = @"INSERT INTO IdejePutovanja
                            (KorisnikID, NazivIdeje, Destinacija, VrstaPutovanja, Opis, Budzet, DatumOd, DatumDo)
                            VALUES
                            (@KorisnikID, @NazivIdeje, @Destinacija, @VrstaPutovanja, @Opis, @Budzet, @DatumOd, @DatumDo);
                            SELECT SCOPE_IDENTITY();";

                            int idejaID;

                            using (SqlCommand cmd = new SqlCommand(upit, con, trans))
                            {
                                cmd.Parameters.Add("@KorisnikID", SqlDbType.Int).Value = Convert.ToInt32(Session["KorisnikID"]);
                                cmd.Parameters.Add("@NazivIdeje", SqlDbType.NVarChar, 120).Value = txtNaziv.Text.Trim();
                                cmd.Parameters.Add("@Destinacija", SqlDbType.NVarChar, 150).Value = txtDestinacija.Text.Trim();
                                cmd.Parameters.Add("@VrstaPutovanja", SqlDbType.NVarChar, 40).Value = ddlVrsta.SelectedValue;
                                cmd.Parameters.Add("@Opis", SqlDbType.NVarChar, 2000).Value = txtOpis.Text.Trim();

                                SqlParameter pBudzet = cmd.Parameters.Add("@Budzet", SqlDbType.Decimal);
                                pBudzet.Precision = 10;
                                pBudzet.Scale = 2;
                                pBudzet.Value = imaBudzet ? (object)budzet : DBNull.Value;

                                cmd.Parameters.Add("@DatumOd", SqlDbType.Date).Value = imaDatumOd ? (object)datumOd.Date : DBNull.Value;
                                cmd.Parameters.Add("@DatumDo", SqlDbType.Date).Value = imaDatumDo ? (object)datumDo.Date : DBNull.Value;

                                idejaID = Convert.ToInt32(cmd.ExecuteScalar());
                            }

                            foreach (HttpPostedFile slika in slike)
                            {
                                string ekstenzija = Path.GetExtension(slika.FileName).ToLower();
                                string nazivFajla = Guid.NewGuid().ToString() + ekstenzija;
                                string punaPutanja = Path.Combine(folder, nazivFajla);
                                string relativnaPutanja = "~/SlikeIdeja/" + nazivFajla;

                                slika.SaveAs(punaPutanja);
                                sacuvanePutanje.Add(punaPutanja);

                                string upitSlika = "INSERT INTO SlikeIdeja (IdejaID, Putanja) VALUES (@IdejaID, @Putanja)";

                                using (SqlCommand cmdSlika = new SqlCommand(upitSlika, con, trans))
                                {
                                    cmdSlika.Parameters.Add("@IdejaID", SqlDbType.Int).Value = idejaID;
                                    cmdSlika.Parameters.Add("@Putanja", SqlDbType.NVarChar, 260).Value = relativnaPutanja;
                                    cmdSlika.ExecuteNonQuery();
                                }
                            }

                            trans.Commit();
                        }
                        catch
                        {
                            trans.Rollback();
                            throw;
                        }
                    }
                }

                lblPoruka.ForeColor = System.Drawing.Color.DarkGreen;
                lblPoruka.Text = "Tvoja ideja je uspešno poslata! Možeš pratiti njen status na svom profilu.";

                txtNaziv.Text = "";
                txtDestinacija.Text = "";
                txtOpis.Text = "";
                txtBudzet.Text = "";
                txtDatumOd.Text = "";
                txtDatumDo.Text = "";
                ddlVrsta.SelectedIndex = 0;
            }
            catch (Exception)
            {
                foreach (string putanja in sacuvanePutanje)
                {
                    if (File.Exists(putanja))
                    {
                        File.Delete(putanja);
                    }
                }

                lblPoruka.ForeColor = System.Drawing.Color.DarkRed;
                lblPoruka.Text = "Došlo je do greške prilikom slanja. Pokušaj ponovo.";
            }
        }
    }
}
