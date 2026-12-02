
using System;
using System.Data;
using System.Data.SqlClient;
using System.Security.Cryptography;
using System.Text.RegularExpressions;
using System.Web.Configuration;
using System.Net.Mail;

namespace PixiTours
{
    public partial class Registracija : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnRegistracija_Click(object sender, EventArgs e)
        {
            lblPoruka.Text = "";

            Page.Validate("Registracija");

            if (!Page.IsValid)
            {
                return;
            }

            string ime = txtIme.Text.Trim();
            string prezime = txtPrezime.Text.Trim();
            string korisnickoIme = txtKorisnickoIme.Text.Trim();
            string email = txtEmail.Text.Trim();
            string lozinka = txtLozinka.Text;

            if (!Regex.IsMatch(ime, @"^[\p{L}]+$"))
            {
                lblPoruka.Text = "Ime može sadržati samo slova.";
                return;
            }

            if (!Regex.IsMatch(prezime, @"^[\p{L}]+$"))
            {
                lblPoruka.Text = "Prezime može sadržati samo slova.";
                return;
            }

            if (!Regex.IsMatch(korisnickoIme, @"^[\p{L}0-9_.]{3,30}$"))
            {
                lblPoruka.Text = "Korisničko ime mora imati 3–30 znakova i može sadržati slova, brojeve, tačku i donju crtu.";
                return;
            }

            if (string.IsNullOrWhiteSpace(email) || email.Length > 254)
            {
                lblPoruka.Text = "Email adresa nije ispravna.";
                return;
            }

            try
            {
                MailAddress proveraEmaila = new MailAddress(email);

                if (proveraEmaila.Address != email)
                {
                    lblPoruka.Text = "Email adresa nije ispravna.";
                    return;
                }
            }
            catch
            {
                lblPoruka.Text = "Email adresa nije ispravna.";
                return;
            }

            if (lozinka.Length < 8 || lozinka.Length > 100 || string.IsNullOrWhiteSpace(lozinka))
            {
                lblPoruka.Text = "Lozinka mora imati najmanje 8 znakova.";
                return;
            }

            if (lozinka != txtPotvrda.Text)
            {
                lblPoruka.Text = "Lozinke se ne podudaraju.";
                return;
            }

            string konekcija = WebConfigurationManager.ConnectionStrings["PixiTours"].ConnectionString;

            try
            {
                string lozinkaHash = HashLozinke(lozinka);

                using (SqlConnection con = new SqlConnection(konekcija))
                {
                    string upit = @"INSERT INTO Korisnici
                    (Ime, Prezime, KorisnickoIme, Email, LozinkaHash, Uloga)
                    VALUES
                    (@Ime, @Prezime, @KorisnickoIme, @Email, @LozinkaHash, N'Korisnik')";

                    using (SqlCommand cmd = new SqlCommand(upit, con))
                    {
                        cmd.Parameters.Add("@Ime", SqlDbType.NVarChar, 50).Value = ime;
                        cmd.Parameters.Add("@Prezime", SqlDbType.NVarChar, 50).Value = prezime;
                        cmd.Parameters.Add("@KorisnickoIme", SqlDbType.NVarChar, 50).Value = korisnickoIme;
                        cmd.Parameters.Add("@Email", SqlDbType.NVarChar, 254).Value = email;
                        cmd.Parameters.Add("@LozinkaHash", SqlDbType.NVarChar, 200).Value = lozinkaHash;

                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                }

                Response.Redirect("Prijava.aspx?registracija=uspesna", false);
                Context.ApplicationInstance.CompleteRequest();
            }
            catch (SqlException ex)
            {
                if (ex.Number == 2601 || ex.Number == 2627)
                {
                    lblPoruka.Text = "Korisničko ime ili email adresa već postoje.";
                }
                else
                {
                    lblPoruka.Text = "Došlo je do greške prilikom registracije.";
                }
            }
            catch (Exception)
            {
                lblPoruka.Text = "Došlo je do greške. Pokušajte ponovo.";
            }
        }

        private string HashLozinke(string lozinka)
        {
            byte[] salt = new byte[16];

            using (var generator = RandomNumberGenerator.Create())
            {
                generator.GetBytes(salt);
            }

            using (var pbkdf2 = new Rfc2898DeriveBytes(lozinka, salt, 100000))
            {
                byte[] hash = pbkdf2.GetBytes(32);

                return "100000:" + Convert.ToBase64String(salt) + ":" + Convert.ToBase64String(hash);
            }
        }
    }
}
