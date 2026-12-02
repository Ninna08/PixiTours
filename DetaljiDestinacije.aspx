
<%@ Page Title="Destinacije | PixiTours" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="DetaljiDestinacije.aspx.cs" Inherits="PixiTours.DetaljiDestinacije" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server">
    <meta name="description" content="Upoznajte najlepše destinacije uz PixiTours." />

    <style>
        .details-page {
            background: #061c14;
            color: #fff;
        }

        .details-intro {
            text-align: center;
            padding: 75px 20px 55px;
            background: #0b291e;
        }

        .details-intro h1 {
            font-size: clamp(30px, 4vw, 48px);
            margin: 0 0 15px;
        }

        .details-intro h1 span {
            color: #34d399;
        }

        .details-intro p {
            color: #a7f3d0;
            font-size: 17px;
            line-height: 1.7;
            max-width: 750px;
            margin: auto;
        }

        .destination-section {
            min-height: 100vh;
            padding: 80px 6%;
            box-sizing: border-box;
            border-bottom: 1px solid #134e35;
            scroll-margin-top: 75px;
        }

        .destination-content {
            max-width: 1150px;
            margin: auto;
        }

        .destination-hero {
            height: 450px;
            position: relative;
            overflow: hidden;
            border-radius: 20px;
            margin-bottom: 45px;
            background: #0b291e;
        }

        .destination-hero img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            display: block;
        }

        .hero-overlay {
            position: absolute;
            inset: 0;
            background: linear-gradient(to top, rgba(0,0,0,.85), transparent 75%);
            display: flex;
            flex-direction: column;
            justify-content: flex-end;
            padding: 45px;
            box-sizing: border-box;
        }

        .hero-overlay h2 {
            font-size: clamp(35px, 5vw, 58px);
            margin: 0 0 10px;
        }

        .hero-overlay span {
            color: #34d399;
            font-size: 18px;
            font-weight: 600;
        }

        .destination-description {
            font-size: 17px;
            line-height: 1.9;
            color: #d8e7df;
            margin-bottom: 40px;
        }

        .destination-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 25px;
            margin-bottom: 45px;
        }

        .info-card {
            background: #0b291e;
            border: 1px solid #134e35;
            border-radius: 15px;
            padding: 28px;
        }

        .info-card h3 {
            color: #34d399;
            font-size: 22px;
            margin: 0 0 15px;
        }

        .info-card p {
            color: #d8e7df;
            line-height: 1.8;
            margin: 0;
            white-space: pre-line;
        }

        .gallery-title {
            color: #d5b56b;
            font-size: 30px;
            margin-bottom: 25px;
            text-align: center;
        }

        .destination-gallery {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 18px;
        }

        .gallery-item {
            overflow: hidden;
            border-radius: 14px;
            height: 230px;
            background: #0b291e;
        }

        .gallery-item img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform .5s;
        }

        .gallery-item:hover img {
            transform: scale(1.08);
        }

        .gallery-caption {
            color: #a7f3d0;
            font-size: 13px;
            margin-top: 8px;
            text-align: center;
        }

        .back-link {
            display: inline-block;
            margin-top: 35px;
            color: #34d399;
            font-weight: 600;
            text-decoration: none;
        }

        .back-link:hover {
            color: #d5b56b;
        }

        .no-destinations {
            text-align: center;
            padding: 80px 20px;
            color: #a7f3d0;
        }

        @media(max-width: 750px) {
            .destination-section {
                padding: 45px 5%;
            }

            .destination-hero {
                height: 330px;
            }

            .hero-overlay {
                padding: 25px;
            }

            .destination-grid {
                grid-template-columns: 1fr;
            }

            .destination-gallery {
                grid-template-columns: 1fr;
            }

            .gallery-item {
                height: 250px;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <div class="details-page">

        <div class="details-intro">
            <h1>Upoznajte naše <span>destinacije</span></h1>
            <p>
                Svako putovanje krije svoju priču. Otkrijte posebnosti,
                kulturu i najlepša mesta destinacija koje smo izdvojili za vas.
            </p>
        </div>

        <asp:Repeater ID="rptDestinacije" runat="server"
            OnItemDataBound="rptDestinacije_ItemDataBound">

            <ItemTemplate>

                <asp:Panel ID="pnlDestination" runat="server"
                    CssClass="destination-section">

                    <div class="destination-content">

                        <div class="destination-hero">
                            <img src='<%# Eval("GlavnaSlika") %>'
                                 alt='<%# Eval("Naziv") %>' />

                            <div class="hero-overlay">
                                <h2><%# Eval("Naziv") %></h2>
                                <span><%# Eval("Drzava") %></span>
                            </div>
                        </div>

                        <div class="destination-description">
                            <%# Eval("Opis") %>
                        </div>

                        <div class="destination-grid">

                            <div class="info-card">
                                <h3>Kultura i tradicija</h3>
                                <p><%# Eval("Kultura") %></p>
                            </div>

                            <div class="info-card">
                                <h3>Šta posetiti?</h3>
                                <p><%# Eval("Znamenitosti") %></p>
                            </div>

                            <div class="info-card">
                                <h3>Zašto posetiti?</h3>
                                <p><%# Eval("RazloziZaPosetu") %></p>
                            </div>

                            <div class="info-card">
                                <h3>Zanimljivosti</h3>
                                <p><%# Eval("Zanimljivosti") %></p>
                            </div>

                        </div>

                        <h3 class="gallery-title">Galerija fotografija</h3>

                        <div class="destination-gallery">

                            <asp:Repeater ID="rptSlike" runat="server">
                                <ItemTemplate>

                                    <div>
                                        <div class="gallery-item">
                                            <img src='<%# Eval("Putanja") %>'
                                                 alt='<%# Eval("Opis") %>' />
                                        </div>

                                        <div class="gallery-caption">
                                            <%# Eval("Opis") %>
                                        </div>
                                    </div>

                                </ItemTemplate>
                            </asp:Repeater>

                        </div>

                        <a href="Destinacije.aspx" class="back-link">
                            ← Nazad na sve destinacije
                        </a>

                    </div>

                </asp:Panel>

            </ItemTemplate>

        </asp:Repeater>

        <asp:Panel ID="pnlNemaDestinacija" runat="server"
            CssClass="no-destinations" Visible="false">

            <h2>Trenutno nema dostupnih destinacija.</h2>

            <a href="Destinacije.aspx" class="back-link">
                Nazad na destinacije
            </a>

        </asp:Panel>

    </div>

    <script>
        window.addEventListener("load", function () {
            var params = new URLSearchParams(window.location.search);
            var id = params.get("id");

            if (id) {
                var element = document.getElementById("destinacija-" + id);

                if (element) {
                    setTimeout(function () {
                        element.scrollIntoView({
                            behavior: "smooth",
                            block: "start"
                        });
                    }, 200);
                }
            }
        });
    </script>

</asp:Content>
