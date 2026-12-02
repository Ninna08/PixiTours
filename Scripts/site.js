document.addEventListener("DOMContentLoaded", function () {
    // 1. Mobilni meni toggle (otvaranje/zatvaranje na telefonima)
    const menuToggle = document.getElementById("dugmeMeni");
    const glavniMeni = document.getElementById("glavniMeni");

    if (menuToggle && glavniMeni) {
        menuToggle.addEventListener("click", function () {
            glavniMeni.classList.toggle("open");
            const expanded = menuToggle.getAttribute("aria-expanded") === "true" || false;
            menuToggle.setAttribute("aria-expanded", !expanded);
        });
    }

    // 2. Skrol animacije (ispravljeno dodavanje klase na elemente)
    const reveals = document.querySelectorAll(".reveal, .reveal-left, .reveal-right");

    function revealOnScroll() {
        for (let i = 0; i < reveals.length; i++) {
            let windowHeight = window.innerHeight;
            let elementTop = reveals[i].getBoundingClientRect().top;
            let elementVisible = 150;

            if (elementTop < windowHeight - elementVisible) {
                reveals[i].classList.add("active"); // Ispravljeno: dodat indeks [i]
            }
        }
    }

    window.addEventListener("scroll", revealOnScroll);
    revealOnScroll(); // Pokreni jednom i pri učitavanju stranice
});