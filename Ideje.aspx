
<%@ Page Title="Ideje putovanja | PixiTours" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Ideje.aspx.cs" Inherits="PixiTours.Ideje" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .ideas-page {
            background: #071b14;
            min-height: 75vh;
            padding: 65px 7%;
            color: #f4f0e6;
        }

        .ideas-heading {
            text-align: center;
            margin-bottom: 45px;
        }

        .ideas-heading .eyebrow {
            color: #c6a96b;
            text-transform: uppercase;
            letter-spacing: 3px;
            font-size: 11px;
            font-weight: 700;
        }

        .ideas-heading h1 {
            font-family: 'Playfair Display', Georgia, serif;
            font-size: 43px;
            font-weight: 600;
            margin: 13px 0;
            color: #f4f0e6;
        }

        .ideas-heading p {
            color: #bdbfb5;
            font-size: 15px;
            line-height: 1.7;
            max-width: 600px;
            margin: 0 auto;
        }

        .new-idea-button {
            display: inline-block;
            margin-top: 25px;
            background: #c6a96b;
            color: #071b14;
            text-decoration: none;
            padding: 12px 23px;
            border-radius: 4px;
            font-size: 13px;
            font-weight: 700;
            transition: 0.3s;
        }

        .new-idea-button:hover {
            background: #dfc58e;
            color: #071b14;
        }

        .ideas-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 28px;
            max-width: 1250px;
            margin: 0 auto;
        }

        .idea-card {
            background: #10291f;
            border: 1px solid rgba(198, 169, 107, 0.22);
            border-radius: 8px;
            overflow: hidden;
            transition: 0.3s;
        }

        .idea-card:hover {
            transform: translateY(-5px);
            border-color: #c6a96b;
        }

        .idea-image {
            width: 100%;
            height: 210px;
            object-fit: cover;
            display: block;
        }

        .idea-no-image {
            height: 210px;
            background: #19382a;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #c6a96b;
            font-family: 'Playfair Display', Georgia, serif;
            font-size: 22px;
        }

        .idea-content {
            padding: 23px;
        }

        .idea-type {
            display: inline-block;
            color: #c6a96b;
            font-size: 10px;
            text-transform: uppercase;
            letter-spacing: 1.5px;
            font-weight: 700;
            margin-bottom: 12px;
        }

        .idea-content h2 {
            font-family: 'Playfair Display', Georgia, serif;
            font-size: 24px;
            color: #f4f0e6;
            margin: 0 0 10px;
        }

        .idea-destination {
            color: #c6a96b;
            font-size: 14px;
            margin-bottom: 17px;
        }

        .idea-description {
            color: #c6c9c0;
            font-size: 13px;
            line-height: 1.7;
            margin-bottom: 20px;
            overflow-wrap: anywhere;
        }

        .idea-details {
            border-top: 1px solid rgba(198, 169, 107, 0.2);
            padding-top: 15px;
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 12px;
        }

        .detail-label {
            color: #9da99f;
            font-size: 10px;
            text-transform: uppercase;
            letter-spacing: 1px;
            display: block;
            margin-bottom: 5px;
        }

        .detail-value {
            color: #f4f0e6;
            font-size: 12px;
        }

        .idea-author {
            border-top: 1px solid rgba(198, 169, 107, 0.2);
            margin-top: 18px;
            padding-top: 15px;
            color: #c6a96b;
            font-size: 12px;
        }

        .empty-ideas {
            text-align: center;
            padding: 55px 20px;
            background: #10291f;
            border: 1px solid rgba(198, 169, 107, 0.2);
            border-radius: 8px;
            max-width: 650px;
            margin: 0 auto;
        }

        .empty-ideas h2 {
            font-family: 'Playfair Display', Georgia, serif;
            color: #c6a96b;
            font-size: 27px;
        }

        .empty-ideas p {
            color: #c6c9c0;
            font-size: 14px;
            line-height: 1.7;
        }

        @media(max-width: 600px) {
            .ideas-page {
                padding: 45px 5%;
            }

            .ideas-heading h1 {
                font-size: 34px;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <section class="ideas-page">

        <div class="ideas-heading">
            <span class="eyebrow">PixiTours zajednica</span>

            <h1>Ideje putovanja</h1>

            <p>
                Svako putovanje počinje jednom idejom.
                Pogledaj predloge drugih putnika, pronađi inspiraciju
                i podeli svoju sledeću avanturu sa nama.
            </p>

            <a href="MojaIdeja.aspx" class="new-idea-button">
                + Podeli svoju ideju
            </a>
        </div>

        <asp:Panel ID="pnlBezIdeja" runat="server" Visible="false" CssClass="empty-ideas">
            <h2>Još nema objavljenih ideja</h2>
            <p>
                Budi prvi koji će podeliti svoju ideju za putovanje
                i inspirisati ostale članove PixiTours zajednice.
            </p>
            <a href="MojaIdeja.aspx" class="new-idea-button">
                Objavi prvu ideju
            </a>
        </asp:Panel>

        <asp:Repeater ID="rptIdeje" runat="server">
            <HeaderTemplate>
                <div class="ideas-grid">
            </HeaderTemplate>

            <ItemTemplate>

                <article class="idea-card">

                    <asp:Image
                        ID="imgIdeja"
                        runat="server"
                        CssClass="idea-image"
                        ImageUrl='<%# ResolveUrl(Convert.ToString(Eval("Putanja"))) %>'
                        Visible='<%# !String.IsNullOrEmpty(Convert.ToString(Eval("Putanja"))) %>' />

                    <asp:Panel ID="pnlBezSlike" runat="server"
                        CssClass="idea-no-image"
                        Visible='<%# String.IsNullOrEmpty(Convert.ToString(Eval("Putanja"))) %>'>
                        PixiTours
                    </asp:Panel>

                    <div class="idea-content">

                        <span class="idea-type">
                            <%#: Eval("VrstaPutovanja") %>
                        </span>

                        <h2><%#: Eval("NazivIdeje") %></h2>

                        <div class="idea-destination">
                            &#9679; <%#: Eval("Destinacija") %>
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

                        <div class="idea-author">
                            Objavio/la: <%#: Eval("Ime") %> <%#: Eval("Prezime") %>
                        </div>

                    </div>

                </article>

            </ItemTemplate>

            <FooterTemplate>
                </div>
            </FooterTemplate>
        </asp:Repeater>

    </section>

</asp:Content>
