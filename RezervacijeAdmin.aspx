
<%@ Page Title="Rezervacije" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="RezervacijeAdmin.aspx.cs" Inherits="PixiTours.RezervacijeAdmin" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <style>
        .reservations-page {
            max-width: 1250px;
            margin: 0 auto;
            padding: 55px 25px 80px;
            color: #f5f0e6;
        }

        .reservations-eyebrow {
            color: #c6a96b;
            text-transform: uppercase;
            letter-spacing: 3px;
            font-size: 11px;
            font-weight: bold;
            margin-bottom: 13px;
        }

        .reservations-page h1 {
            font-family: Georgia, serif;
            font-size: 40px;
            font-weight: normal;
            margin: 0 0 12px;
        }

        .reservations-intro {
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

        .summary-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 18px;
            margin-bottom: 30px;
        }

        .summary-card {
            background: #10271e;
            border: 1px solid rgba(198,169,107,.23);
            border-radius: 13px;
            padding: 23px;
        }

        .summary-label {
            display: block;
            color: #b8c2ba;
            font-size: 12px;
            text-transform: uppercase;
            letter-spacing: 1px;
            margin-bottom: 10px;
        }

        .summary-number {
            display: block;
            color: #c6a96b;
            font-family: Georgia, serif;
            font-size: 34px;
        }

        .reservation-list {
            display: grid;
            gap: 18px;
        }

        .reservation-card {
            background: #10271e;
            border: 1px solid rgba(198,169,107,.23);
            border-radius: 13px;
            padding: 25px;
        }

        .reservation-top {
            display: flex;
            justify-content: space-between;
            align-items: center;
            gap: 15px;
            flex-wrap: wrap;
            border-bottom: 1px solid rgba(198,169,107,.18);
            padding-bottom: 17px;
            margin-bottom: 20px;
        }

        .reservation-top h2 {
            font-family: Georgia, serif;
            font-size: 22px;
            font-weight: normal;
            color: #f5f0e6;
            margin: 0;
        }

        .reservation-id {
            color: #b8c2ba;
            font-size: 12px;
            margin-top: 7px;
        }

        .reservation-status {
            display: inline-block;
            padding: 7px 13px;
            border-radius: 30px;
            font-size: 12px;
            background: rgba(16,185,129,.13);
            color: #6ee7b7;
        }

        .reservation-details {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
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
            .reservation-details {
                grid-template-columns: repeat(2, 1fr);
            }
        }

        @media (max-width: 500px) {
            .reservations-page {
                padding: 35px 16px 55px;
            }

            .reservations-page h1 {
                font-size: 32px;
            }

            .reservation-details,
            .summary-grid {
                grid-template-columns: 1fr;
            }

            .reservation-card {
                padding: 19px;
            }
        }
    </style>

</asp:Content>


<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <main class="reservations-page">

        <a href="Administracija.aspx" class="back-link">
            ← Nazad na administraciju
        </a>

        <div class="reservations-eyebrow">
            PixiTours · Administracija
        </div>

        <h1>Rezervacije</h1>

        <p class="reservations-intro">
            Pregled svih rezervisanih aranžmana i broja putnika.
        </p>

        <div class="summary-grid">

            <div class="summary-card">
                <span class="summary-label">Ukupno rezervacija</span>
                <asp:Label ID="lblUkupnoRezervacija" runat="server"
                    CssClass="summary-number" Text="0" />
            </div>

            <div class="summary-card">
                <span class="summary-label">Ukupno rezervisanih osoba</span>
                <asp:Label ID="lblUkupnoOsoba" runat="server"
                    CssClass="summary-number" Text="0" />
            </div>

        </div>

        <asp:Label ID="lblPoruka" runat="server" CssClass="message"></asp:Label>

        <asp:Repeater ID="rptRezervacije" runat="server">

            <HeaderTemplate>
                <div class="reservation-list">
            </HeaderTemplate>

            <ItemTemplate>

                <div class="reservation-card">

                    <div class="reservation-top">

                        <div>
                            <h2><%#: Eval("NazivPonude") %></h2>

                            <div class="reservation-id">
                                Rezervacija broj #<%#: Eval("UpitID") %>
                            </div>
                        </div>

                        <span class="reservation-status">
                            <%#: Eval("StatusPrikaz") %>
                        </span>

                    </div>

                    <div class="reservation-details">

                        <div>
                            <span class="detail-label">Ime i prezime</span>
                            <div class="detail-value"><%#: Eval("ImePrezime") %></div>
                        </div>

                        <div>
                            <span class="detail-label">E-mail</span>
                            <div class="detail-value"><%#: Eval("Email") %></div>
                        </div>

                        <div>
                            <span class="detail-label">Broj osoba</span>
                            <div class="detail-value"><%#: Eval("BrojOsoba") %></div>
                        </div>

                        <div>
                            <span class="detail-label">Datum polaska</span>
                            <div class="detail-value"><%# Eval("DatumPolaska", "{0:dd.MM.yyyy.}") %></div>
                        </div>

                        <div>
                            <span class="detail-label">Datum povratka</span>
                            <div class="detail-value"><%# Eval("DatumPovratka", "{0:dd.MM.yyyy.}") %></div>
                        </div>

                        <div>
                            <span class="detail-label">Cena aranžmana</span>
                            <div class="detail-value"><%# Eval("Cena", "{0:N2}") %> €</div>
                        </div>

                        <div>
                            <span class="detail-label">Datum rezervacije</span>
                            <div class="detail-value"><%# Eval("DatumSlanja", "{0:dd.MM.yyyy. HH:mm}") %></div>
                        </div>

                    </div>

                </div>

            </ItemTemplate>

            <FooterTemplate>
                </div>
            </FooterTemplate>

        </asp:Repeater>

        <asp:Panel ID="pnlBezRezervacija" runat="server"
            CssClass="empty-message" Visible="false">

            Trenutno nema rezervisanih aranžmana.

        </asp:Panel>

    </main>

</asp:Content>
