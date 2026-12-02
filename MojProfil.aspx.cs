
using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.Configuration;
using System.Collections.Generic;
using System.IO;

namespace PixiTours
{
    public partial class MojProfil : System.Web.UI.Page
    {
        string konekcija = WebConfigurationManager.ConnectionStrings["PixiTours"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["KorisnikID"] == null)
            {
                Response.Redirect("Prijava.aspx");
                return;
            }

            if (!IsPostBack)
            {
                UcitajPodatke();
                UcitajIdeje();
            }
        }

        private void UcitajPodatke()
        {
            using (SqlConnection con = new SqlConnection(konekcija))
            {
                string upit = @"SELECT Ime, Prezime, KorisnickoIme, Email
                                FROM Korisnici
                                WHERE KorisnikID = @KorisnikID";

                using (SqlCommand cmd = new SqlCommand(upit, con))
                {
                    cmd.Parameters.Add("@KorisnikID", SqlDbType.Int).Value = Convert.ToInt32(Session["KorisnikID"]);

                    con.Open();

                    using (SqlDataReader dr = cmd.ExecuteReader())
                    {
                        if (dr.Read())
                        {
                            lblIme.Text = Server.HtmlEncode(dr["Ime"].ToString());
                            lblPrezime.Text = Server.HtmlEncode(dr["Prezime"].ToString());
                            lblKorisnickoIme.Text = Server.HtmlEncode(dr["KorisnickoIme"].ToString());
                            lblEmail.Text = Server.HtmlEncode(dr["Email"].ToString());
                        }
                        else
                        {
                            Response.Redirect("Prijava.aspx");
                        }
                    }
                }
            }
        }

        private void UcitajIdeje()
        {
            using (SqlConnection con = new SqlConnection(konekcija))
            {
                string upit = @"SELECT IdejaID, NazivIdeje, Destinacija, VrstaPutovanja,
                                Opis, Budzet, DatumOd, DatumDo, Status,
                                OdgovorAdministratora
                                FROM IdejePutovanja
                                WHERE KorisnikID = @KorisnikID
                                ORDER BY DatumSlanja DESC";

                using (SqlCommand cmd = new SqlCommand(upit, con))
                {
                    cmd.Parameters.Add("@KorisnikID", SqlDbType.Int).Value = Convert.ToInt32(Session["KorisnikID"]);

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

        protected void rptIdeje_ItemCommand(object source, System.Web.UI.WebControls.RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "Obrisi")
            {
                int idejaID;

                if (!int.TryParse(Convert.ToString(e.CommandArgument), out idejaID))
                {
                    lblPoruka.Text = "Neispravan podatak o ideji.";
                    return;
                }

                int korisnikID = Convert.ToInt32(Session["KorisnikID"]);

                List<string> slike = new List<string>();
                bool uspesnoObrisano = false;

                using (SqlConnection con = new SqlConnection(konekcija))
                {
                    con.Open();

                    using (SqlTransaction trans = con.BeginTransaction())
                    {
                        try
                        {
                            string upitSlike = @"SELECT SI.Putanja
                                                FROM SlikeIdeja SI
                                                INNER JOIN IdejePutovanja I ON SI.IdejaID = I.IdejaID
                                                WHERE I.IdejaID = @IdejaID
                                                AND I.KorisnikID = @KorisnikID";

                            using (SqlCommand cmd = new SqlCommand(upitSlike, con, trans))
                            {
                                cmd.Parameters.Add("@IdejaID", SqlDbType.Int).Value = idejaID;
                                cmd.Parameters.Add("@KorisnikID", SqlDbType.Int).Value = korisnikID;

                                using (SqlDataReader dr = cmd.ExecuteReader())
                                {
                                    while (dr.Read())
                                    {
                                        slike.Add(dr["Putanja"].ToString());
                                    }
                                }
                            }

                            string obrisiSlike = @"DELETE FROM SlikeIdeja
                                                   WHERE IdejaID = @IdejaID
                                                   AND EXISTS
                                                   (
                                                       SELECT 1
                                                       FROM IdejePutovanja
                                                       WHERE IdejePutovanja.IdejaID = SlikeIdeja.IdejaID
                                                       AND KorisnikID = @KorisnikID
                                                   )";

                            using (SqlCommand cmd = new SqlCommand(obrisiSlike, con, trans))
                            {
                                cmd.Parameters.Add("@IdejaID", SqlDbType.Int).Value = idejaID;
                                cmd.Parameters.Add("@KorisnikID", SqlDbType.Int).Value = korisnikID;
                                cmd.ExecuteNonQuery();
                            }

                            string obrisiIdeju = @"DELETE FROM IdejePutovanja
                                                   WHERE IdejaID = @IdejaID
                                                   AND KorisnikID = @KorisnikID";

                            int obrisano;

                            using (SqlCommand cmd = new SqlCommand(obrisiIdeju, con, trans))
                            {
                                cmd.Parameters.Add("@IdejaID", SqlDbType.Int).Value = idejaID;
                                cmd.Parameters.Add("@KorisnikID", SqlDbType.Int).Value = korisnikID;

                                obrisano = cmd.ExecuteNonQuery();
                            }

                            if (obrisano > 0)
                            {
                                trans.Commit();
                                uspesnoObrisano = true;
                            }
                            else
                            {
                                trans.Rollback();
                            }
                        }
                        catch
                        {
                            trans.Rollback();
                            throw;
                        }
                    }
                }

                if (uspesnoObrisano)
                {
                    string folder = Server.MapPath("~/SlikeIdeja/");

                    foreach (string putanja in slike)
                    {
                        if (putanja.StartsWith("~/SlikeIdeja/", StringComparison.OrdinalIgnoreCase))
                        {
                            string nazivFajla = Path.GetFileName(putanja.Substring("~/SlikeIdeja/".Length));
                            string punaPutanja = Path.Combine(folder, nazivFajla);

                            if (File.Exists(punaPutanja))
                            {
                                File.Delete(punaPutanja);
                            }
                        }
                    }

                    lblPoruka.Text = "Ideja je uspešno obrisana.";
                }
                else
                {
                    lblPoruka.Text = "Ideja nije pronađena ili ne pripada tvom nalogu.";
                }

                UcitajIdeje();
            }
        }
    }
}
