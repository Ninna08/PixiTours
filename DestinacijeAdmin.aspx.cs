
using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.Configuration;

namespace PixiTours
{
    public partial class DestinacijeAdmin : System.Web.UI.Page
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
                UcitajDestinacije();
            }
        }

        protected void btnDodaj_Click(object sender, EventArgs e)
        {
            if (txtNaziv.Text.Trim() == "" ||
                txtDrzava.Text.Trim() == "" ||
                txtKratakOpis.Text.Trim() == "" ||
                txtOpis.Text.Trim() == "" ||
                txtKultura.Text.Trim() == "" ||
                txtZnamenitosti.Text.Trim() == "" ||
                txtRazlozi.Text.Trim() == "" ||
                txtZanimljivosti.Text.Trim() == "" ||
                txtSlika.Text.Trim() == "")
            {
                lblPoruka.Text = "Popuni sva polja.";
                lblPoruka.ForeColor = System.Drawing.Color.Red;
                return;
            }

            try
            {
                using (SqlConnection con = new SqlConnection(konekcija))
                {
                    string upit = @"
                        INSERT INTO Destinacije
                        (Naziv, Drzava, KratakOpis, Opis, Kultura,
                         Znamenitosti, RazloziZaPosetu, Zanimljivosti,
                         GlavnaSlika, Popularna)
                        VALUES
                        (@Naziv, @Drzava, @KratakOpis, @Opis, @Kultura,
                         @Znamenitosti, @Razlozi, @Zanimljivosti,
                         @Slika, @Popularna)";

                    using (SqlCommand cmd = new SqlCommand(upit, con))
                    {
                        cmd.Parameters.AddWithValue("@Naziv", txtNaziv.Text.Trim());
                        cmd.Parameters.AddWithValue("@Drzava", txtDrzava.Text.Trim());
                        cmd.Parameters.AddWithValue("@KratakOpis", txtKratakOpis.Text.Trim());
                        cmd.Parameters.AddWithValue("@Opis", txtOpis.Text.Trim());
                        cmd.Parameters.AddWithValue("@Kultura", txtKultura.Text.Trim());
                        cmd.Parameters.AddWithValue("@Znamenitosti", txtZnamenitosti.Text.Trim());
                        cmd.Parameters.AddWithValue("@Razlozi", txtRazlozi.Text.Trim());
                        cmd.Parameters.AddWithValue("@Zanimljivosti", txtZanimljivosti.Text.Trim());
                        cmd.Parameters.AddWithValue("@Slika", txtSlika.Text.Trim());
                        cmd.Parameters.AddWithValue("@Popularna", cbPopularna.Checked);

                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                }

                OcistiFormu();
                lblPoruka.Text = "Destinacija je uspešno dodata!";
                lblPoruka.ForeColor = System.Drawing.Color.Green;

                UcitajDestinacije();
            }
            catch (Exception)
            {
                lblPoruka.Text = "Došlo je do greške prilikom dodavanja destinacije.";
                lblPoruka.ForeColor = System.Drawing.Color.Red;
            }
        }

        private void UcitajDestinacije()
        {
            using (SqlConnection con = new SqlConnection(konekcija))
            {
                string upit = @"
                    SELECT Naziv, Drzava, KratakOpis, Popularna
                    FROM Destinacije
                    ORDER BY Naziv";

                using (SqlCommand cmd = new SqlCommand(upit, con))
                {
                    DataTable dt = new DataTable();

                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        da.Fill(dt);
                    }

                    rptDestinacije.DataSource = dt;
                    rptDestinacije.DataBind();

                    lblBezDestinacija.Visible = dt.Rows.Count == 0;
                }
            }
        }

        private void OcistiFormu()
        {
            txtNaziv.Text = "";
            txtDrzava.Text = "";
            txtKratakOpis.Text = "";
            txtOpis.Text = "";
            txtKultura.Text = "";
            txtZnamenitosti.Text = "";
            txtRazlozi.Text = "";
            txtZanimljivosti.Text = "";
            txtSlika.Text = "";
            cbPopularna.Checked = false;
        }
    }
}
