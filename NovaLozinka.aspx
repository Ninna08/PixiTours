
<%@ Page Title="Nova lozinka" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="NovaLozinka.aspx.cs" Inherits="PixiTours.NovaLozinka" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@500;600;700&family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet" />

    <style>
        .newpass-section {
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

        .newpass-box {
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

        .newpass-icon {
            font-size: 68px;
            margin-bottom: 12px;
        }

        .newpass-title {
            font-family: 'Playfair Display', serif;
            color: #f4f0e6;
            font-size: 36px;
            margin-bottom: 12px;
        }

        .newpass-title span {
            color: #c6a96b;
        }

        .newpass-description {
            color: #c9c5b8;
            font-size: 15px;
            line-height: 1.7;
            margin-bottom: 28px;
        }

        .newpass-divider {
            width: 75px;
            height: 2px;
            background: #c6a96b;
            margin: 0 auto 30px;
        }

        .newpass-form {
            text-align: left;
        }

        .newpass-label {
            display: block;
            color: #dfc994;
            font-size: 15px;
            margin-bottom: 9px;
        }

        .newpass-input {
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

        .newpass-input:focus {
            border-color: #dfc994;
            box-shadow: 0 0 8px rgba(198, 169, 107, 0.4);
        }

        .newpass-button {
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

        .newpass-button:hover {
            background: #dfc994;
            transform: translateY(-2px);
        }

        .newpass-message {
            display: block;
            color: #dfc994;
            font-size: 14px;
            line-height: 1.7;
            margin-top: 20px;
            text-align: center;
        }

        .newpass-back {
            color: #c9c5b8;
            font-size: 14px;
            margin-top: 28px;
        }

        .newpass-back a {
            color: #dfc994;
            text-decoration: none;
            font-weight: 600;
        }

        .newpass-back a:hover {
            text-decoration: underline;
        }

        @media (max-width: 650px) {
            .newpass-box {
                padding: 35px 25px;
            }

            .newpass-title {
                font-size: 30px;
            }

            .newpass-section {
                background-attachment: scroll;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <section class="newpass-section">
        <div class="newpass-box">

            <div class="newpass-icon">🔑</div>

            <h1 class="newpass-title">Nova <span>lozinka</span></h1>

            <p class="newpass-description">
                Unesite novu lozinku za svoj PixiTours nalog.
            </p>

            <div class="newpass-divider"></div>

            <asp:Panel ID="pnlNovaLozinka" runat="server" CssClass="newpass-form">

                <asp:Label ID="lblLozinka" runat="server"
                    Text="Nova lozinka" CssClass="newpass-label" />

                <asp:TextBox ID="txtLozinka" runat="server"
                    TextMode="Password"
                    CssClass="newpass-input"
                    placeholder="Unesite novu lozinku" />

                <asp:RequiredFieldValidator ID="rfvLozinka" runat="server"
                    ControlToValidate="txtLozinka"
                    ErrorMessage="Unesite novu lozinku."
                    ValidationGroup="NovaLozinka"
                    Display="None" />

                <asp:Label ID="lblPotvrda" runat="server"
                    Text="Potvrdite novu lozinku" CssClass="newpass-label" />

                <asp:TextBox ID="txtPotvrda" runat="server"
                    TextMode="Password"
                    CssClass="newpass-input"
                    placeholder="Ponovite novu lozinku" />

                <asp:RequiredFieldValidator ID="rfvPotvrda" runat="server"
                    ControlToValidate="txtPotvrda"
                    ErrorMessage="Potvrdite novu lozinku."
                    ValidationGroup="NovaLozinka"
                    Display="None" />

                <asp:CompareValidator ID="cvLozinka" runat="server"
                    ControlToValidate="txtPotvrda"
                    ControlToCompare="txtLozinka"
                    ErrorMessage="Lozinke se ne poklapaju."
                    ValidationGroup="NovaLozinka"
                    Display="None" />

                <asp:ValidationSummary ID="vsNovaLozinka" runat="server"
                    ValidationGroup="NovaLozinka"
                    ForeColor="#ffb4a9"
                    DisplayMode="BulletList" />

                <asp:Button ID="btnPromeni" runat="server"
                    Text="Promeni lozinku"
                    CssClass="newpass-button"
                    OnClick="btnPromeni_Click"
                    ValidationGroup="NovaLozinka" />

            </asp:Panel>

            <asp:Label ID="lblPoruka" runat="server"
                CssClass="newpass-message" />

            <div class="newpass-back">
                <a href="Prijava.aspx">← Povratak na prijavu</a>
            </div>

        </div>
    </section>

</asp:Content>
