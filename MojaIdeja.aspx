
<%@ Page Title="Tvoja ideja | PixiTours" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="MojaIdeja.aspx.cs" Inherits="PixiTours.MojaIdeja" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<style>
    .idea-page {
        max-width: 900px;
        margin: 55px auto;
        padding: 20px;
        color: #102b20;
    }

    .idea-heading {
        text-align: center;
        margin-bottom: 35px;
    }

    .idea-heading h1 {
        font-family: Georgia, serif;
        font-size: 38px;
        color: #102b20;
        margin-bottom: 12px;
    }

    .idea-heading p {
        color: #777;
        font-size: 15px;
    }

    .idea-card {
        background: #fff;
        padding: 40px;
        border-radius: 14px;
        box-shadow: 0 5px 25px rgba(0,0,0,0.07);
    }

    .idea-label {
        display: block;
        font-weight: 600;
        margin-bottom: 8px;
        margin-top: 20px;
    }

    .idea-input {
        width: 100%;
        padding: 13px;
        border: 1px solid #ddd;
        border-radius: 7px;
        font-family: inherit;
        font-size: 14px;
        box-sizing: border-box;
    }

    .idea-input:focus {
        outline: none;
        border-color: #c6a96b;
    }

    .idea-row {
        display: grid;
        grid-template-columns: 1fr 1fr;
        gap: 20px;
    }

    .idea-button {
        background: #102b20;
        color: #fff;
        border: none;
        padding: 15px 30px;
        border-radius: 7px;
        font-size: 15px;
        cursor: pointer;
        margin-top: 30px;
        transition: 0.3s;
    }

    .idea-button:hover {
        background: #c6a96b;
        color: #102b20;
    }

    .idea-message {
        display: block;
        margin-top: 20px;
        font-weight: 600;
    }

    .idea-info {
        background: #f4f0e6;
        padding: 18px;
        border-radius: 8px;
        margin-top: 25px;
        color: #59665d;
        font-size: 14px;
    }

    @media(max-width: 600px) {
        .idea-row {
            grid-template-columns: 1fr;
            gap: 0;
        }

        .idea-card {
            padding: 25px;
        }

        .idea-heading h1 {
            font-size: 30px;
        }
    }
</style>

<div class="idea-page">

    <div class="idea-heading">
        <h1>Kreiraj svoje putovanje</h1>
        <p>Svako nezaboravno putovanje počinje jednom idejom. Podeli svoju sa nama.</p>
    </div>

    <div class="idea-card">

        <asp:Label ID="lblPoruka" runat="server" CssClass="idea-message"></asp:Label>

        <asp:Label runat="server" CssClass="idea-label" Text="Naziv tvoje ideje *"></asp:Label>
        <asp:TextBox ID="txtNaziv" runat="server" CssClass="idea-input" MaxLength="120" placeholder="Npr. Letovanje iz snova"></asp:TextBox>

        <div class="idea-row">
            <div>
                <asp:Label runat="server" CssClass="idea-label" Text="Željena destinacija *"></asp:Label>
                <asp:TextBox ID="txtDestinacija" runat="server" CssClass="idea-input" MaxLength="150" placeholder="Npr. Italija, Grčka..."></asp:TextBox>
            </div>

            <div>
                <asp:Label runat="server" CssClass="idea-label" Text="Vrsta putovanja *"></asp:Label>
                <asp:DropDownList ID="ddlVrsta" runat="server" CssClass="idea-input">
                    <asp:ListItem Text="Izaberi vrstu putovanja" Value="" />
                    <asp:ListItem Text="Letovanje" Value="Letovanje" />
                    <asp:ListItem Text="Zimovanje" Value="Zimovanje" />
                    <asp:ListItem Text="Avanturističko putovanje" Value="Avanturističko" />
                    <asp:ListItem Text="Obilazak grada" Value="Obilazak grada" />
                    <asp:ListItem Text="Priroda i odmor" Value="Priroda i odmor" />
                    <asp:ListItem Text="Drugo" Value="Drugo" />
                </asp:DropDownList>
            </div>
        </div>

        <asp:Label runat="server" CssClass="idea-label" Text="Opiši svoje putovanje *"></asp:Label>
        <asp:TextBox ID="txtOpis" runat="server" CssClass="idea-input" TextMode="MultiLine" Rows="6" MaxLength="2000" placeholder="Kakvo putovanje zamišljaš? Šta bi želeo/la da posetiš i doživiš?"></asp:TextBox>

        <asp:Label runat="server" CssClass="idea-label" Text="Okvirni budžet (RSD)"></asp:Label>
        <asp:TextBox ID="txtBudzet" runat="server" CssClass="idea-input" TextMode="Number" placeholder="Npr. 80000"></asp:TextBox>

        <div class="idea-row">
            <div>
                <asp:Label runat="server" CssClass="idea-label" Text="Datum od"></asp:Label>
                <asp:TextBox ID="txtDatumOd" runat="server" CssClass="idea-input" TextMode="Date"></asp:TextBox>
            </div>

            <div>
                <asp:Label runat="server" CssClass="idea-label" Text="Datum do"></asp:Label>
                <asp:TextBox ID="txtDatumDo" runat="server" CssClass="idea-input" TextMode="Date"></asp:TextBox>
            </div>
        </div>

        <asp:Label runat="server" CssClass="idea-label" Text="Fotografije inspiracije (najviše 5)"></asp:Label>
        <asp:FileUpload ID="fuSlike" runat="server" CssClass="idea-input" AllowMultiple="true" />

        <div class="idea-info">
            Nakon slanja, naš tim će pregledati tvoju ideju. Status predloga moći ćeš da pratiš na svom profilu.
        </div>

        <asp:Button ID="btnPosalji" runat="server" Text="Pošalji svoju ideju" CssClass="idea-button" OnClick="btnPosalji_Click" />

    </div>
</div>

</asp:Content>
