
<%@ Page Title="Ponude | PixiTours" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Ponude.aspx.cs" Inherits="PixiTours.Ponude" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server">
    <meta name="description" content="Pogledajte aktuelne turističke ponude agencije PixiTours." />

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

        .offers-page {
            min-height: 80vh;
            padding: 7rem 0;
            background-color: var(--bg-main);
            border-top: 1px solid var(--border-color);
        }

        .page-heading {
            text-align: center;
            max-width: 750px;
            margin: 0 auto 4rem auto;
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

        .offers-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 2.5rem;
        }

        .offer-card {
            background: var(--bg-alt);
            border-radius: 20px;
            overflow: hidden;
            border: 1px solid var(--border-color);
            display: flex;
            flex-direction: column;
            transition: var(--transition);
        }

        .offer-card:hover {
            transform: translateY(-5px);
            border-color: var(--accent-green);
            box-shadow: 0 15px 30px rgba(16, 185, 129, 0.2);
        }

        .offer-image-wrap {
            position: relative;
            height: 240px;
            overflow: hidden;
        }

        .offer-image-wrap img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.6s ease;
        }

        .offer-card:hover .offer-image-wrap img {
            transform: scale(1.05);
        }

        .offer-price-tag {
            position: absolute;
            bottom: 1rem;
            right: 1rem;
            background: var(--accent-orange);
            color: #061c14;
            padding: 0.5rem 1rem;
            border-radius: 50px;
            font-weight: 800;
            font-size: 1.1rem;
            box-shadow: 0 4px 15px rgba(245, 158, 11, 0.4);
        }

        .offer-body {
            padding: 2rem;
            display: flex;
            flex-direction: column;
            flex-grow: 1;
        }

        .offer-meta {
            font-size: 0.85rem;
            font-weight: 600;
            color: var(--accent-green-glow);
            text-transform: uppercase;
            letter-spacing: 0.5px;
            margin-bottom: 0.5rem;
        }

        .offer-body h2 {
            font-size: 1.35rem;
            font-weight: 700;
            margin: 0 0 0.75rem 0;
            color: var(--text-white);
        }

        .offer-body p {
            color: var(--text-muted);
            font-size: 0.95rem;
            margin: 0 0 1.5rem 0;
            flex-grow: 1;
            line-height: 1.6;
        }

        .button {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            padding: 0.75rem 1.75rem;
            border-radius: 50px;
            font-weight: 600;
            font-size: 0.95rem;
            cursor: pointer;
            border: 1px solid var(--border-color);
            transition: var(--transition);
            text-align: center;
            text-decoration: none;
            width: 100%;
            box-sizing: border-box;
            background: var(--bg-card);
            color: var(--text-white);
        }

        .button:hover {
            background: var(--accent-green);
            color: var(--text-white);
            border-color: var(--accent-green);
            font-weight: 700;
        }

        .no-offers {
            text-align: center;
            padding: 50px 20px;
            color: var(--text-muted);
        }

        .no-offers h2 {
            color: var(--text-white);
        }

        .error-message {
            display: block;
            text-align: center;
            color: #ff7777;
            margin-top: 20px;
        }

        .success-message {
            display: block;
            text-align: center;
            color: #34d399;
            margin-top: 20px;
            font-size: 16px;
            font-weight: 600;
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

        @media (max-width: 700px) {
            .offers-page {
                padding: 5rem 0;
            }

            .offers-grid {
                grid-template-columns: 1fr;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <section class="offers-page">
        <div class="container">

            <div class="page-heading reveal">
                <h1>Pronađite svoju sledeću <span>avanturu</span></h1>

                <p>
                    Pažljivo odabrani aranžmani za putovanja koja ćete dugo pamtiti.
                    Izaberite ponudu koja vam najviše odgovara.
                </p>
            </div>

            <div class="offers-grid">

                <asp:Repeater ID="rptPonude" runat="server"
                    OnItemCommand="rptPonude_ItemCommand">

                    <ItemTemplate>

                        <div class="offer-card reveal">

                            <div class="offer-image-wrap">

                                <img src='<%# VratiSliku(Eval("Slika")) %>'
                                    alt='<%#: Eval("NazivPonude") %>'
                                    onerror="this.onerror=null;this.src='https://placehold.co/600x400/0b291e/34d399?text=PixiTours';" />

                                <div class="offer-price-tag">
                                    <%#: Eval("Cena", "{0:N0}") %> €
                                </div>

                            </div>

                            <div class="offer-body">

                                <span class="offer-meta">
                                    <%#: Eval("Destinacija") %> • <%#: Eval("Drzava") %>
                                    • <%#: Eval("BrojDana") %> dana /
                                    <%#: Eval("BrojNocenja") %> noćenja
                                </span>

                                <h2><%#: Eval("NazivPonude") %></h2>

                                <p><%#: Eval("KratakOpis") %></p>

                                <asp:LinkButton ID="btnRezervisi" runat="server"
                                    Text="Rezerviši"
                                    CssClass="button"
                                    CommandName="Rezervisi"
                                    CommandArgument='<%# Eval("PonudaID") %>'
                                    OnClientClick="return pripremiRezervaciju();" />

                            </div>

                        </div>

                    </ItemTemplate>
                </asp:Repeater>

            </div>

            <asp:Panel ID="pnlBezPonuda" runat="server" Visible="false"
                CssClass="no-offers">

                <h2>Trenutno nema dostupnih ponuda</h2>

                <p>
                    Uskoro pripremamo nove aranžmane za vas!
                </p>

            </asp:Panel>

            <asp:HiddenField ID="hfBrojOsoba" runat="server" />

            <asp:Label ID="lblGreska" runat="server"
                CssClass="error-message" />

            <asp:Label ID="lblRezultat" runat="server"
                CssClass="success-message" />

        </div>
    </section>

    <script>
        function pripremiRezervaciju() {

            var prijavljen = <%= (Session["KorisnikID"] != null).ToString().ToLower() %>;

            if (!prijavljen) {
                alert("Morate se prijaviti da biste rezervisali putovanje.");
                return false;
            }

            var broj = prompt("Za koliko osoba želite da rezervišete putovanje?");

            if (broj === null) {
                return false;
            }

            broj = broj.trim();

            if (broj === "" || !/^[0-9]+$/.test(broj) || parseInt(broj, 10) < 1) {
                alert("Unesite ispravan broj osoba.");
                return false;
            }

            document.getElementById("<%= hfBrojOsoba.ClientID %>").value = broj;

            return true;
        }

        document.addEventListener("DOMContentLoaded", function () {

            const reveals = document.querySelectorAll(".reveal");

            function revealOnScroll() {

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
