
using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Security.Cryptography;
using System.Text;
using System.Web;

namespace PixiTours
{
    public partial class NovaLozinka : System.Web.UI.Page
    {
        private string token;

        protected void Page_Load(object sender, EventArgs e)
        {
            token = Request.QueryString["token"];

            if (string.IsNullOrEmpty(token) || !ProveriToken(token))
            {
                pnlNovaLozinka.Visible = false;
                lblPoruka.Text = "Link za promenu lozinke nije ispravan ili je istekao. Zatražite novi link.";
            }
        }

        protected void btnPromeni_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }

            token = Request.QueryString["token"];

            if (string.IsNullOrEmpty(token) || !ProveriToken(token))
            {
                pnlNovaLozinka.Visible = false;
                lblPoruka.Text = "Link za promenu lozinke nije ispravan ili je istekao. Zatražite novi link.";
                return;
            }

            string cs = ConfigurationManager.ConnectionStrings["PixiTours"].ConnectionString;

            using (SqlConnection con = new SqlConnection(cs))
            {
                string upit = "UPDATE Korisnici SET LozinkaHash = @LozinkaHash, ResetTokenHash = NULL, ResetTokenIstice = NULL WHERE ResetTokenHash = @TokenHash AND ResetTokenIstice > GETDATE() AND Aktivan = 1";

                SqlCommand cmd = new SqlCommand(upit, con);

                cmd.Parameters.AddWithValue("@LozinkaHash", NapraviHash(txtLozinka.Text));
                cmd.Parameters.AddWithValue("@TokenHash", HashToken(token));

                try
                {
                    con.Open();

                    int rezultat = cmd.ExecuteNonQuery();

                    if (rezultat > 0)
                    {
                        pnlNovaLozinka.Visible = false;
                        lblPoruka.Text = "Vaša lozinka je uspešno promenjena! Sada se možete prijaviti.";
                    }
                    else
                    {
                        pnlNovaLozinka.Visible = false;
                        lblPoruka.Text = "Link za promenu lozinke nije ispravan ili je istekao. Zatražite novi link.";
                    }
                }
                catch (Exception)
                {
                    lblPoruka.Text = "Došlo je do greške. Pokušajte ponovo.";
                }
            }
        }

        private bool ProveriToken(string token)
        {
            string cs = ConfigurationManager.ConnectionStrings["PixiTours"].ConnectionString;

            using (SqlConnection con = new SqlConnection(cs))
            {
                string upit = "SELECT COUNT(*) FROM Korisnici WHERE ResetTokenHash = @TokenHash AND ResetTokenIstice > GETDATE() AND Aktivan = 1";

                SqlCommand cmd = new SqlCommand(upit, con);
                cmd.Parameters.AddWithValue("@TokenHash", HashToken(token));

                con.Open();

                int rezultat = Convert.ToInt32(cmd.ExecuteScalar());

                return rezultat > 0;
            }
        }

        private string HashToken(string token)
        {
            using (SHA256 sha = SHA256.Create())
            {
                byte[] podaci = Encoding.UTF8.GetBytes(token);
                byte[] hash = sha.ComputeHash(podaci);

                StringBuilder rezultat = new StringBuilder();

                for (int i = 0; i < hash.Length; i++)
                {
                    rezultat.Append(hash[i].ToString("x2"));
                }

                return rezultat.ToString();
            }
        }

        private string NapraviHash(string lozinka)
        {
            byte[] so = new byte[16];

            using (RandomNumberGenerator generator = RandomNumberGenerator.Create())
            {
                generator.GetBytes(so);
            }

            int iteracije = 100000;

            using (Rfc2898DeriveBytes pbkdf2 =
                new Rfc2898DeriveBytes(lozinka, so, iteracije))
            {
                byte[] hash = pbkdf2.GetBytes(32);

                return iteracije + ":" +
                    Convert.ToBase64String(so) + ":" +
                    Convert.ToBase64String(hash);
            }
        }
    }
}
