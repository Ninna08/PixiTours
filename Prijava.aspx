
<%@ Page Title="Prijava" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Prijava.aspx.cs" Inherits="PixiTours.Prijava" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@500;600;700&family=Poppins:wght@400;500;600&display=swap" rel="stylesheet" />

    <style>

        .register-section {
            min-height: calc(100vh - 76px);
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 65px 20px;

            background-image:
                linear-gradient(rgba(4, 20, 14, 0.18), rgba(4, 20, 14, 0.25)),
                url('https://images.unsplash.com/photo-1501785888041-af3ef285b470?auto=format&fit=crop&w=2000&q=90');

            background-size: cover;
            background-position: center;
            background-attachment: fixed;
        }

        .register-box {
            width: 100%;
            max-width: 650px;
            padding: 38px 65px;

            background: rgba(7, 27, 20, 0.91);
            border: 2px solid #c6a96b;
            border-radius: 20px;

            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.45);
            backdrop-filter: blur(5px);
        }

        .register-icon {
            text-align: center;
            font-size: 76px;
            line-height: 1;
            margin-bottom: 15px;
            filter: drop-shadow(0 0 12px rgba(223, 185, 95, 0.3));
        }

        .register-box h1 {
            color: #f4f0e6;
            text-align: center;
            font-family: 'Playfair Display', Georgia, serif;
            font-size: 48px;
            font-weight: 600;
            margin: 0 0 12px;
        }

        .register-box h1 span {
            color: #dfb85f;
        }

        .register-intro {
            text-align: center;
            color: #f4f0e6;
            margin: 0 auto 26px;
            font-family: 'Poppins', sans-serif;
            font-size: 16px;
            line-height: 1.8;
        }

        .register-divider {
            width: 110px;
            height: 3px;
            background: #dfb85f;
            margin: 0 auto 25px;
        }

        .register-group {
            margin-bottom: 15px;
        }

        .register-group label {
            display: none;
        }

        .register-input-wrapper {
            display: flex;
            align-items: center;
            width: 100%;
            min-height: 67px;
            padding: 0 22px;

            border: 1px solid #c6a96b;
            border-radius: 18px;
            background: rgba(4, 22, 16, 0.55);

            transition: 0.3s;
        }

        .register-input-wrapper:focus-within {
            border-color: #f0cc7c;
            box-shadow: 0 0 12px rgba(198, 169, 107, 0.25);
            background: rgba(4, 22, 16, 0.85);
        }

        .register-input {
            width: 100%;
            min-width: 0;
            padding: 14px 5px;

            border: none;
            outline: none;
            background: transparent;

            color: #f4f0e6;
            font-family: 'Poppins', sans-serif;
            font-size: 16px;
        }

        .register-input::placeholder {
            color: rgba(244, 240, 230, 0.8);
        }

        .forgot-link {
            display: block;
            color: #dfb85f;
            text-align: right;
            font-family: 'Poppins', sans-serif;
            font-size: 13px;
            text-decoration: none;
            margin-top: 12px;
            margin-bottom: 20px;
            transition: 0.3s;
        }

        .forgot-link:hover {
            color: #fff0c4;
            text-decoration: underline;
        }

        .register-button {
            width: 100%;
            padding: 17px;
            margin-top: 9px;

            border: 1px solid #e1bd70;
            border-radius: 18px;

            background: linear-gradient(135deg, #f0d18b, #c6a05a);
            color: #102b20;

            font-family: 'Playfair Display', Georgia, serif;
            font-size: 22px;
            font-weight: 700;

            cursor: pointer;
            transition: 0.3s;
        }

        .register-button:hover {
            background: transparent;
            color: #dfc994;
            transform: translateY(-2px);
            box-shadow: 0 5px 20px rgba(198, 169, 107, 0.2);
        }

        .register-message {
            display: block;
            text-align: center;
            margin-top: 18px;
            font-family: 'Poppins', sans-serif;
            font-size: 14px;
            color: #dfc994;
        }

        .register-login {
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 12px;

            color: #f4f0e6;
            margin-top: 25px;
            font-family: 'Poppins', sans-serif;
            font-size: 16px;
            text-align: center;
        }

        .register-login a {
            color: #dfb85f;
            font-family: 'Playfair Display', Georgia, serif;
            font-weight: 700;
            font-size: 18px;
            text-decoration: none;
            transition: 0.3s;
        }

        .register-login a:hover {
            color: #fff0c4;
            text-decoration: underline;
        }

        .register-error {
            display: block;
            color: #ffaaaa;
            font-family: 'Poppins', sans-serif;
            font-size: 12px;
            margin-top: 5px;
        }

        @media (max-width: 650px) {

            .register-section {
                padding: 35px 15px;
                background-attachment: scroll;
            }

            .register-box {
                padding: 30px 22px;
            }

            .register-box h1 {
                font-size: 35px;
            }

            .register-intro {
                font-size: 14px;
            }

            .register-icon {
                font-size: 60px;
            }

            .register-input-wrapper {
                min-height: 59px;
                padding: 0 15px;
            }

            .register-input {
                font-size: 14px;
            }

            .register-login {
                flex-wrap: wrap;
                font-size: 14px;
            }
        }

    </style>

</asp:Content>


<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <section class="register-section">

        <div class="register-box">

            <div class="register-icon">🌍</div>

            <h1>Dobrodošli <span>nazad</span></h1>

            <p class="register-intro">
                Prijavite se i nastavite svoje sledeće
                <br />
                putovanje uz PixiTours.
            </p>

            <div class="register-divider"></div>

            <asp:ValidationSummary ID="vsPrijava" runat="server"
                CssClass="register-error"
                ValidationGroup="Prijava" />


            <div class="register-group">

                <label>Korisničko ime</label>

                <div class="register-input-wrapper">

                    <asp:TextBox ID="txtKorisnickoIme" runat="server"
                        CssClass="register-input"
                        MaxLength="30"
                        placeholder="Korisničko ime" />

                </div>

                <asp:RequiredFieldValidator ID="rfvKorisnickoIme" runat="server"
                    ControlToValidate="txtKorisnickoIme"
                    ErrorMessage="Unesite korisničko ime."
                    CssClass="register-error"
                    ValidationGroup="Prijava"
                    Display="Dynamic" />

            </div>


            <div class="register-group">

                <label>Lozinka</label>

                <div class="register-input-wrapper">

                    <asp:TextBox ID="txtLozinka" runat="server"
                        TextMode="Password"
                        CssClass="register-input"
                        MaxLength="100"
                        placeholder="Lozinka" />

                </div>

                <asp:RequiredFieldValidator ID="rfvLozinka" runat="server"
                    ControlToValidate="txtLozinka"
                    ErrorMessage="Unesite lozinku."
                    CssClass="register-error"
                    ValidationGroup="Prijava"
                    Display="Dynamic" />

            </div>


            <asp:HyperLink ID="lnkZaboravljenaLozinka" runat="server"
                NavigateUrl="~/ZaboravljenaLozinka.aspx"
                Text="Zaboravili ste lozinku?"
                CssClass="forgot-link" />


            <asp:Button ID="btnPrijava" runat="server"
                Text="✈  Prijavi se"
                CssClass="register-button"
                OnClick="btnPrijava_Click"
                ValidationGroup="Prijava" />


            <asp:Label ID="lblPoruka" runat="server"
                CssClass="register-message" />


            <div class="register-login">
                <span>Nemate nalog?</span>
                <a href="Registracija.aspx">Registrujte se</a>
            </div>

        </div>

    </section>

</asp:Content>
