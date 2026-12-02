
<%@ Page Title="PixiTours | Kontakt" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Kontakt.aspx.cs" Inherits="PixiTours.Kontakt" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server">

    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@500;600;700&family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet" />

    <style>
        .contact-page {
            background: #071b14;
            min-height: 100vh;
            padding-bottom: 80px;
            font-family: 'Poppins', sans-serif;
        }

        .contact-hero {
            min-height: 320px;
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
            padding: 65px 20px;
            background:
                linear-gradient(rgba(7, 27, 20, 0.55), rgba(7, 27, 20, 0.92)),
                url('https://images.unsplash.com/photo-1470770841072-f978cf4d019e?auto=format&fit=crop&w=2000&q=90');
            background-size: cover;
            background-position: center;
        }

        .hero-content {
            max-width: 750px;
        }

        .hero-small {
            color: #dfc994;
            text-transform: uppercase;
            letter-spacing: 4px;
            font-size: 12px;
            margin-bottom: 15px;
        }

        .contact-hero h1 {
            font-family: 'Playfair Display', serif;
            font-size: clamp(40px, 6vw, 62px);
            color: #f4f0e6;
            margin: 0 0 15px;
        }

        .contact-hero h1 span {
            color: #c6a96b;
        }

        .contact-hero p {
            color: #dedbd1;
            font-size: 14px;
            line-height: 1.8;
            max-width: 600px;
            margin: 0 auto;
        }

        .gold-line {
            width: 65px;
            height: 2px;
            background: #c6a96b;
            margin: 22px auto 0;
        }

        .contact-container {
            max-width: 1100px;
            margin: -35px auto 0;
            padding: 0 25px;
            position: relative;
            z-index: 2;
        }

        .contact-layout {
            display: grid;
            grid-template-columns: 0.8fr 1.3fr;
            gap: 25px;
        }

        .contact-info {
            background: linear-gradient(145deg, #102b20, #0b2118);
            border: 1px solid rgba(198, 169, 107, 0.35);
            border-radius: 12px;
            padding: 35px 30px;
        }

        .contact-info h2 {
            font-family: 'Playfair Display', serif;
            font-size: 28px;
            color: #f4f0e6;
            margin: 0 0 15px;
        }

        .contact-info > p {
            color: #c9c5b8;
            font-size: 13px;
            line-height: 1.8;
            margin-bottom: 30px;
        }

        .info-item {
            display: flex;
            align-items: center;
            gap: 15px;
            margin-bottom: 22px;
        }

        .info-icon {
            width: 42px;
            height: 42px;
            min-width: 42px;
            display: flex;
            align-items: center;
            justify-content: center;
            border: 1px solid rgba(198, 169, 107, 0.5);
            border-radius: 50%;
            color: #dfc994;
            font-size: 18px;
        }

        .info-text h3 {
            color: #dfc994;
            font-size: 12px;
            margin: 0 0 5px;
        }

        .info-text p {
            color: #c9c5b8;
            font-size: 12px;
            line-height: 1.6;
            margin: 0;
        }

        .contact-form-box {
            background: #f4f0e6;
            border-radius: 12px;
            padding: 38px 40px;
            color: #102b20;
        }

        .form-heading {
            margin-bottom: 25px;
        }

        .form-heading span {
            color: #a58a52;
            text-transform: uppercase;
            font-size: 11px;
            font-weight: 600;
            letter-spacing: 3px;
        }

        .form-heading h2 {
            font-family: 'Playfair Display', serif;
            color: #102b20;
            font-size: 32px;
            margin: 8px 0;
        }

        .form-heading p {
            color: #77766e;
            font-size: 12px;
            line-height: 1.7;
            margin: 0;
        }

        .form-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 16px;
        }

        .form-group {
            margin-bottom: 17px;
        }

        .form-group.full {
            grid-column: 1 / -1;
        }

        .form-group label {
            display: block;
            color: #183d2d;
            font-size: 12px;
            font-weight: 600;
            margin-bottom: 7px;
        }

        .form-input {
            width: 100%;
            padding: 13px 14px;
            border: 1px solid #d8d3c6;
            border-radius: 5px;
            background: #fffefa;
            color: #102b20;
            font-family: 'Poppins', sans-serif;
            font-size: 12px;
            outline: none;
            transition: 0.3s ease;
        }

        .form-input:focus {
            border-color: #b99b5e;
            box-shadow: 0 0 0 3px rgba(198, 169, 107, 0.13);
        }

        .form-input::placeholder {
            color: #aaa69b;
        }

        textarea.form-input {
            min-height: 130px;
            resize: vertical;
        }

        .validation-error {
            display: block;
            color: #a83232;
            font-size: 11px;
            margin-top: 5px;
        }

        .validation-summary {
            color: #a83232;
            font-size: 12px;
            margin-bottom: 15px;
        }

        .send-button {
            width: 100%;
            border: 1px solid #c6a96b;
            background: #c6a96b;
            color: #071b14;
            padding: 15px;
            border-radius: 5px;
            font-family: 'Poppins', sans-serif;
            font-size: 12px;
            font-weight: 600;
            cursor: pointer;
            transition: 0.3s ease;
        }

        .send-button:hover {
            background: #102b20;
            color: #dfc994;
            transform: translateY(-2px);
        }

        .form-message {
            display: block;
            padding: 12px 14px;
            border-radius: 5px;
            font-size: 12px;
            line-height: 1.6;
            margin-bottom: 18px;
        }

        .success-message {
            color: #1d603d;
            background: #e2f1e5;
            border: 1px solid #b9d9c1;
        }

        .error-message {
            color: #922d2d;
            background: #f8e5e5;
            border: 1px solid #e9baba;
        }

        @media (max-width: 800px) {
            .contact-layout {
                grid-template-columns: 1fr;
            }
        }

        @media (max-width: 550px) {
            .contact-form-box {
                padding: 28px 20px;
            }

            .form-grid {
                grid-template-columns: 1fr;
                gap: 0;
            }

            .form-group.full {
                grid-column: auto;
            }

            .form-heading h2 {
                font-size: 28px;
            }
        }
    </style>

