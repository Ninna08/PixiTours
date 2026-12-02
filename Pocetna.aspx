
<%@ Page Title="PixiTours | Turistička agencija" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Pocetna.aspx.cs" Inherits="PixiTours.Pocetna" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="head" runat="server">
    <meta name="description" content="PixiTours - turistička agencija za nezaboravna putovanja." />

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
        }

        /* SKROL ANIMACIJE */
        .reveal, .reveal-left, .reveal-right {
            opacity: 0;
            transition: opacity 0.8s ease-out, transform 0.8s cubic-bezier(0.16, 1, 0.3, 1);
        }

        .reveal {
            transform: translateY(40px);
        }

        .reveal-left {
            transform: translateX(-50px);
        }

        .reveal-right {
            transform: translateX(50px);
        }

        .reveal.active, .reveal-left.active, .reveal-right.active {
            opacity: 1;
            transform: translate(0, 0);
        }

        /* HERO SEKCIJA */
        .hero {
            position: relative;
            height: 100vh;
            min-height: 600px;
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
            color: var(--text-white);
            overflow: hidden;
        }

        .hero-image {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background:
                linear-gradient(
                    135deg,
                    rgba(6, 28, 20, 0.35),
                    rgba(11, 41, 30, 0.50)
                ),
                url('https://images.unsplash.com/photo-1473448912268-2022ce9509d8?auto=format&fit=crop&w=3840&q=100')
                no-repeat center center / cover;
            z-index: 0;
        }

        .hero-content {
            position: relative;
            z-index: 1;
        }

        .hero-content h1 {
            font-size: clamp(3rem, 6vw, 5.5rem);
            font-weight: 900;
            margin-bottom: 1rem;
            background: linear-gradient(135deg, #ffffff 40%, var(--accent-green-glow) 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .hero-content p {
            font-size: clamp(1.1rem, 2vw, 1.35rem);
            margin-bottom: 2.5rem;
            color: #d1fae5;
        }

        /* O NAMA SEKCIJA */
        .about {
            padding: 7rem 0;
            background-color: var(--bg-main);
        }

        .about-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 4rem;
            align-items: center;
        }

        .about-text h2 {
            font-size: clamp(2rem, 3vw, 2.75rem);
            font-weight: 800;
            margin-bottom: 1.5rem;
            color: var(--text-white);
        }

        .about-text h2 span {
            color: var(--accent-green);
        }

        .about-text p {
            color: var(--text-muted);
            margin-bottom: 1.25rem;
            font-size: 1.05rem;
        }

        .photo-frame {
            width: 100%;
            height: 450px;
            border-radius: 20px;
            background: url('https://images.unsplash.com/photo-1448375240586-882707db888b?auto=format&fit=crop&w=1000&q=80') no-repeat center center/cover;
            border: 1px solid var(--border-color);
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.6);
            transition: var(--transition);
        }

        .photo-frame:hover {
            border-color: var(--accent-green);
            transform: scale(1.02);
        }

        /* DUGMAD */
        .button {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            padding: 0.75rem 1.75rem;
            border-radius: 50px;
            font-weight: 600;
            font-size: 0.95rem;
            cursor: pointer;
            border: none;
            transition: var(--transition);
            text-align: center;
            text-decoration: none;
        }

        .button-light {
            background: var(--text-white);
            color: var(--bg-main);
        }

        .button-light:hover {
            background: var(--accent-green);
            color: var(--text-white);
            transform: translateY(-2px);
        }

        .button-dark {
            background: var(--accent-green);
            color: var(--text-white);
            font-weight: 700;
        }

        .button-dark:hover {
            background: var(--accent-green-glow);
            transform: translateY(-2px);
        }

        /* CTA SEKCIJA */
        .cta {
            position: relative;
            padding: 7rem 0;
            background: linear-gradient(135deg, rgba(6, 28, 20, 0.9), rgba(16, 185, 129, 0.3)), url('https://images.unsplash.com/photo-1469854523086-cc02fe5d8800?auto=format&fit=crop&w=1920&q=80') no-repeat center center/cover;
            text-align: center;
            border-top: 1px solid var(--border-color);
        }

        .cta-content h2 {
            font-size: clamp(2.25rem, 4vw, 3.5rem);
            font-weight: 800;
            margin-bottom: 0;
            color: var(--text-white);
        }

        @media (max-width: 992px) {
            .about-grid {
                grid-template-columns: 1fr;
                gap: 3rem;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <!-- HERO SEKCIJA -->
    <section class="hero">
        <div class="hero-image"></div>

        <div class="hero-content">
            <h1>PixiTours</h1>
            <p>Svet je previše lep da biste ostali na jednom mestu.</p>
            <a class="button button-light" href="Destinacije.aspx">ISTRAŽI DESTINACIJE</a>
        </div>
    </section>

    <!-- O NAMA SEKCIJA -->
    <section class="about">
        <div class="container about-grid">

            <div class="about-text reveal reveal-left">
                <h2>Putovanja koja se <span>pamte</span>.</h2>

                <p>
                    PixiTours vam pomaže da otkrijete nova mesta,
                    upoznate različite kulture i stvorite nezaboravne
                    uspomene koje traju čitav život.
                </p>

                <p>
                    Bilo da vas privlače antički gradovi, tirkizne lagune
                    ili zelene pirinčane terase, svaka avantura počinje
                    dobrom idejom i jasnim planom.
                </p>

                <a class="button button-dark" href="ONama.aspx">Saznaj više</a>
            </div>

            <div class="about-photo reveal reveal-right">
                <div class="photo-frame" role="img" aria-label="Putovanje kroz prirodu"></div>
            </div>

        </div>
    </section>

    <!-- POZIV NA AKCIJU -->
    <section class="cta reveal">
        <div class="container cta-content">
            <h2>Tvoja sledeća avantura počinje ovde.</h2>
        </div>
    </section>

    <!-- SKRIPTA ZA SKROL ANIMACIJE -->
    <script>
        document.addEventListener("DOMContentLoaded", function () {
            const reveals = document.querySelectorAll(".reveal, .reveal-left, .reveal-right");

            function revealOnScroll() {
                for (let i = 0; i < reveals.length; i++) {
                    let windowHeight = window.innerHeight;
                    let elementTop = reveals[i].getBoundingClientRect().top;
                    let elementVisible = 150;

                    if (elementTop < windowHeight - elementVisible) {
                        reveals[i].classList.add("active");
                    }
                }
            }

            window.addEventListener("scroll", revealOnScroll);
            revealOnScroll();
        });
    </script>

</asp:Content>
