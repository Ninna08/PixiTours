
using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace PixiTours
{
    public partial class DetaljiDestinacije : System.Web.UI.Page
    {
        string konekcija = ConfigurationManager.ConnectionStrings["PixiTours"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                UcitajDestinacije();
            }
        }

        private void UcitajDestinacije()
        {
            using (SqlConnection con = new SqlConnection(konekcija))
            {
                string upit = "SELECT DestinacijaID, Naziv, Drzava, Opis, Kultura, Znamenitosti, RazloziZaPosetu, Zanimljivosti FROM Destinacije WHERE Popularna = 1 ORDER BY DestinacijaID";

                using (SqlCommand cmd = new SqlCommand(upit, con))
                {
                    DataTable dt = new DataTable();

                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        da.Fill(dt);
                    }

                    for (int i = 0; i < dt.Rows.Count; i++)
                    {
                        int id = Convert.ToInt32(dt.Rows[i]["DestinacijaID"]);

                        dt.Rows[i]["Naziv"] = dt.Rows[i]["Naziv"].ToString();

                        if (id == 1)
                            dt.Rows[i]["Opis"] = dt.Rows[i]["Opis"].ToString();
                    }

                    dt.Columns.Add("GlavnaSlika", typeof(string));

                    for (int i = 0; i < dt.Rows.Count; i++)
                    {
                        int id = Convert.ToInt32(dt.Rows[i]["DestinacijaID"]);

                        dt.Rows[i]["GlavnaSlika"] = VratiGlavnuSliku(id);
                    }

                    rptDestinacije.DataSource = dt;
                    rptDestinacije.DataBind();

                    pnlNemaDestinacija.Visible = dt.Rows.Count == 0;
                }
            }
        }

        private string VratiGlavnuSliku(int id)
        {
            switch (id)
            {
                case 1:
                    return "https://images.unsplash.com/photo-1570077188670-e3a8d69ac5ff?auto=format&fit=crop&w=1400&q=85";

                case 2:
                    return "https://images.unsplash.com/photo-1552832230-c0197dd311b5?auto=format&fit=crop&w=1400&q=85";

                case 3:
                    return "https://images.unsplash.com/photo-1502602898657-3e91760cbb34?auto=format&fit=crop&w=1400&q=85";

                case 4:
                    return "https://images.unsplash.com/photo-1541432901042-2d8bd64b4a9b?auto=format&fit=crop&w=1400&q=85";

                case 5:
                    return "https://images.unsplash.com/photo-1514282401047-d79a71a590e8?auto=format&fit=crop&w=1400&q=85";

                case 6:
                    return "https://images.unsplash.com/photo-1537996194471-e657df975ab4?auto=format&fit=crop&w=1400&q=85";

                default:
                    return "https://images.unsplash.com/photo-1488646953014-85cb44e25828?auto=format&fit=crop&w=1400&q=85";
            }
        }

        protected void rptDestinacije_ItemDataBound(object sender, RepeaterItemEventArgs e)
        {
            if (e.Item.ItemType == ListItemType.Item ||
                e.Item.ItemType == ListItemType.AlternatingItem)
            {
                DataRowView red = (DataRowView)e.Item.DataItem;

                int destinacijaID = Convert.ToInt32(red["DestinacijaID"]);

                Panel panel = (Panel)e.Item.FindControl("pnlDestination");

                panel.Attributes["id"] = "destinacija-" + destinacijaID;

                Repeater rptSlike = (Repeater)e.Item.FindControl("rptSlike");

                DataTable slike = new DataTable();
                slike.Columns.Add("Putanja", typeof(string));
                slike.Columns.Add("Opis", typeof(string));

                DodajSliku(slike, destinacijaID, 1);
                DodajSliku(slike, destinacijaID, 2);
                DodajSliku(slike, destinacijaID, 3);

                rptSlike.DataSource = slike;
                rptSlike.DataBind();
            }
        }

        private void DodajSliku(DataTable slike, int id, int broj)
        {
            string putanja = VratiGalerijskuSliku(id, broj);
            string opis = "";

            switch (id)
            {
                case 1:
                    opis = broj == 1 ? "Plave kupole i bele kuće" :
                           broj == 2 ? "Pogled na Santorini" : "Ulice Santorinija";
                    break;

                case 2:
                    opis = broj == 1 ? "Koloseum" :
                           broj == 2 ? "Fontana di Trevi" : "Ulice Rima";
                    break;

                case 3:
                    opis = broj == 1 ? "Ajfelova kula" :
                           broj == 2 ? "Ulice Pariza" : "Panorama grada";
                    break;

                case 4:
                    opis = broj == 1 ? "Aja Sofija" :
                           broj == 2 ? "Bosfor" : "Istanbul";
                    break;

                case 5:
                    opis = broj == 1 ? "Bungalovi na vodi" :
                           broj == 2 ? "Tirkizno more" : "Tropska plaža";
                    break;

                case 6:
                    opis = broj == 1 ? "Pirinčane terase" :
                           broj == 2 ? "Balijski hramovi" : "Plaže Balija";
                    break;
            }

            slike.Rows.Add(putanja, opis);
        }

        private string VratiGalerijskuSliku(int id, int broj)
        {
            switch (id)
            {
                case 1:
                    return broj == 1
                        ? "https://images.unsplash.com/photo-1613395877344-13d4a8e0d49e?auto=format&fit=crop&w=800&q=80"
                        : broj == 2
                        ? "https://images.unsplash.com/photo-1570077188670-e3a8d69ac5ff?auto=format&fit=crop&w=800&q=80"
                        : "https://images.unsplash.com/photo-1533105079780-92b9be482077?auto=format&fit=crop&w=800&q=80";

                case 2:
                    return broj == 1
                        ? "https://images.unsplash.com/photo-1552832230-c0197dd311b5?auto=format&fit=crop&w=800&q=80"
                        : broj == 2
                        ? "https://images.unsplash.com/photo-1515542622106-78bda8ba0e5b?auto=format&fit=crop&w=800&q=80"
                        : "https://images.unsplash.com/photo-1525874684015-58379d421a52?auto=format&fit=crop&w=800&q=80";

                case 3:
                    return broj == 1
                        ? "https://images.unsplash.com/photo-1502602898657-3e91760cbb34?auto=format&fit=crop&w=800&q=80"
                        : broj == 2
                        ? "https://images.unsplash.com/photo-1499856871958-5b9627545d1a?auto=format&fit=crop&w=800&q=80"
                        : "https://images.unsplash.com/photo-1508050919630-b135583b29ab?auto=format&fit=crop&w=800&q=80";

                case 4:
                    return broj == 1
                        ? "https://images.unsplash.com/photo-1541432901042-2d8bd64b4a9b?auto=format&fit=crop&w=800&q=80"
                        : broj == 2
                        ? "https://images.unsplash.com/photo-1524231757912-21f4fe3a7200?auto=format&fit=crop&w=800&q=80"
                        : "https://images.unsplash.com/photo-1527838832700-5059252407fa?auto=format&fit=crop&w=800&q=80";

                case 5:
                    return broj == 1
                        ? "https://images.unsplash.com/photo-1514282401047-d79a71a590e8?auto=format&fit=crop&w=800&q=80"
                        : broj == 2
                        ? "https://images.unsplash.com/photo-1500375592092-40eb2168fd21?auto=format&fit=crop&w=800&q=80"
                        : "https://images.unsplash.com/photo-1519046904884-53103b34b206?auto=format&fit=crop&w=800&q=80";

                case 6:
                    return broj == 1
                        ? "https://images.unsplash.com/photo-1537996194471-e657df975ab4?auto=format&fit=crop&w=800&q=80"
                        : broj == 2
                        ? "https://images.unsplash.com/photo-1518548419970-58e3b4079ab2?auto=format&fit=crop&w=800&q=80"
                        : "https://images.unsplash.com/photo-1530789253388-582c481c54b0?auto=format&fit=crop&w=800&q=80";

                default:
                    return "";
            }
        }
    }
}