</asp:Content>


<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">

    <div class="contact-page">

        <section class="contact-hero">
            <div class="hero-content">

                <div class="hero-small">PixiTours · Tu smo za vas</div>

                <h1>Kontaktirajte <span>nas</span></h1>

                <p>
                    Imate pitanje ili želite da saznate više o našim ponudama?
                    Pošaljite nam poruku i rado ćemo vam pomoći.
                </p>

                <div class="gold-line"></div>

            </div>
        </section>


        <div class="contact-container">

            <div class="contact-layout">

                <div class="contact-info">

                    <h2>Tu smo za vas</h2>

                    <p>
                        Svako dobro putovanje počinje dobrim planom.
                        Javite nam se i zajedno ćemo pronaći odgovore na sva vaša pitanja.
                    </p>

                    <div class="info-item">
                        <div class="info-icon">✉</div>

                        <div class="info-text">
                            <h3>Kontaktirajte nas</h3>
                            <p>Pošaljite nam poruku putem kontakt forme.</p>
                        </div>
                    </div>

                    <div class="info-item">
                        <div class="info-icon">✈</div>

                        <div class="info-text">
                            <h3>Naše ponude</h3>
                            <p>Informišite se o destinacijama i putovanjima.</p>
                        </div>
                    </div>

                    <div class="info-item">
                        <div class="info-icon">♡</div>

                        <div class="info-text">
                            <h3>Vaše mišljenje</h3>
                            <p>Vaši predlozi i pitanja su nam uvek dobrodošli.</p>
                        </div>
                    </div>

                </div>


                <div class="contact-form-box">

                    <div class="form-heading">
                        <span>Pišite nam</span>
                        <h2>Pošaljite poruku</h2>
                        <p>Popunite podatke i ostavite nam svoju poruku.</p>
                    </div>

                    <asp:ValidationSummary ID="vsKontakt" runat="server"
                        ValidationGroup="Kontakt"
                        CssClass="validation-summary"
                        HeaderText="Proverite unete podatke:" />

                    <asp:Label ID="lblPoruka" runat="server"
                        Visible="false"
                        EnableViewState="false" />

                    <div class="form-grid">

                        <div class="form-group">
                            <label for="<%= txtImePrezime.ClientID %>">Ime i prezime</label>

                            <asp:TextBox ID="txtImePrezime" runat="server"
                                CssClass="form-input"
                                MaxLength="120"
                                placeholder="Ime i prezime" />

                            <asp:RequiredFieldValidator ID="rfvImePrezime" runat="server"
                                ControlToValidate="txtImePrezime"
                                ErrorMessage="Unesite ime i prezime."
                                CssClass="validation-error"
                                Display="Dynamic"
                                ValidationGroup="Kontakt" />
                        </div>


                        <div class="form-group">
                            <label for="<%= txtEmail.ClientID %>">Email adresa</label>

                            <asp:TextBox ID="txtEmail" runat="server"
                                CssClass="form-input"
                                TextMode="Email"
                                MaxLength="254"
                                placeholder="primer@email.com" />

                            <asp:RequiredFieldValidator ID="rfvEmail" runat="server"
                                ControlToValidate="txtEmail"
                                ErrorMessage="Unesite email adresu."
                                CssClass="validation-error"
                                Display="Dynamic"
                                ValidationGroup="Kontakt" />

                            <asp:RegularExpressionValidator ID="revEmail" runat="server"
                                ControlToValidate="txtEmail"
                                ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$"
                                ErrorMessage="Unesite ispravnu email adresu."
                                CssClass="validation-error"
                                Display="Dynamic"
                                ValidationGroup="Kontakt" />
                        </div>


                        <div class="form-group full">
                            <label for="<%= txtTelefon.ClientID %>">Broj telefona</label>

                            <asp:TextBox ID="txtTelefon" runat="server"
                                CssClass="form-input"
                                MaxLength="20"
                                placeholder="+381 60 123 4567" />

                            <asp:RequiredFieldValidator ID="rfvTelefon" runat="server"
                                ControlToValidate="txtTelefon"
                                ErrorMessage="Unesite broj telefona."
                                CssClass="validation-error"
                                Display="Dynamic"
                                ValidationGroup="Kontakt" />
                        </div>


                        <div class="form-group full">
                            <label for="<%= txtPoruka.ClientID %>">Vaša poruka</label>

                            <asp:TextBox ID="txtPoruka" runat="server"
                                CssClass="form-input"
                                TextMode="MultiLine"
                                MaxLength="2000"
                                placeholder="Napišite svoju poruku..." />

                            <asp:RequiredFieldValidator ID="rfvPoruka" runat="server"
                                ControlToValidate="txtPoruka"
                                ErrorMessage="Unesite tekst poruke."
                                CssClass="validation-error"
                                Display="Dynamic"
                                ValidationGroup="Kontakt" />
                        </div>

                    </div>


                    <asp:Button ID="btnPosalji" runat="server"
                        Text="✉  POŠALJI PORUKU"
                        CssClass="send-button"
                        OnClick="btnPosalji_Click"
                        ValidationGroup="Kontakt" />

                </div>

            </div>

        </div>

    </div>

</asp:Content>
