
<%@ Page Title="Zaboravljena lozinka" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ZaboravljenaLozinka.aspx.cs" Inherits="PixiTours.ZaboravljenaLozinka" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@500;600;700&family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet" />

    <style>
        .forgot-section {
            min-height: 82vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 65px 20px;
            background:
                linear-gradient(rgba(4, 20, 14, 0.55), rgba(4, 20, 14, 0.75)),
                url('https://images.unsplash.com/photo-1501785888041-af3ef285b470?auto=format&fit=crop&w=2000&q=90');
            background-size: cover;
            background-position: center;
            background-attachment: fixed;
            font-family: 'Poppins', sans-serif;
        }

        .forgot-box {
            width: 100%;
            max-width: 560px;
            padding: 48px 55px;
            background: rgba(7, 27, 20, 0.93);
            border: 2px solid #c6a96b;
            border-radius: 20px;
            box-shadow: 0 15px 50px rgba(0, 0, 0, 0.4);
            backdrop-filter: blur(8px);
            text-align: center;
        }

        .forgot-icon {
            font-size: 68px;
            margin-bottom: 12px;
        }

        .forgot-title {
            font-family: 'Playfair Display', serif;
            color: #f4f0e6;
            font-size: 36px;
            margin-bottom: 12px;
        }

        .forgot-title span {
            color: #c6a96b;
        }

        .forgot-description {
            color: #c9c5b8;
            font-size: 15px;
            line-height: 1.7;
            margin-bottom: 28px;
        }

        .forgot-divider {
            width: 75px;
            height: 2px;
            background: #c6a96b;
            margin: 0 auto 30px;
        }

        .forgot-form {
            text-align: left;
        }

        .forgot-label {
            display: block;
            color: #dfc994;
            font-size: 15px;
            margin-bottom: 9px;
        }

        .forgot-input {
            width: 100%;
            box-sizing: border-box;
            padding: 15px 17px;
            margin-bottom: 22px;
            border: 1px solid rgba(198, 169, 107, 0.6);
            border-radius: 9px;
            background: rgba(244, 240, 230, 0.96);
            color: #102b20;
            font-family: 'Poppins', sans-serif;
            font-size: 16px;
            outline: none;
        }

        .forgot-input:focus {
            border-color: #dfc994;
            box-shadow: 0 0 8px rgba(198, 169, 107, 0.4);
        }

        .forgot-button {
            width: 100%;
            padding: 16px;
            border: 1px solid #c6a96b;
            border-radius: 9px;
            background: #c6a96b;
            color: #071b14;
            font-family: 'Poppins', sans-serif;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: 0.3s;
        }

        .forgot-button:hover {
            background: #dfc994;
            transform: translateY(-2px);
        }

        .forgot-message {
            display: block;
            color: #dfc994;
            font-size: 14px;
            line-height: 1.7;
            margin-top: 20px;
            text-align: center;
        }

        .reset-link {
            display: block;
            margin-top: 15px;
            padding: 13px;
            border: 1px solid #c6a96b;
            border-radius: 9px;
            color: #dfc994;
            text-decoration: none;
            overflow-wrap: anywhere;
            font-size: 14px;
        }

        .reset-link:hover {
            background: rgba(198, 169, 107, 0.12);
        }

        .forgot-back {
            color: #c9c5b8;
            font-size: 14px;
            margin-top: 28px;
        }

        .forgot-back a {
            color: #dfc994;
            text-decoration: none;
            font-weight: 600;
        }

        .forgot-back a:hover {
            text-decoration: underline;
        }

        @media (max-width: 650px) {
            .forgot-box {
                padding: 35px 25px;
            }

            .forgot-title {
                font-size: 30px;
            }

            .forgot-section {
                background-attachment: scroll;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <section class="forgot-section">
        <div class="forgot-box">

            <div class="forgot-icon">🔐</div>

            <h1 class="forgot-title">Zaboravljena <span>lozinka?</span></h1>

            <p class="forgot-description">
                Ne brinite! Unesite email adresu povezanu sa vašim nalogom
                i omogućićemo vam da postavite novu lozinku.
            </p>

            <div class="forgot-divider"></div>

            <div class="forgot-form">

                <asp:Label ID="lblEmail" runat="server"
                    Text="Email adresa" CssClass="forgot-label" />

                <asp:TextBox ID="txtEmail" runat="server"
                    TextMode="Email"
                    CssClass="forgot-input"
                    placeholder="Unesite email adresu" />

                <asp:RequiredFieldValidator ID="rfvEmail" runat="server"
                    ControlToValidate="txtEmail"
                    ErrorMessage="Unesite email adresu."
                    ValidationGroup="Reset"
                    Display="None" />

                <asp:RegularExpressionValidator ID="revEmail" runat="server"
                    ControlToValidate="txtEmail"
                    ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$"
                    ErrorMessage="Unesite ispravnu email adresu."
                    ValidationGroup="Reset"
                    Display="None" />

                <asp:ValidationSummary ID="vsReset" runat="server"
                    ValidationGroup="Reset"
                    ForeColor="#ffb4a9"
                    DisplayMode="BulletList" />

                <asp:Button ID="btnPosalji" runat="server"
                    Text="Pošalji zahtev"
                    CssClass="forgot-button"
                    OnClick="btnPosalji_Click"
                    ValidationGroup="Reset" />

                <asp:Label ID="lblPoruka" runat="server"
                    CssClass="forgot-message" />

                <asp:HyperLink ID="lnkReset" runat="server"
                    CssClass="reset-link"
                    Visible="false"
                    Text="Otvori stranicu za promenu lozinke" />

            </div>

            <div class="forgot-back">
                <a href="Prijava.aspx">← Povratak na prijavu</a>
            </div>

        </div>
    </section>

</asp:Content>
