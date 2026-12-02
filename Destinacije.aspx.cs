
using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;

namespace PixiTours
{
    public partial class Destinacije : System.Web.UI.Page
    {
        string konekcija = ConfigurationManager.ConnectionStrings["PixiTours"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                UcitajDrzave();
                UcitajDestinacije();
            }
        }

        private void UcitajDrzave()
        {
            using (SqlConnection con = new SqlConnection(konekcija))
            {
                string upit = "SELECT DISTINCT Drzava FROM Destinacije WHERE Popularna = 1 ORDER BY Drzava";

                using (SqlCommand cmd = new SqlCommand(upit, con))
                {
                    con.Open();

                    ddlDrzava.DataSource = cmd.ExecuteReader();
                    ddlDrzava.DataTextField = "Drzava";
                    ddlDrzava.DataValueField = "Drzava";
                    ddlDrzava.DataBind();

                    ddlDrzava.Items.Insert(0, new ListItem("Sve države", ""));
                }
            }
        }

        private void UcitajDestinacije()
        {
            try
            {
                lblGreska.Visible = false;

                using (SqlConnection con = new SqlConnection(konekcija))
                {
                    string upit = @"
                        SELECT DestinacijaID, Naziv, Drzava
                        FROM Destinacije
                        WHERE Popularna = 1
                        AND (@Pretraga = '' OR Naziv LIKE @Tekst OR Drzava LIKE @Tekst)
                        AND (@Drzava = '' OR Drzava = @Drzava)
                    ";

                    if (ddlSortiranje.SelectedValue == "az")
                    {
                        upit += " ORDER BY Naziv ASC";
                    }
                    else if (ddlSortiranje.SelectedValue == "za")
                    {
                        upit += " ORDER BY Naziv DESC";
                    }
                    else
                    {
                        upit += " ORDER BY DestinacijaID ASC";
                    }

                    using (SqlCommand cmd = new SqlCommand(upit, con))
                    {
                        string pretraga = txtPretraga.Text.Trim();

                        cmd.Parameters.Add("@Pretraga", SqlDbType.NVarChar, 200).Value = pretraga;
                        cmd.Parameters.Add("@Tekst", SqlDbType.NVarChar, 202).Value = "%" + pretraga + "%";
                        cmd.Parameters.Add("@Drzava", SqlDbType.NVarChar, 100).Value = ddlDrzava.SelectedValue;

                        DataTable tabela = new DataTable();

                        using (SqlDataAdapter adapter = new SqlDataAdapter(cmd))
                        {
                            adapter.Fill(tabela);
                        }

                        tabela.Columns.Add("Slika", typeof(string));

                        foreach (DataRow red in tabela.Rows)
                        {
                            int id = Convert.ToInt32(red["DestinacijaID"]);

                            switch (id)
                            {
                                case 1:
                                    red["Slika"] = "https://images.unsplash.com/photo-1570077188670-e3a8d69ac5ff?auto=format&fit=crop&w=800&q=80";
                                    break;

                                case 2:
                                    red["Slika"] = "https://images.unsplash.com/photo-1552832230-c0197dd311b5?auto=format&fit=crop&w=800&q=80";
                                    break;

                                case 3:
                                    red["Slika"] = "https://images.unsplash.com/photo-1502602898657-3e91760cbb34?auto=format&fit=crop&w=800&q=80";
                                    break;

                                case 4:
                                    red["Slika"] = "https://images.unsplash.com/photo-1541432901042-2d8bd64b4a9b?auto=format&fit=crop&w=800&q=80";
                                    break;

                                case 5:
                                    red["Slika"] = "https://images.unsplash.com/photo-1514282401047-d79a71a590e8?auto=format&fit=crop&w=800&q=80";
                                    break;

                                case 6:
                                    red["Slika"] = "https://images.unsplash.com/photo-1537996194471-e657df975ab4?auto=format&fit=crop&w=800&q=80";
                                    break;

                                default:
                                    red["Slika"] = "https://images.unsplash.com/photo-1488646953014-85cb44e25828?auto=format&fit=crop&w=800&q=80";
                                    break;
                            }
                        }

                        rptDestinacije.DataSource = tabela;
                        rptDestinacije.DataBind();

                        pnlNemaRezultata.Visible = tabela.Rows.Count == 0;

                        lblBrojRezultata.Text = "Pronađeno destinacija: " + tabela.Rows.Count;
                        lblBrojRezultata.Visible = true;
                    }
                }
            }
            catch (Exception)
            {
                rptDestinacije.DataSource = null;
                rptDestinacije.DataBind();

                pnlNemaRezultata.Visible = false;
                lblBrojRezultata.Visible = false;

                lblGreska.Text = "Došlo je do greške prilikom učitavanja destinacija. Proverite konekciju sa bazom podataka.";
                lblGreska.Visible = true;
            }
        }

        protected void btnPretraga_Click(object sender, EventArgs e)
        {
            UcitajDestinacije();
        }

        protected void ddlDrzava_SelectedIndexChanged(object sender, EventArgs e)
        {
            UcitajDestinacije();
        }

        protected void ddlSortiranje_SelectedIndexChanged(object sender, EventArgs e)
        {
            UcitajDestinacije();
        }
    }
}
