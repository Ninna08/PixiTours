
using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Security.Cryptography;
using System.Text;
using System.Web;
using System.Web.UI;

namespace PixiTours
{
    public partial class ZaboravljenaLozinka : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnPosalji_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid)
            {
                return;
            }

            string email = txtEmail.Text.Trim();

            string cs = ConfigurationManager.ConnectionStrings["PixiTours"].ConnectionString;

            using (SqlConnection con = new SqlConnection(cs))
            {
                string upit = "SELECT KorisnikID FROM Korisnici WHERE Email = @Email AND Aktivan = 1";

                SqlCommand cmd = new SqlCommand(upit, con);
                cmd.Parameters.AddWithValue("@Email", email);

                try
                {
                    con.Open();

                    object rezultat = cmd.ExecuteScalar();

                    lblPoruka.Text = "Ako postoji aktivan nalog sa ovom email adresom, zahtev za promenu lozinke je kreiran.";

                    if (rezultat != null)
                    {
                        string token = GenerisiToken();
                        string tokenHash = HashToken(token);

                        string upitIzmena = "UPDATE Korisnici SET ResetTokenHash = @TokenHash, ResetTokenIstice = DATEADD(MINUTE, 30, GETDATE()) WHERE KorisnikID = @KorisnikID";

                        SqlCommand cmdIzmena = new SqlCommand(upitIzmena, con);
                        cmdIzmena.Parameters.AddWithValue("@TokenHash", tokenHash);
                        cmdIzmena.Parameters.AddWithValue("@KorisnikID", rezultat);

                        cmdIzmena.ExecuteNonQuery();

                        string link = ResolveUrl("~/NovaLozinka.aspx?token=" + HttpUtility.UrlEncode(token));

                        lnkReset.NavigateUrl = link;
                        lnkReset.Visible = true;
                    }
                    else
                    {
                        lnkReset.Visible = false;
                    }
                }
                catch (Exception)
                {
                    lblPoruka.Text = "Došlo je do greške. Pokušajte ponovo.";
                    lnkReset.Visible = false;
                }
            }
        }

        private string GenerisiToken()
        {
            byte[] podaci = new byte[32];

            using (RandomNumberGenerator generator = RandomNumberGenerator.Create())
            {
                generator.GetBytes(podaci);
            }

            return Convert.ToBase64String(podaci)
                .Replace("+", "-")
                .Replace("/", "_")
                .Replace("=", "");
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
    }
}
