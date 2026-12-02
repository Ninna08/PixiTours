
using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace PixiTours
{
    public partial class Kontakt : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnPosalji_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                string konekcija = ConfigurationManager.ConnectionStrings["PixiTours"].ConnectionString;

                using (SqlConnection con = new SqlConnection(konekcija))
                {
                    string upit = @"INSERT INTO KontaktPoruke
                                    (ImePrezime, Email, Telefon, Naslov, Poruka)
                                    VALUES
                                    (@ImePrezime, @Email, @Telefon, N'Kontakt forma', @Poruka)";

                    using (SqlCommand cmd = new SqlCommand(upit, con))
                    {
                        cmd.Parameters.Add("@ImePrezime", SqlDbType.NVarChar, 120).Value = txtImePrezime.Text.Trim();
                        cmd.Parameters.Add("@Email", SqlDbType.NVarChar, 254).Value = txtEmail.Text.Trim();
                        cmd.Parameters.Add("@Telefon", SqlDbType.NVarChar, 20).Value = txtTelefon.Text.Trim();
                        cmd.Parameters.Add("@Poruka", SqlDbType.NVarChar, 2000).Value = txtPoruka.Text.Trim();

                        try
                        {
                            con.Open();
                            cmd.ExecuteNonQuery();

                            lblPoruka.Text = "Vaša poruka je uspešno poslata! Hvala što ste kontaktirali PixiTours.";
                            lblPoruka.CssClass = "form-message success-message";
                            lblPoruka.Visible = true;

                            txtImePrezime.Text = "";
                            txtEmail.Text = "";
                            txtTelefon.Text = "";
                            txtPoruka.Text = "";
                        }
                        catch (Exception)
                        {
                            lblPoruka.Text = "Došlo je do greške prilikom slanja poruke. Pokušajte ponovo.";
                            lblPoruka.CssClass = "form-message error-message";
                            lblPoruka.Visible = true;
                        }
                    }
                }
            }
        }
    }
}
