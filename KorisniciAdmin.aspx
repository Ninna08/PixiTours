
<%@ Page Title="Registrovani korisnici" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="KorisniciAdmin.aspx.cs" Inherits="PixiTours.KorisniciAdmin" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .users-admin {
            max-width: 1100px;
            margin: 45px auto;
            padding: 0 20px 60px;
        }

        .users-heading {
            text-align: center;
            margin-bottom: 35px;
        }

        .users-heading h1 {
            color: #173d32;
            font-size: 35px;
        }

        .users-heading p {
            color: #777;
        }

        .back-link {
            display: inline-block;
            color: #b18a45;
            text-decoration: none;
            font-weight: 600;
            margin-bottom: 25px;
        }

        .users-section {
            background: white;
            border: 1px solid #e9e3d7;
            border-radius: 14px;
            padding: 25px;
            box-shadow: 0 5px 18px rgba(0,0,0,0.04);
        }

        .users-section h2 {
            color: #173d32;
            margin-top: 0;
            margin-bottom: 20px;
        }

        .users-grid-wrapper {
            overflow-x: auto;
        }

        .users-grid {
            width: 100%;
            min-width: 750px;
            border-collapse: collapse;
            font-size: 14px;
        }

        .users-grid th {
            background: #173d32;
            color: white;
            padding: 14px 12px;
            text-align: left;
        }

        .users-grid td {
            padding: 13px 12px;
            border-bottom: 1px solid #eee8dc;
            color: #555;
        }

        .users-grid tr:hover td {
            background: #faf8f3;
        }

        .empty-users {
            text-align: center;
            background: #f8f6f0;
            border-radius: 12px;
            padding: 35px;
            color: #777;
        }

        .message {
            display: block;
            margin-top: 18px;
            color: #173d32;
            font-weight: 600;
        }

        @media(max-width: 600px) {
            .users-heading h1 {
                font-size: 28px;
            }

            .users-section {
                padding: 18px;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <div class="users-admin">

        <a href="Administracija.aspx" class="back-link">← Nazad na administraciju</a>

        <div class="users-heading">
            <h1>Registrovani korisnici</h1>
            <p>Pregled svih korisnika registrovanih na PixiTours sajtu.</p>
        </div>

        <div class="users-section">

            <h2>Lista korisnika</h2>

            <div class="users-grid-wrapper">

                <asp:GridView ID="gvKorisnici" runat="server"
                    CssClass="users-grid"
                    AutoGenerateColumns="false"
                    GridLines="None"
                    EmptyDataText="Trenutno nema registrovanih korisnika.">

                    <Columns>
                        <asp:BoundField DataField="Ime" HeaderText="Ime" />
                        <asp:BoundField DataField="Prezime" HeaderText="Prezime" />
                        <asp:BoundField DataField="KorisnickoIme" HeaderText="Korisničko ime" />
                        <asp:BoundField DataField="Email" HeaderText="Email" />
                        <asp:BoundField DataField="Uloga" HeaderText="Uloga" />
                        <asp:BoundField DataField="DatumRegistracije"
                            HeaderText="Datum registracije"
                            DataFormatString="{0:dd.MM.yyyy.}" />
                        <asp:BoundField DataField="Aktivan" HeaderText="Aktivan" />
                    </Columns>

                </asp:GridView>

            </div>

            <asp:Label ID="lblPoruka" runat="server" CssClass="message" />

        </div>

    </div>

</asp:Content>
