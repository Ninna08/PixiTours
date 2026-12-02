
<%@ Page Title="Kontakt poruke" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="PorukeAdmin.aspx.cs" Inherits="PixiTours.PorukeAdmin" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .admin-messages {
            max-width: 1100px;
            margin: 50px auto;
            padding: 0 20px 60px;
        }

        .messages-heading {
            text-align: center;
            margin-bottom: 35px;
        }

        .messages-heading h1 {
            color: #173d32;
            font-size: 36px;
            margin-bottom: 10px;
        }

        .messages-heading p {
            color: #777;
            font-size: 15px;
        }

        .back-link {
            display: inline-block;
            color: #b18a45;
            text-decoration: none;
            margin-bottom: 25px;
            font-weight: 600;
        }

        .message-card {
            background: #fff;
            border: 1px solid #e9e3d7;
            border-radius: 14px;
            padding: 25px;
            margin-bottom: 20px;
            box-shadow: 0 5px 18px rgba(0,0,0,0.04);
        }

        .message-top {
            display: flex;
            justify-content: space-between;
            flex-wrap: wrap;
            gap: 10px;
            border-bottom: 1px solid #eee8dc;
            padding-bottom: 15px;
            margin-bottom: 18px;
        }

        .message-top h3 {
            color: #173d32;
            margin: 0;
            font-size: 21px;
        }

        .message-date {
            color: #a4864d;
            font-size: 13px;
        }

        .message-info {
            display: flex;
            flex-wrap: wrap;
            gap: 12px 30px;
            margin-bottom: 18px;
            color: #555;
            font-size: 14px;
        }

        .message-info strong {
            color: #173d32;
        }

        .message-content {
            background: #f8f6f0;
            border-radius: 10px;
            padding: 18px;
            color: #444;
            line-height: 1.7;
            white-space: pre-wrap;
            overflow-wrap: anywhere;
        }

        .empty-messages {
            text-align: center;
            background: #f8f6f0;
            border-radius: 14px;
            padding: 40px 20px;
            color: #777;
        }

        .empty-messages h3 {
            color: #173d32;
        }

        .message-subject {
            color: #a4864d;
            font-weight: 600;
            margin-bottom: 12px;
        }

        @media(max-width: 600px) {
            .messages-heading h1 {
                font-size: 28px;
            }

            .message-card {
                padding: 18px;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <div class="admin-messages">

        <a href="Administracija.aspx" class="back-link">← Nazad na administraciju</a>

        <div class="messages-heading">
            <h1>Kontakt poruke</h1>
            <p>Pregled svih poruka koje su posetioci poslali putem kontakt forme.</p>
        </div>

        <asp:Repeater ID="rptPoruke" runat="server">
            <ItemTemplate>

                <div class="message-card">

                    <div class="message-top">
                        <h3><%#: Eval("ImePrezime") %></h3>

                        <span class="message-date">
                            <%#: Eval("DatumSlanja", "{0:dd.MM.yyyy. HH:mm}") %>
                        </span>
                    </div>

                    <div class="message-info">
                        <span><strong>Email:</strong> <%#: Eval("Email") %></span>

                        <span>
                            <strong>Telefon:</strong>
                            <%#: Eval("Telefon") == DBNull.Value || Eval("Telefon").ToString() == "" ? "Nije naveden" : Eval("Telefon") %>
                        </span>
                    </div>

                    <div class="message-subject">
                        Naslov: <%#: Eval("Naslov") %>
                    </div>

                    <div class="message-content">
                        <%#: Eval("Poruka") %>
                    </div>

                </div>

            </ItemTemplate>
        </asp:Repeater>

        <asp:Panel ID="pnlBezPoruka" runat="server" CssClass="empty-messages" Visible="false">
            <h3>Trenutno nema poruka</h3>
            <p>Kada neko pošalje poruku putem kontakt forme, ona će se pojaviti ovde.</p>
        </asp:Panel>

    </div>

</asp:Content>
