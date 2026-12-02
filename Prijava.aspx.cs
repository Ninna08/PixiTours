
using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Security.Cryptography;
using System.Web.UI;

namespace PixiTours
{
    public partial class Prijava : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnPrijava_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }

            string korisnickoIme = txtKorisnickoIme.Text.Trim();
            string lozinka = txtLozinka.Text;

            string cs = ConfigurationManager.ConnectionStrings["PixiTours"].ConnectionString;

            using (SqlConnection con = new SqlConnection(cs))
            {
                string upit = "SELECT KorisnikID, Ime, Prezime, KorisnickoIme, LozinkaHash, Uloga FROM Korisnici WHERE KorisnickoIme = @KorisnickoIme AND Aktivan = 1";

                SqlCommand cmd = new SqlCommand(upit, con);
                cmd.Parameters.AddWithValue("@KorisnickoIme", korisnickoIme);

                try
                {
                    con.Open();

                    SqlDataReader dr = cmd.ExecuteReader();

                    if (dr.Read())
                    {
                        string sacuvaniHash = dr["LozinkaHash"].ToString();

                        if (ProveriLozinku(lozinka, sacuvaniHash))
                        {
                            Session["KorisnikID"] = dr["KorisnikID"];
                            Session["Ime"] = dr["Ime"].ToString();
                            Session["Prezime"] = dr["Prezime"].ToString();
                            Session["KorisnickoIme"] = dr["KorisnickoIme"].ToString();
                            Session["Uloga"] = dr["Uloga"].ToString();

                            string uloga = dr["Uloga"].ToString();

                            dr.Close();

                            if (uloga == "Administrator")
                            {
                                Response.Redirect("Administracija.aspx");
                            }
                            else
                            {
                                Response.Redirect("Pocetna.aspx");
                            }
                        }
                        else
                        {
                            lblPoruka.Text = "Korisničko ime ili lozinka nisu ispravni.";
                        }
                    }
                    else
                    {
                        lblPoruka.Text = "Korisničko ime ili lozinka nisu ispravni.";
                    }

                    dr.Close();
                }
                catch (Exception)
                {
                    lblPoruka.Text = "Došlo je do greške. Pokušajte ponovo.";
                }
            }
        }

        private bool ProveriLozinku(string lozinka, string sacuvaniHash)
        {
            string[] delovi = sacuvaniHash.Split(':');

            if (delovi.Length != 3)
            {
                return false;
            }

            int iteracije = Convert.ToInt32(delovi[0]);
            byte[] so = Convert.FromBase64String(delovi[1]);
            byte[] stariHash = Convert.FromBase64String(delovi[2]);

            using (Rfc2898DeriveBytes pbkdf2 =
                new Rfc2898DeriveBytes(lozinka, so, iteracije))
            {
                byte[] noviHash = pbkdf2.GetBytes(stariHash.Length);

                int razlika = 0;

                for (int i = 0; i < noviHash.Length; i++)
                {
                    razlika |= noviHash[i] ^ stariHash[i];
                }

                return razlika == 0;
            }
        }
    }
}
