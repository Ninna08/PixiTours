
<%@ Page Title="Registracija" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Registracija.aspx.cs" Inherits="PixiTours.Registracija" %>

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

            <h1>Kreirajte <span>nalog</span></h1>

            <p class="register-intro">
                Registrujte se i započnite svoje sledeće
                <br />
                putovanje uz PixiTours.
            </p>

            <div class="register-divider"></div>

            <asp:ValidationSummary ID="vsRegistracija" runat="server"
                CssClass="register-error"
                ValidationGroup="Registracija" />

            <div class="register-group">
                <label>Ime</label>

                <div class="register-input-wrapper">
                    <asp:TextBox ID="txtIme" runat="server"
                        CssClass="register-input"
                        MaxLength="50"
                        placeholder="Ime" />
                </div>

                <asp:RequiredFieldValidator ID="rfvIme" runat="server"
                    ControlToValidate="txtIme"
                    ErrorMessage="Unesite ime."
                    CssClass="register-error"
                    ValidationGroup="Registracija"
                    Display="Dynamic" />

                <asp:RegularExpressionValidator ID="revIme" runat="server"
                    ControlToValidate="txtIme"
                    ValidationExpression="^[a-zA-ZČĆŽŠĐčćžšđ]+$"
                    ErrorMessage="Ime može sadržati samo slova."
                    CssClass="register-error"
                    ValidationGroup="Registracija"
                    Display="Dynamic" />
            </div>

            <div class="register-group">
                <label>Prezime</label>

                <div class="register-input-wrapper">
                    <asp:TextBox ID="txtPrezime" runat="server"
                        CssClass="register-input"
                        MaxLength="50"
                        placeholder="Prezime" />
                </div>

                <asp:RequiredFieldValidator ID="rfvPrezime" runat="server"
                    ControlToValidate="txtPrezime"
                    ErrorMessage="Unesite prezime."
                    CssClass="register-error"
                    ValidationGroup="Registracija"
                    Display="Dynamic" />

                <asp:RegularExpressionValidator ID="revPrezime" runat="server"
                    ControlToValidate="txtPrezime"
                    ValidationExpression="^[a-zA-ZČĆŽŠĐčćžšđ]+$"
                    ErrorMessage="Prezime može sadržati samo slova."
                    CssClass="register-error"
                    ValidationGroup="Registracija"
                    Display="Dynamic" />
            </div>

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
                    ValidationGroup="Registracija"
                    Display="Dynamic" />

                <asp:RegularExpressionValidator ID="revKorisnickoIme" runat="server"
                    ControlToValidate="txtKorisnickoIme"
                    ValidationExpression="^[a-zA-ZČĆŽŠĐčćžšđ0-9_.]{3,30}$"
                    ErrorMessage="Korisničko ime mora imati 3–30 znakova i može sadržati slova, brojeve, tačku i donju crtu."
                    CssClass="register-error"
                    ValidationGroup="Registracija"
                    Display="Dynamic" />
            </div>

            <div class="register-group">
                <label>Email adresa</label>

                <div class="register-input-wrapper">
                    <asp:TextBox ID="txtEmail" runat="server"
                        CssClass="register-input"
                        MaxLength="254"
                        TextMode="Email"
                        placeholder="Email adresa" />
                </div>

                <asp:RequiredFieldValidator ID="rfvEmail" runat="server"
                    ControlToValidate="txtEmail"
                    ErrorMessage="Unesite email adresu."
                    CssClass="register-error"
                    ValidationGroup="Registracija"
                    Display="Dynamic" />

                <asp:RegularExpressionValidator ID="revEmail" runat="server"
                    ControlToValidate="txtEmail"
                    ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$"
                    ErrorMessage="Email adresa nije ispravna."
                    CssClass="register-error"
                    ValidationGroup="Registracija"
                    Display="Dynamic" />
            </div>

            <div class="register-group">
                <label>Lozinka</label>

                <div class="register-input-wrapper">
                    <asp:TextBox ID="txtLozinka" runat="server"
                        CssClass="register-input"
                        TextMode="Password"
                        MaxLength="100"
                        placeholder="Lozinka" />
                </div>

                <asp:RequiredFieldValidator ID="rfvLozinka" runat="server"
                    ControlToValidate="txtLozinka"
                    ErrorMessage="Unesite lozinku."
                    CssClass="register-error"
                    ValidationGroup="Registracija"
                    Display="Dynamic" />

                <asp:RegularExpressionValidator ID="revLozinka" runat="server"
                    ControlToValidate="txtLozinka"
                    ValidationExpression="^(?=.*\S).{8,100}$"
                    ErrorMessage="Lozinka mora imati najmanje 8 znakova i ne sme biti prazna."
                    CssClass="register-error"
                    ValidationGroup="Registracija"
                    Display="Dynamic" />
            </div>

            <div class="register-group">
                <label>Potvrda lozinke</label>

                <div class="register-input-wrapper">
                    <asp:TextBox ID="txtPotvrda" runat="server"
                        CssClass="register-input"
                        TextMode="Password"
                        MaxLength="100"
                        placeholder="Potvrda lozinke" />
                </div>

                <asp:RequiredFieldValidator ID="rfvPotvrda" runat="server"
                    ControlToValidate="txtPotvrda"
                    ErrorMessage="Potvrdite lozinku."
                    CssClass="register-error"
                    ValidationGroup="Registracija"
                    Display="Dynamic" />

                <asp:CompareValidator ID="cvLozinka" runat="server"
                    ControlToValidate="txtPotvrda"
                    ControlToCompare="txtLozinka"
                    ErrorMessage="Lozinke se ne podudaraju."
                    CssClass="register-error"
                    ValidationGroup="Registracija"
                    Display="Dynamic" />
            </div>

            <asp:Button ID="btnRegistracija" runat="server"
                Text="✈  Registruj se"
                CssClass="register-button"
                OnClick="btnRegistracija_Click"
                ValidationGroup="Registracija" />

            <asp:Label ID="lblPoruka" runat="server"
                CssClass="register-message" />

            <div class="register-login">
                <span>Već imate nalog?</span>
                <a href="Prijava.aspx">Prijavite se</a>
            </div>

        </div>

    </section>

</asp:Content>
