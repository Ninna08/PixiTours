
<%@ Page Title="Ideje korisnika" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="IdejeAdmin.aspx.cs" Inherits="PixiTours.IdejeAdmin" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <style>
        .ideas-page {
            max-width: 1200px;
            margin: 0 auto;
            padding: 55px 25px 80px;
            color: #f5f0e6;
        }

        .ideas-eyebrow {
            color: #c6a96b;
            text-transform: uppercase;
            letter-spacing: 3px;
            font-size: 11px;
            font-weight: bold;
            margin-bottom: 13px;
        }

        .ideas-page h1 {
            font-family: Georgia, serif;
            font-size: 40px;
            font-weight: normal;
            margin: 0 0 12px;
        }

        .ideas-intro {
            color: #b8c2ba;
            margin-bottom: 30px;
            font-size: 14px;
        }

        .back-link {
            display: inline-block;
            color: #c6a96b;
            text-decoration: none;
            margin-bottom: 30px;
            font-size: 13px;
        }

        .back-link:hover {
            color: #f0d9a5;
        }

        .message {
            display: block;
            margin-bottom: 22px;
            color: #c6a96b;
            font-size: 14px;
        }

        .ideas-list {
            display: grid;
            gap: 22px;
        }

        .idea-card {
            background: #10271e;
            border: 1px solid rgba(198,169,107,.23);
            border-radius: 13px;
            padding: 25px;
        }

        .idea-top {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 15px;
            flex-wrap: wrap;
            border-bottom: 1px solid rgba(198,169,107,.18);
            padding-bottom: 17px;
            margin-bottom: 20px;
        }

        .idea-top h2 {
            font-family: Georgia, serif;
            font-size: 23px;
            font-weight: normal;
            color: #f5f0e6;
            margin: 0;
        }

        .idea-author {
            color: #b8c2ba;
            font-size: 13px;
            margin-top: 7px;
        }

        .idea-status {
            display: inline-block;
            padding: 7px 13px;
            border-radius: 30px;
            font-size: 12px;
            background: rgba(198,169,107,.13);
            color: #e0c78e;
        }

        .idea-content {
            display: grid;
            grid-template-columns: 260px 1fr;
            gap: 25px;
        }

        .idea-image {
            width: 100%;
            height: 210px;
            object-fit: cover;
            border-radius: 9px;
            border: 1px solid rgba(198,169,107,.2);
        }

        .idea-no-image {
            height: 210px;
            border-radius: 9px;
            background: #19372b;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #b8c2ba;
            font-size: 13px;
        }

        .idea-details {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 18px;
        }

        .detail-label {
            display: block;
            color: #aab8ae;
            font-size: 11px;
            text-transform: uppercase;
            letter-spacing: 1px;
            margin-bottom: 7px;
        }

        .detail-value {
            color: #f5f0e6;
            font-size: 14px;
            line-height: 1.6;
            overflow-wrap: anywhere;
        }

        .idea-description {
            margin-top: 22px;
            padding: 16px;
            background: rgba(0,0,0,.13);
            border-radius: 8px;
        }

        .admin-answer {
            margin-top: 22px;
            padding-top: 20px;
            border-top: 1px solid rgba(198,169,107,.18);
        }

        .admin-answer label {
            display: block;
            color: #c6a96b;
            font-size: 13px;
            margin-bottom: 10px;
        }

        .answer-input {
            width: 100%;
            min-height: 90px;
            box-sizing: border-box;
            resize: vertical;
            padding: 13px;
            background: #091c14;
            border: 1px solid rgba(198,169,107,.3);
            border-radius: 7px;
            color: #f5f0e6;
            font-family: inherit;
            font-size: 13px;
        }

        .answer-input:focus {
            outline: none;
            border-color: #c6a96b;
        }

        .idea-actions {
            display: flex;
            gap: 10px;
            margin-top: 16px;
            flex-wrap: wrap;
        }

        .accept-button,
        .reject-button {
            border: none;
            border-radius: 6px;
            padding: 11px 20px;
            cursor: pointer;
            font-size: 13px;
            font-weight: bold;
            transition: .2s;
        }

        .accept-button {
            background: #c6a96b;
            color: #10271e;
        }

        .accept-button:hover {
            background: #e0c78e;
        }

        .reject-button {
            background: transparent;
            color: #e5a99b;
            border: 1px solid #a86d60;
        }

        .reject-button:hover {
            background: rgba(168,109,96,.15);
        }

        .previous-answer {
            margin-top: 18px;
            padding: 14px;
            background: rgba(198,169,107,.08);
            border-left: 2px solid #c6a96b;
            border-radius: 4px;
        }

        .empty-message {
            display: block;
            background: #10271e;
            border: 1px solid rgba(198,169,107,.23);
            border-radius: 12px;
            padding: 35px;
            text-align: center;
            color: #b8c2ba;
        }

        @media (max-width: 750px) {
            .idea-content {
                grid-template-columns: 1fr;
            }

            .idea-image,
            .idea-no-image {
                height: 230px;
            }
        }

        @media (max-width: 500px) {
            .ideas-page {
                padding: 35px 16px 55px;
            }

            .ideas-page h1 {
                font-size: 32px;
            }

            .idea-card {
                padding: 18px;
            }

            .idea-details {
                grid-template-columns: 1fr;
            }
        }
    </style>

</asp:Content>


