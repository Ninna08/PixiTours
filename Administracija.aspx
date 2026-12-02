
<%@ Page Title="Administracija" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Administracija.aspx.cs" Inherits="PixiTours.Administracija" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .admin-container {
            max-width: 1100px;
            margin: 60px auto;
            padding: 20px;
        }

        .admin-heading {
            text-align: center;
            margin-bottom: 45px;
        }

        .admin-heading h1 {
            color: #d5b56b;
            font-size: 36px;
            margin-bottom: 12px;
        }

        .admin-heading p {
            color: #d8d2c3;
            font-size: 16px;
        }

        .admin-links {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 25px;
        }

        .admin-link {
            display: flex;
            justify-content: space-between;
            align-items: center;
            min-height: 150px;
            padding: 30px;
            background: #173d32;
            border: 1px solid rgba(213, 181, 107, 0.35);
            border-radius: 14px;
            color: #f5f0e5;
            text-decoration: none;
            transition: 0.3s;
        }

        .admin-link:hover {
            transform: translateY(-5px);
            background: #204c3e;
            border-color: #d5b56b;
            color: #ffffff;
        }

        .admin-icon {
            font-size: 32px;
            margin-bottom: 15px;
        }

        .admin-link strong {
            display: block;
            color: #d5b56b;
            font-size: 21px;
            margin-bottom: 10px;
        }

        .admin-link span {
            display: block;
            color: #e0ddd3;
            font-size: 14px;
            line-height: 1.5;
        }

        .admin-arrow {
            color: #d5b56b;
            font-size: 28px;
            margin-left: 15px;
        }

        @media (max-width: 700px) {
            .admin-links {
                grid-template-columns: 1fr;
            }

            .admin-heading h1 {
                font-size: 28px;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <div class="admin-container">

        <div class="admin-heading">
            <h1>Dobro došli u administraciju</h1>
            <p>Izaberite oblast kojom želite da upravljate.</p>
        </div>

        <div class="admin-links">

            <a href="DestinacijeAdmin.aspx" class="admin-link">
                <div>
                    <div class="admin-icon">✈</div>
                    <strong>Destinacije</strong>
                    <span>Dodavanje i pregled destinacija na sajtu.</span>
                </div>
                <div class="admin-arrow">→</div>
            </a>

            <a href="IdejeAdmin.aspx" class="admin-link">
                <div>
                    <div class="admin-icon">💡</div>
                    <strong>Ideje putovanja</strong>
                    <span>Pregled, prihvatanje i odbijanje ideja korisnika.</span>
                </div>
                <div class="admin-arrow">→</div>
            </a>

            <a href="PorukeAdmin.aspx" class="admin-link">
                <div>
                    <div class="admin-icon">✉</div>
                    <strong>Kontakt poruke</strong>
                    <span>Pregled poruka koje su posetioci poslali putem kontakt forme.</span>
                </div>
                <div class="admin-arrow">→</div>
            </a>

            <a href="KorisniciAdmin.aspx" class="admin-link">
                <div>
                    <div class="admin-icon">♙</div>
                    <strong>Korisnici</strong>
                    <span>Pregled registrovanih korisnika i njihovih podataka.</span>
                </div>
                <div class="admin-arrow">→</div>
            </a>

        </div>

    </div>

</asp:Content>
