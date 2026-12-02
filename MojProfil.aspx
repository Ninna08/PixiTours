
<%@ Page Title="Moj profil | PixiTours" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="MojProfil.aspx.cs" Inherits="PixiTours.MojProfil" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <style>
        .profile-page {
            background: #071b14;
            min-height: 75vh;
            padding: 55px 7%;
            color: #f4f0e6;
        }

        .profile-heading {
            text-align: center;
            margin-bottom: 40px;
        }

        .profile-heading h1 {
            font-family: 'Playfair Display', Georgia, serif;
            font-size: 40px;
            color: #f4f0e6;
            margin-bottom: 10px;
        }

        .profile-heading p {
            color: #bdbfb5;
            font-size: 14px;
        }

        .profile-box {
            max-width: 850px;
            margin: 0 auto 45px;
            background: #10291f;
            border: 1px solid rgba(198, 169, 107, 0.25);
            border-radius: 8px;
            padding: 30px;
        }

        .profile-box h2 {
            font-family: 'Playfair Display', Georgia, serif;
            color: #c6a96b;
            font-size: 25px;
            margin-top: 0;
            margin-bottom: 25px;
        }

        .profile-info {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 22px;
        }

        .profile-field {
            border-bottom: 1px solid rgba(198, 169, 107, 0.2);
            padding-bottom: 12px;
        }

        .profile-label {
            display: block;
            color: #9da99f;
            font-size: 11px;
            text-transform: uppercase;
            letter-spacing: 1px;
            margin-bottom: 7px;
        }

        .profile-value {
            color: #f4f0e6;
            font-size: 14px;
        }

        .my-ideas-heading {
            text-align: center;
            margin-bottom: 30px;
        }

        .my-ideas-heading h2 {
            font-family: 'Playfair Display', Georgia, serif;
            color: #c6a96b;
            font-size: 32px;
        }

        .ideas-list {
            max-width: 950px;
            margin: 0 auto;
        }

        .my-idea-card {
            background: #10291f;
            border: 1px solid rgba(198, 169, 107, 0.25);
            border-radius: 8px;
            padding: 25px;
            margin-bottom: 22px;
        }

        .my-idea-card h3 {
            color: #f4f0e6;
            font-family: 'Playfair Display', Georgia, serif;
            font-size: 24px;
            margin: 0 0 10px;
        }

        .idea-destination {
            color: #c6a96b;
            font-size: 14px;
            margin-bottom: 18px;
        }

        .idea-description {
            color: #c6c9c0;
            font-size: 13px;
            line-height: 1.7;
            margin-bottom: 20px;
        }

        .idea-details {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 15px;
            border-top: 1px solid rgba(198, 169, 107, 0.2);
            padding-top: 18px;
        }

        .detail-label {
            display: block;
            color: #9da99f;
            font-size: 10px;
            text-transform: uppercase;
            letter-spacing: 1px;
            margin-bottom: 6px;
        }

        .detail-value {
            color: #f4f0e6;
            font-size: 13px;
        }

        .idea-status {
            display: inline-block;
            background: rgba(198, 169, 107, 0.15);
            color: #c6a96b;
            padding: 7px 12px;
            border-radius: 4px;
            font-size: 11px;
            margin-bottom: 15px;
        }

        .admin-answer {
            background: #19382a;
            border-left: 3px solid #c6a96b;
            padding: 15px;
            margin-top: 18px;
            color: #e2dfd4;
            font-size: 13px;
            line-height: 1.6;
        }

        .delete-button {
            background: transparent;
            color: #d98b7d;
            border: 1px solid #d98b7d;
            padding: 10px 17px;
            border-radius: 4px;
            cursor: pointer;
            font-family: inherit;
            font-size: 12px;
            margin-top: 20px;
            transition: 0.3s;
        }

        .delete-button:hover {
            background: #d98b7d;
            color: #071b14;
        }

        .new-idea-button {
            display: inline-block;
            background: #c6a96b;
            color: #071b14;
            text-decoration: none;
            padding: 12px 22px;
            border-radius: 4px;
            font-size: 13px;
            font-weight: 700;
            margin-top: 15px;
        }

        .new-idea-button:hover {
            background: #dfc58e;
            color: #071b14;
        }

        .empty-ideas {
            max-width: 650px;
            margin: 0 auto;
            text-align: center;
            background: #10291f;
            border: 1px solid rgba(198, 169, 107, 0.25);
            padding: 40px 25px;
            border-radius: 8px;
        }

        .empty-ideas h3 {
            font-family: 'Playfair Display', Georgia, serif;
            color: #c6a96b;
            font-size: 25px;
        }

        .empty-ideas p {
            color: #bdbfb5;
            font-size: 13px;
            line-height: 1.7;
        }

        .message {
            display: block;
            text-align: center;
            margin: 20px auto;
            color: #c6a96b;
            font-size: 13px;
        }

        @media(max-width: 600px) {
            .profile-page {
                padding: 40px 5%;
            }

            .profile-info,
            .idea-details {
                grid-template-columns: 1fr;
            }

            .profile-heading h1 {
                font-size: 32px;
            }
        }
    </style>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <section class="profile-page">

        <div class="profile-heading">
            <h1>Moj profil</h1>
            <p>Pregledaj svoje podatke i ideje za putovanja.</p>
        </div>

        <div class="profile-box">

            <h2>Moji podaci</h2>

            <div class="profile-info">

                <div class="profile-field">
                    <span class="profile-label">Ime</span>
                    <asp:Label ID="lblIme" runat="server" CssClass="profile-value" />
                </div>

                <div class="profile-field">
                    <span class="profile-label">Prezime</span>
                    <asp:Label ID="lblPrezime" runat="server" CssClass="profile-value" />
                </div>

                <div class="profile-field">
                    <span class="profile-label">Korisničko ime</span>
                    <asp:Label ID="lblKorisnickoIme" runat="server" CssClass="profile-value" />
                </div>

                <div class="profile-field">
                    <span class="profile-label">Email</span>
                    <asp:Label ID="lblEmail" runat="server" CssClass="profile-value" />
                </div>

            </div>

        </div>

        <div class="my-ideas-heading">
            <h2>Moje ideje putovanja</h2>
        </div>

        <asp:Label ID="lblPoruka" runat="server" CssClass="message" />

        <asp:Panel ID="pnlBezIdeja" runat="server" Visible="false" CssClass="empty-ideas">

            <h3>Još nemaš objavljenih ideja</h3>

            <p>
                Podeli svoju prvu ideju za putovanje i inspiriši
                ostale članove PixiTours zajednice.
            </p>

            <a href="MojaIdeja.aspx" class="new-idea-button">
                Podeli svoju ideju
            </a>

        </asp:Panel>

        <div class="ideas-list">

            <asp:Repeater ID="rptIdeje" runat="server" OnItemCommand="rptIdeje_ItemCommand">

                <ItemTemplate>

                    <article class="my-idea-card">

                        <span class="idea-status">
                            <%#: Eval("Status") %>
                        </span>

                        <h3><%#: Eval("NazivIdeje") %></h3>

                        <div class="idea-destination">
                            <%#: Eval("Destinacija") %> · <%#: Eval("VrstaPutovanja") %>
                        </div>

                        <div class="idea-description">
                            <%#: Eval("Opis") %>
                        </div>

                        <div class="idea-details">

                            <div>
                                <span class="detail-label">Budžet</span>
                                <span class="detail-value">
                                    <%# Eval("Budzet", "{0:N0}") %>
                                </span>
                            </div>

                            <div>
                                <span class="detail-label">Period putovanja</span>
                                <span class="detail-value">
                                    <%# Eval("DatumOd", "{0:dd.MM.yyyy}") %>
                                    -
                                    <%# Eval("DatumDo", "{0:dd.MM.yyyy}") %>
                                </span>
                            </div>

                        </div>

                        <asp:Panel ID="pnlOdgovor" runat="server"
                            Visible='<%# !String.IsNullOrWhiteSpace(Convert.ToString(Eval("OdgovorAdministratora"))) %>'
                            CssClass="admin-answer">

                            <strong>Odgovor administratora:</strong>
                            <br />
                            <%#: Eval("OdgovorAdministratora") %>

                        </asp:Panel>

                        <asp:Button
                            ID="btnObrisiIdeju"
                            runat="server"
                            Text="Obriši ideju"
                            CommandName="Obrisi"
                            CommandArgument='<%# Eval("IdejaID") %>'
                            OnClientClick="return confirm('Da li sigurno želiš da obrišeš ovu ideju?');"
                            CssClass="delete-button" />

                    </article>

                </ItemTemplate>

            </asp:Repeater>

        </div>

    </section>

</asp:Content>
