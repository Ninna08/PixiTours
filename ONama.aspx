
<%@ Page Title="O nama | PixiTours" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ONama.aspx.cs" Inherits="PixiTours.ONama" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@500;600;700&family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet" />

    <style>

        .about-page {
            background: #061c14;
            color: #f4f0e6;
            font-family: 'Poppins', sans-serif;
        }

        .about-container {
            max-width: 1250px;
            margin: 0 auto;
            padding: 0 25px;
        }

        /* HERO */

        .about-hero {
            min-height: 540px;
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
            position: relative;

            background:
                linear-gradient(rgba(4, 20, 14, 0.45), rgba(4, 20, 14, 0.65)),
                url('https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?auto=format&fit=crop&w=2000&q=90');

            background-size: cover;
            background-position: center;
        }

        .about-hero-content {
            max-width: 850px;
            padding: 40px 20px;
        }

        .about-small-title {
            color: #dfb85f;
            text-transform: uppercase;
            letter-spacing: 4px;
            font-size: 13px;
            font-weight: 600;
            margin-bottom: 20px;
        }

        .about-hero h1 {
            font-family: 'Playfair Display', serif;
            font-size: clamp(42px, 6vw, 68px);
            font-weight: 600;
            margin: 0 0 22px;
            color: #fff;
        }

        .about-hero h1 span {
            color: #dfb85f;
        }

        .about-hero p {
            color: #f4f0e6;
            font-size: 17px;
            line-height: 1.9;
            max-width: 700px;
            margin: 0 auto;
        }

        /* NASA PRICA */

        .our-story {
            padding: 100px 0;
        }

        .story-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            align-items: center;
            gap: 75px;
        }

        .story-image {
            height: 480px;
            border-radius: 20px;
            background:
                url('https://images.unsplash.com/photo-1476514525535-07fb3b4ae5f1?auto=format&fit=crop&w=1000&q=90')
                center / cover no-repeat;

            border: 1px solid rgba(198, 169, 107, 0.5);
            box-shadow: 0 20px 50px rgba(0,0,0,0.35);
        }

        .section-label {
            color: #dfb85f;
            text-transform: uppercase;
            letter-spacing: 3px;
            font-size: 12px;
            font-weight: 600;
            margin-bottom: 15px;
        }

        .story-text h2,
        .mission-section h2,
        .why-section h2 {
            font-family: 'Playfair Display', serif;
            font-size: clamp(32px, 4vw, 43px);
            font-weight: 600;
            line-height: 1.3;
            margin: 0 0 25px;
        }

        .story-text h2 span,
        .mission-section h2 span,
        .why-section h2 span {
            color: #dfb85f;
        }

        .story-text p {
            color: #c9c5b8;
            font-size: 15px;
            line-height: 1.9;
            margin-bottom: 18px;
        }

        /* MISIJA */

        .mission-section {
            padding: 85px 25px;
            text-align: center;
            background: #0b291e;
            border-top: 1px solid rgba(198, 169, 107, 0.2);
            border-bottom: 1px solid rgba(198, 169, 107, 0.2);
        }

        .mission-content {
            max-width: 850px;
            margin: 0 auto;
        }

        .mission-icon {
            font-size: 48px;
            margin-bottom: 20px;
        }

        .mission-section p {
            color: #c9c5b8;
            font-size: 16px;
            line-height: 2;
            margin: 0;
        }

        /* ZASTO MI */

        .why-section {
            padding: 100px 0;
            text-align: center;
        }

        .why-intro {
            max-width: 700px;
            margin: 0 auto 55px;
            color: #c9c5b8;
            line-height: 1.9;
            font-size: 15px;
        }

        .why-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 25px;
            text-align: left;
        }

        .why-card {
            padding: 35px 28px;
            background: linear-gradient(145deg, #0f3829, #0b291e);
            border: 1px solid rgba(198, 169, 107, 0.3);
            border-radius: 16px;
            transition: 0.35s;
        }

        .why-card:hover {
            transform: translateY(-8px);
            border-color: #dfb85f;
            box-shadow: 0 15px 35px rgba(0,0,0,0.25);
        }

        .why-icon {
            font-size: 38px;
            margin-bottom: 20px;
        }

        .why-card h3 {
            font-family: 'Playfair Display', serif;
            font-size: 22px;
            color: #dfb85f;
            margin: 0 0 15px;
        }

        .why-card p {
            color: #c9c5b8;
            font-size: 14px;
            line-height: 1.9;
            margin: 0;
        }

        /* ZAVRSNI DEO */

        .about-cta {
            padding: 85px 25px;
            text-align: center;

            background:
                linear-gradient(rgba(4, 20, 14, 0.75), rgba(4, 20, 14, 0.85)),
                url('https://images.unsplash.com/photo-1470770841072-f978cf4d019e?auto=format&fit=crop&w=2000&q=85')
                center / cover no-repeat;
        }

        .about-cta h2 {
            font-family: 'Playfair Display', serif;
            font-size: clamp(30px, 4vw, 45px);
            margin: 0 0 18px;
        }

        .about-cta p {
            color: #dfd8c9;
            font-size: 15px;
            margin-bottom: 30px;
        }

        .about-button {
            display: inline-block;
            padding: 15px 32px;
            border: 1px solid #dfb85f;
            border-radius: 8px;
            background: linear-gradient(135deg, #f0d18b, #c6a05a);
            color: #102b20;
            font-weight: 700;
            font-family: 'Playfair Display', serif;
            font-size: 17px;
            text-decoration: none;
            transition: 0.3s;
        }

        .about-button:hover {
            background: transparent;
            color: #dfc994;
            transform: translateY(-3px);
        }

        /* ANIMACIJE */

        .reveal {
            opacity: 0;
            transform: translateY(35px);
            transition: opacity 0.8s ease, transform 0.8s ease;
        }

        .reveal.active {
            opacity: 1;
            transform: translateY(0);
        }

        /* RESPONSIVE */

        @media (max-width: 850px) {

            .story-grid {
                grid-template-columns: 1fr;
                gap: 40px;
            }

            .story-image {
                height: 350px;
            }

            .why-grid {
                grid-template-columns: 1fr;
            }

            .our-story,
            .why-section {
                padding: 70px 0;
            }
        }

        @media (max-width: 600px) {

            .about-hero {
                min-height: 450px;
            }

            .about-hero p {
                font-size: 14px;
            }

            .story-image {
                height: 280px;
            }

            .mission-section {
                padding: 65px 20px;
            }

            .why-card {
                padding: 28px 23px;
            }

        }

        @media (prefers-reduced-motion: reduce) {
            .reveal {
                opacity: 1;
                transform: none;
                transition: none;
            }
        }

    </style>

</asp:Content>


<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <div class="about-page">

        <!-- HERO -->

        <section class="about-hero">
            <div class="about-hero-content">

                <div class="about-small-title">Dobrodošli u PixiTours</div>

                <h1>Putovanja su više od <span>destinacija.</span></h1>

                <p>
                    Verujemo da svako putovanje nosi svoju priču.
                    Naš cilj je da vam pomognemo da otkrijete nova mesta,
                    doživite nezaboravne trenutke i stvorite uspomene
                    koje ćete zauvek čuvati.
                </p>

            </div>
        </section>


        <!-- NASA PRICA -->

        <section class="our-story">
            <div class="about-container">

                <div class="story-grid">

                    <div class="story-image reveal"></div>

                    <div class="story-text reveal">

                        <div class="section-label">Naša priča</div>

                        <h2>Svako veliko putovanje počinje <span>jednom idejom.</span></h2>

                        <p>
                            PixiTours je nastao iz ljubavi prema putovanjima,
                            istraživanju i otkrivanju lepota sveta.
                            Verujemo da putovanje nije samo odlazak na novu lokaciju,
                            već prilika da upoznamo drugačije kulture,
                            ljude i načine života.
                        </p>

                        <p>
                            Zato želimo da vam olakšamo planiranje odmora
                            i pomognemo da pronađete putovanje koje odgovara
                            vašim željama, interesovanjima i mogućnostima.
                        </p>

                        <p>
                            Od živopisnih evropskih gradova do egzotičnih
                            predela, PixiTours vas poziva da zajedno
                            otkrivamo svet.
                        </p>

                    </div>

                </div>

            </div>
        </section>


        <!-- NASA MISIJA -->

        <section class="mission-section reveal">

            <div class="mission-content">

                <div class="mission-icon">✧</div>

                <div class="section-label">Naša misija</div>

                <h2>Da svako putovanje postane <span>posebna uspomena.</span></h2>

                <p>
                    Naša misija je da putovanja učinimo jednostavnijim,
                    dostupnijim i prijatnijim. Želimo da svakom putniku
                    pružimo mogućnost da pronađe idealan aranžman,
                    bez nepotrebnog stresa i komplikovanog planiranja.
                </p>

            </div>

        </section>


        <!-- ZASTO PIXITOURS -->

        <section class="why-section">
            <div class="about-container">

                <div class="section-label">Naše vrednosti</div>

                <h2>Zašto baš <span>PixiTours?</span></h2>

                <p class="why-intro">
                    Svako putovanje zaslužuje pažnju, dobru organizaciju
                    i iskustvo koje se pamti. Zato se vodimo vrednostima
                    koje su važne svakom putniku.
                </p>

                <div class="why-grid">

                    <div class="why-card reveal">

                        <div class="why-icon">✈</div>

                        <h3>Pažljivo odabrane destinacije</h3>

                        <p>
                            Predstavljamo različite destinacije i aranžmane
                            kako biste lakše pronašli putovanje po svojoj meri.
                        </p>

                    </div>


                    <div class="why-card reveal">

                        <div class="why-icon">◇</div>

                        <h3>Jednostavno planiranje</h3>

                        <p>
                            Na jednom mestu možete istražiti ponude,
                            upoznati destinacije i poslati upit za rezervaciju.
                        </p>

                    </div>


                    <div class="why-card reveal">

                        <div class="why-icon">♡</div>

                        <h3>Uspomene na prvom mestu</h3>

                        <p>
                            Verujemo da su najlepši deo putovanja trenuci,
                            iskustva i uspomene koje nosimo sa sobom.
                        </p>

                    </div>

                </div>

            </div>
        </section>


        <!-- ZAVRSNI POZIV -->

        <section class="about-cta reveal">

            <h2>Svet čeka da ga otkrijete.</h2>

            <p>
                Pronađite svoju sledeću destinaciju i započnite novu avanturu.
            </p>

            <a href="Destinacije.aspx" class="about-button">
                Istraži destinacije
            </a>

        </section>

    </div>


    <!-- SKROL ANIMACIJE -->

    <script>
        document.addEventListener("DOMContentLoaded", function () {

            const elements = document.querySelectorAll(".reveal");

            function showElements() {

                elements.forEach(function (element) {

                    const position = element.getBoundingClientRect().top;

                    if (position < window.innerHeight - 100) {
                        element.classList.add("active");
                    }

                });

            }

            window.addEventListener("scroll", showElements);
            showElements();

        });
    </script>

</asp:Content>
