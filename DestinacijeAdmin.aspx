
<%@ Page Title="Upravljanje destinacijama" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="DestinacijeAdmin.aspx.cs" Inherits="PixiTours.DestinacijeAdmin" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .admin-container {
            max-width: 1100px;
            margin: 45px auto;
            padding: 20px;
        }

        .admin-title {
            color: #174936;
            font-size: 32px;
            margin-bottom: 10px;
        }

        .admin-subtitle {
            color: #777;
            margin-bottom: 30px;
        }

        .admin-card {
            background: #fff;
            padding: 30px;
            border-radius: 14px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.07);
            margin-bottom: 30px;
        }

        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 18px;
        }

        .form-group {
            display: flex;
            flex-direction: column;
            gap: 7px;
        }

        .form-group.full {
            grid-column: 1 / -1;
        }

        .form-group label {
            color: #174936;
            font-weight: 600;
        }

        .form-control {
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 7px;
            font-family: inherit;
            font-size: 14px;
            width: 100%;
            box-sizing: border-box;
        }

        textarea.form-control {
            min-height: 90px;
            resize: vertical;
        }

        .gold-button {
            background: #b99854;
            color: white;
            border: none;
            padding: 13px 25px;
            border-radius: 7px;
            cursor: pointer;
            font-weight: bold;
            margin-top: 20px;
        }

        .gold-button:hover {
            background: #98783b;
        }

        .message {
            display: block;
            margin-top: 15px;
            font-weight: 600;
        }

        .destination-item {
            border-bottom: 1px solid #eee;
            padding: 18px 0;
        }

        .destination-item h3 {
            color: #174936;
            margin: 0 0 7px;
        }

        .destination-item p {
            color: #777;
            margin: 5px 0;
        }

        .popular {
            color: #b99854;
            font-weight: bold;
        }

        @media(max-width: 650px) {
            .form-grid {
                grid-template-columns: 1fr;
            }
            .form-group.full {
                grid-column: auto;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <div class="admin-container">

        <h1 class="admin-title">Destinacije</h1>
        <p class="admin-subtitle">Dodavanje i pregled turističkih destinacija</p>

        <div class="admin-card">
            <h2>Dodaj novu destinaciju</h2>

            <div class="form-grid">

                <div class="form-group">
                    <label>Naziv destinacije</label>
                    <asp:TextBox ID="txtNaziv" runat="server" CssClass="form-control" />
                </div>

                <div class="form-group">
                    <label>Država</label>
                    <asp:TextBox ID="txtDrzava" runat="server" CssClass="form-control" />
                </div>

                <div class="form-group full">
                    <label>Kratak opis</label>
                    <asp:TextBox ID="txtKratakOpis" runat="server" CssClass="form-control" TextMode="MultiLine" />
                </div>

                <div class="form-group full">
                    <label>Detaljan opis</label>
                    <asp:TextBox ID="txtOpis" runat="server" CssClass="form-control" TextMode="MultiLine" />
                </div>

                <div class="form-group full">
                    <label>Kultura</label>
                    <asp:TextBox ID="txtKultura" runat="server" CssClass="form-control" TextMode="MultiLine" />
                </div>

                <div class="form-group full">
                    <label>Znamenitosti</label>
                    <asp:TextBox ID="txtZnamenitosti" runat="server" CssClass="form-control" TextMode="MultiLine" />
                </div>

                <div class="form-group full">
                    <label>Razlozi za posetu</label>
                    <asp:TextBox ID="txtRazlozi" runat="server" CssClass="form-control" TextMode="MultiLine" />
                </div>

                <div class="form-group full">
                    <label>Zanimljivosti</label>
                    <asp:TextBox ID="txtZanimljivosti" runat="server" CssClass="form-control" TextMode="MultiLine" />
                </div>

                <div class="form-group full">
                    <label>Putanja glavne slike</label>
                    <asp:TextBox ID="txtSlika" runat="server" CssClass="form-control" placeholder="SlikeDestinacija/italija.jpg" />
                </div>

                <div class="form-group full">
                    <asp:CheckBox ID="cbPopularna" runat="server" Text="Popularna destinacija" />
                </div>

            </div>

            <asp:Button ID="btnDodaj" runat="server" Text="Dodaj destinaciju"
                CssClass="gold-button" OnClick="btnDodaj_Click" />

            <asp:Label ID="lblPoruka" runat="server" CssClass="message" />

        </div>

        <div class="admin-card">
            <h2>Dodate destinacije</h2>

            <asp:Repeater ID="rptDestinacije" runat="server">
                <ItemTemplate>
                    <div class="destination-item">
                        <h3><%#: Eval("Naziv") %>, <%#: Eval("Drzava") %></h3>
                        <p><%#: Eval("KratakOpis") %></p>
                        <p class="popular">
                            <%# Convert.ToBoolean(Eval("Popularna")) ? "Popularna destinacija" : "" %>
                        </p>
                    </div>
                </ItemTemplate>
            </asp:Repeater>

            <asp:Label ID="lblBezDestinacija" runat="server"
                Text="Još uvek nema dodatih destinacija." Visible="false" />

        </div>

    </div>

</asp:Content>
