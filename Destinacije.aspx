
<%@ Page Title="Destinacije | PixiTours" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Destinacije.aspx.cs" Inherits="PixiTours.Destinacije" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server">
    <meta name="description" content="Otkrijte najlepše destinacije uz PixiTours." />

    <style>
        :root {
            --bg-main: #061c14;
            --bg-card: #0b291e;
            --bg-alt: #0f3829;
            --accent-green: #10b981;
            --accent-green-glow: #34d399;
            --accent-orange: #f59e0b;
            --text-white: #ffffff;
            --text-muted: #a7f3d0;
            --border-color: #134e35;
            --transition: all 0.5s cubic-bezier(0.16, 1, 0.3, 1);
        }

        body {
            background-color: var(--bg-main);
            color: var(--text-white);
            font-family: 'Segoe UI', system-ui, -apple-system, sans-serif;
            overflow-x: hidden;
            margin: 0;
        }

        img {
            max-width: 100%;
            height: auto;
            display: block;
        }

        a {
            text-decoration: none;
            color: inherit;
        }

        .container {
            width: 100%;
            max-width: 1280px;
            margin: 0 auto;
            padding: 0 1.5rem;
            box-sizing: border-box;
        }

        .destinations-page {
            min-height: 80vh;
            padding: 7rem 0;
            background-color: var(--bg-card);
            border-top: 1px solid var(--border-color);
        }

        .page-heading {
            text-align: center;
            max-width: 750px;
            margin: 0 auto 3rem auto;
        }

        .page-heading h1 {
            font-size: clamp(2.3rem, 4vw, 3.5rem);
            font-weight: 800;
            margin: 0 0 1rem 0;
            color: var(--text-white);
        }

        .page-heading h1 span {
            color: var(--accent-green-glow);
        }

        .page-heading p {
            color: var(--text-muted);
            font-size: 1.1rem;
            line-height: 1.7;
            margin: 0;
        }

        .filter-box {
            background: rgba(6, 28, 20, 0.75);
            border: 1px solid var(--border-color);
            border-radius: 18px;
            padding: 1.5rem;
            margin: 0 auto 3rem auto;
            display: grid;
            grid-template-columns: 2fr 1fr 1fr auto;
            gap: 1rem;
            align-items: end;
            box-shadow: 0 10px 30px rgba(0,0,0,0.2);
        }

        .filter-group {
            display: flex;
            flex-direction: column;
            gap: 0.55rem;
        }

        .filter-group label {
            color: var(--text-muted);
            font-size: 0.85rem;
            font-weight: 600;
        }

        .filter-control {
            width: 100%;
            height: 48px;
            box-sizing: border-box;
            padding: 0 1rem;
            border: 1px solid var(--border-color);
            border-radius: 10px;
            background: var(--bg-alt);
            color: var(--text-white);
            font-family: inherit;
            font-size: 0.95rem;
            outline: none;
            transition: var(--transition);
        }

        .filter-control:focus {
            border-color: var(--accent-green-glow);
            box-shadow: 0 0 0 3px rgba(52, 211, 153, 0.12);
        }

        .filter-control option {
            background: var(--bg-card);
            color: var(--text-white);
        }

        .search-button {
            height: 48px;
            padding: 0 1.5rem;
            border: none;
            border-radius: 10px;
            background: var(--accent-green);
            color: #061c14;
            font-size: 0.95rem;
            font-weight: 700;
            cursor: pointer;
            transition: var(--transition);
            white-space: nowrap;
        }

        .search-button:hover {
            background: var(--accent-green-glow);
            transform: translateY(-2px);
        }

        .results-info {
            color: var(--text-muted);
            font-size: 0.95rem;
            margin: 0 0 1.5rem 0;
        }

        .destinations-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 2rem;
        }

        .destination-card {
            position: relative;
            height: 400px;
            border-radius: 20px;
            overflow: hidden;
            border: 1px solid var(--border-color);
            box-shadow: 0 10px 30px rgba(0,0,0,0.5);
            display: block;
        }

        .destination-bg {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.6s cubic-bezier(0.16, 1, 0.3, 1);
        }

        .destination-card:hover .destination-bg {
            transform: scale(1.1);
        }

        .destination-overlay {
            position: absolute;
            bottom: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: linear-gradient(to top, rgba(6, 28, 20, 0.92) 0%, rgba(11, 41, 30, 0.4) 50%, transparent 100%);
            display: flex;
            flex-direction: column;
            justify-content: flex-end;
            padding: 2rem;
            box-sizing: border-box;
            color: var(--text-white);
        }

        .destination-overlay h2 {
            font-size: 1.75rem;
            font-weight: 700;
            margin: 0 0 0.25rem 0;
        }

        .destination-overlay .country {
            color: var(--text-muted);
            font-size: 0.95rem;
            margin-bottom: 0.6rem;
        }

        .destination-overlay .details-link {
            font-size: 0.95rem;
            color: var(--accent-green-glow);
            font-weight: 600;
            opacity: 0;
            transform: translateY(10px);
            transition: var(--transition);
        }

        .destination-card:hover .destination-overlay .details-link {
            opacity: 1;
            transform: translateY(0);
        }

        .no-results {
            text-align: center;
            padding: 3rem 1rem;
            border: 1px solid var(--border-color);
            border-radius: 18px;
            background: rgba(6, 28, 20, 0.5);
            color: var(--text-muted);
        }

        .no-results h2 {
            color: var(--text-white);
            margin-top: 0;
        }

        .error-message {
            display: block;
            color: #fca5a5;
            text-align: center;
            margin: 1rem 0;
        }

        .reveal {
            opacity: 0;
            transform: translateY(35px);
            transition: opacity 0.8s ease-out, transform 0.8s cubic-bezier(0.16, 1, 0.3, 1);
        }

        .reveal.active {
            opacity: 1;
            transform: translateY(0);
        }

        @media (max-width: 950px) {
            .filter-box {
                grid-template-columns: 1fr 1fr;
            }
        }

        @media (max-width: 700px) {
            .destinations-page {
                padding: 5rem 0;
            }

            .destinations-grid {
                grid-template-columns: 1fr;
            }

            .destination-card {
                height: 350px;
            }

            .filter-box {
                grid-template-columns: 1fr;
            }

            .search-button {
                width: 100%;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <section class="destinations-page">
        <div class="container">

            <div class="page-heading reveal">
                <h1>Otkrijte svoje sledeće <span>putovanje</span></h1>
                <p>Od romantičnih evropskih gradova do tropskih ostrva – izaberite destinaciju koja će postati deo vaše sledeće avanture.</p>
            </div>

            <div class="filter-box reveal">

                <div class="filter-group">
                    <label for="<%= txtPretraga.ClientID %>">Pretraga destinacija</label>
                    <asp:TextBox ID="txtPretraga" runat="server"
                        CssClass="filter-control"
                        placeholder="Unesite naziv destinacije ili države..." />
                </div>

                <div class="filter-group">
                    <label for="<%= ddlDrzava.ClientID %>">Filtriraj po državi</label>
                    <asp:DropDownList ID="ddlDrzava" runat="server"
                        CssClass="filter-control"
                        AutoPostBack="true"
                        OnSelectedIndexChanged="ddlDrzava_SelectedIndexChanged">
                    </asp:DropDownList>
                </div>

                <div class="filter-group">
                    <label for="<%= ddlSortiranje.ClientID %>">Sortiraj destinacije</label>
                    <asp:DropDownList ID="ddlSortiranje" runat="server"
                        CssClass="filter-control"
                        AutoPostBack="true"
                        OnSelectedIndexChanged="ddlSortiranje_SelectedIndexChanged">
                        <asp:ListItem Text="Podrazumevano" Value="default" />
                        <asp:ListItem Text="Naziv A–Z" Value="az" />
                        <asp:ListItem Text="Naziv Z–A" Value="za" />
                    </asp:DropDownList>
                </div>

                <asp:Button ID="btnPretraga" runat="server"
                    Text="Pretraži"
                    CssClass="search-button"
                    OnClick="btnPretraga_Click" />

            </div>

            <asp:Label ID="lblGreska" runat="server"
                CssClass="error-message"
                Visible="false" />

            <asp:Label ID="lblBrojRezultata" runat="server"
                CssClass="results-info"
                Visible="false" />

            <asp:Repeater ID="rptDestinacije" runat="server">
                <HeaderTemplate>
                    <div class="destinations-grid">
                </HeaderTemplate>

                <ItemTemplate>
                    <a href='<%# "DetaljiDestinacije.aspx?id=" + Eval("DestinacijaID") %>'
                        class="destination-card reveal">

                        <img src='<%# Eval("Slika") %>'
                            alt='<%# Eval("Naziv") %>'
                            class="destination-bg" />

                        <div class="destination-overlay">
                            <h2><%# Eval("Naziv") %></h2>
                            <div class="country"><%# Eval("Drzava") %></div>
                            <span class="details-link">Pogledaj destinaciju &rarr;</span>
                        </div>

                    </a>
                </ItemTemplate>

                <FooterTemplate>
                    </div>
                </FooterTemplate>
            </asp:Repeater>

            <asp:Panel ID="pnlNemaRezultata" runat="server"
                CssClass="no-results"
                Visible="false">

                <h2>Nema pronađenih destinacija</h2>
                <p>Pokušajte sa drugim nazivom ili izaberite drugu državu.</p>

            </asp:Panel>

        </div>
    </section>

    <script>
        document.addEventListener("DOMContentLoaded", function () {
            function revealOnScroll() {
                const reveals = document.querySelectorAll(".reveal");

                for (let i = 0; i < reveals.length; i++) {
                    let windowHeight = window.innerHeight;
                    let elementTop = reveals[i].getBoundingClientRect().top;

                    if (elementTop < windowHeight - 100) {
                        reveals[i].classList.add("active");
                    }
                }
            }

            window.addEventListener("scroll", revealOnScroll);
            revealOnScroll();
        });
    </script>

</asp:Content>