<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <main class="ideas-page">

        <a href="Administracija.aspx" class="back-link">
            ← Nazad na administraciju
        </a>

        <div class="ideas-eyebrow">
            PixiTours · Administracija
        </div>

        <h1>Ideje korisnika</h1>

        <p class="ideas-intro">
            Pregledajte predloge korisnika, odlučite o njihovom statusu i pošaljite odgovor.
        </p>

        <asp:Label ID="lblPoruka" runat="server" CssClass="message"></asp:Label>

        <asp:Repeater ID="rptIdeje" runat="server"
            OnItemCommand="rptIdeje_ItemCommand">

            <HeaderTemplate>
                <div class="ideas-list">
            </HeaderTemplate>

            <ItemTemplate>

                <div class="idea-card">

                    <div class="idea-top">

                        <div>
                            <h2><%#: Eval("NazivIdeje") %></h2>

                            <div class="idea-author">
                                Predlog korisnika: <%#: Eval("Ime") %> <%#: Eval("Prezime") %>
                                · Poslato: <%# Eval("DatumSlanja", "{0:dd.MM.yyyy. HH:mm}") %>
                            </div>
                        </div>

                        <span class="idea-status">
                            <%#: Eval("Status") %>
                        </span>

                    </div>

                    <div class="idea-content">

                        <div>
                            <asp:Panel ID="pnlSlika" runat="server"
                                Visible='<%# Eval("Putanja") != DBNull.Value && !String.IsNullOrEmpty(Convert.ToString(Eval("Putanja"))) %>'>

                                <asp:Image ID="imgIdeja" runat="server"
                                    CssClass="idea-image"
                                    ImageUrl='<%# ResolveUrl(Convert.ToString(Eval("Putanja"))) %>'
                                    AlternateText="Fotografija ideje" />

                            </asp:Panel>

                            <asp:Panel ID="pnlBezSlike" runat="server"
                                CssClass="idea-no-image"
                                Visible='<%# Eval("Putanja") == DBNull.Value || String.IsNullOrEmpty(Convert.ToString(Eval("Putanja"))) %>'>

                                Korisnik nije dodao fotografiju.

                            </asp:Panel>
                        </div>

                        <div class="idea-details">

                            <div>
                                <span class="detail-label">Destinacija</span>
                                <div class="detail-value"><%#: Eval("Destinacija") %></div>
                            </div>

                            <div>
                                <span class="detail-label">Vrsta putovanja</span>
                                <div class="detail-value"><%#: Eval("VrstaPutovanja") %></div>
                            </div>

                            <div>
                                <span class="detail-label">Budžet</span>
                                <div class="detail-value"><%# Eval("Budzet", "{0:N2}") %> €</div>
                            </div>

                            <div>
                                <span class="detail-label">Datum od</span>
                                <div class="detail-value"><%# Eval("DatumOd", "{0:dd.MM.yyyy.}") %></div>
                            </div>

                            <div>
                                <span class="detail-label">Datum do</span>
                                <div class="detail-value"><%# Eval("DatumDo", "{0:dd.MM.yyyy.}") %></div>
                            </div>

                        </div>

                    </div>

                    <div class="idea-description">
                        <span class="detail-label">Opis putovanja</span>
                        <div class="detail-value"><%#: Eval("Opis") %></div>
                    </div>

                    <asp:Panel ID="pnlPrethodniOdgovor" runat="server"
                        CssClass="previous-answer"
                        Visible='<%# Eval("OdgovorAdministratora") != DBNull.Value && !String.IsNullOrEmpty(Convert.ToString(Eval("OdgovorAdministratora"))) %>'>

                        <span class="detail-label">Prethodni odgovor administratora</span>
                        <div class="detail-value"><%#: Eval("OdgovorAdministratora") %></div>

                    </asp:Panel>

                    <asp:Panel ID="pnlAkcije" runat="server"
                        Visible='<%# Eval("Status").ToString() == "Nova" || Eval("Status").ToString() == "U razmatranju" %>'>

                        <div class="admin-answer">

                            <label for="txtOdgovor">Odgovor korisniku</label>

                            <asp:TextBox ID="txtOdgovor" runat="server"
                                TextMode="MultiLine"
                                CssClass="answer-input"
                                placeholder="Napišite odgovor korisniku...">
                            </asp:TextBox>

                            <div class="idea-actions">

                                <asp:LinkButton ID="btnPrihvati" runat="server"
                                    Text="Prihvati ideju"
                                    CssClass="accept-button"
                                    CommandName="Prihvati"
                                    CommandArgument='<%# Eval("IdejaID") %>'
                                    OnClientClick="return confirm('Da li želite da prihvatite ovu ideju?');">
                                </asp:LinkButton>

                                <asp:LinkButton ID="btnOdbij" runat="server"
                                    Text="Odbij ideju"
                                    CssClass="reject-button"
                                    CommandName="Odbij"
                                    CommandArgument='<%# Eval("IdejaID") %>'
                                    OnClientClick="return confirm('Da li želite da odbijete ovu ideju?');">
                                </asp:LinkButton>

                            </div>

                        </div>

                    </asp:Panel>

                </div>

            </ItemTemplate>

            <FooterTemplate>
                </div>
            </FooterTemplate>

        </asp:Repeater>

        <asp:Panel ID="pnlBezIdeja" runat="server"
            CssClass="empty-message" Visible="false">

            Trenutno nema poslatih ideja korisnika.

        </asp:Panel>

    </main>

</asp:Content>
