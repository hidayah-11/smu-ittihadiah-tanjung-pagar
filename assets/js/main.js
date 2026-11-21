/* =========================================================
   SMU(A) Al-Ittihadiah Tanjung Pagar
   Interaksi: header, menu mudah alih, reveal, pautan aktif
   ========================================================= */
(function () {
  "use strict";

  var doc = document;
  doc.documentElement.classList.remove("no-js");
  var body = doc.body;
  var header = doc.getElementById("siteHeader");
  var nav = doc.getElementById("primaryNav");
  var toggle = doc.getElementById("navToggle");
  var yearEl = doc.getElementById("year");
  var desktopQuery = window.matchMedia("(min-width: 981px)");

  /* ---------- Tahun semasa ---------- */
  if (yearEl) yearEl.textContent = String(new Date().getFullYear());

  /* ---------- Header semasa skrol ---------- */
  var lastScrollState = null;
  function onScroll() {
    var scrolled = window.scrollY > 24;
    if (scrolled !== lastScrollState) {
      header.classList.toggle("is-scrolled", scrolled);
      lastScrollState = scrolled;
    }
  }
  onScroll();
  window.addEventListener("scroll", onScroll, { passive: true });

  /* ---------- Menu mudah alih ---------- */
  var focusableSelector =
    'a[href], button:not([disabled]), input, select, textarea, [tabindex]:not([tabindex="-1"])';

  function isNavOpen() {
    return body.classList.contains("nav-open");
  }

  function openNav() {
    body.classList.add("nav-open");
    toggle.setAttribute("aria-expanded", "true");
    toggle.setAttribute("aria-label", "Tutup menu navigasi");
    var firstLink = nav.querySelector("a");
    if (firstLink) firstLink.focus({ preventScroll: true });
  }

  function closeNav(returnFocus) {
    if (!isNavOpen()) return;
    body.classList.remove("nav-open");
    toggle.setAttribute("aria-expanded", "false");
    toggle.setAttribute("aria-label", "Buka menu navigasi");
    if (returnFocus) toggle.focus({ preventScroll: true });
  }

  if (toggle && nav) {
    toggle.addEventListener("click", function () {
      if (isNavOpen()) closeNav(true);
      else openNav();
    });

    nav.addEventListener("click", function (event) {
      if (event.target.closest("a")) closeNav(false);
    });

    doc.addEventListener("keydown", function (event) {
      if (!isNavOpen()) return;

      if (event.key === "Escape") {
        event.preventDefault();
        closeNav(true);
        return;
      }

      if (event.key !== "Tab") return;

      var items = Array.prototype.slice
        .call(doc.querySelectorAll(".site-header a, .site-header button, #primaryNav a"))
        .filter(function (el) {
          return el.offsetParent !== null;
        });
      if (!items.length) return;

      var first = items[0];
      var last = items[items.length - 1];

      if (event.shiftKey && doc.activeElement === first) {
        event.preventDefault();
        last.focus();
      } else if (!event.shiftKey && doc.activeElement === last) {
        event.preventDefault();
        first.focus();
      }
    });

    function resetNav() {
      if (desktopQuery.matches) closeNav(false);
    }
    if (desktopQuery.addEventListener) desktopQuery.addEventListener("change", resetNav);
    else desktopQuery.addListener(resetNav);
  }

  /* ---------- CTA header hanya selepas hero ---------- */
  var hero = doc.querySelector(".hero");
  if (hero && "IntersectionObserver" in window) {
    var heroObserver = new IntersectionObserver(
      function (entries) {
        var entry = entries[0];
        body.classList.toggle(
          "past-hero",
          !entry.isIntersecting && entry.boundingClientRect.bottom <= 0
        );
      },
      { threshold: 0 }
    );
    heroObserver.observe(hero);
  }

  /* ---------- Pautan navigasi aktif ---------- */
  var navLinks = Array.prototype.slice.call(
    doc.querySelectorAll('.primary-nav a[href^="#"]')
  );
  var sections = navLinks
    .map(function (link) {
      var target = doc.querySelector(link.getAttribute("href"));
      return target ? { link: link, section: target } : null;
    })
    .filter(Boolean);

  if (sections.length && "IntersectionObserver" in window) {
    var activeObserver = new IntersectionObserver(
      function (entries) {
        entries.forEach(function (entry) {
          if (!entry.isIntersecting) return;
          var match = sections.find(function (item) {
            return item.section === entry.target;
          });
          if (!match) return;
          navLinks.forEach(function (link) {
            link.classList.remove("is-active");
            link.removeAttribute("aria-current");
          });
          match.link.classList.add("is-active");
          match.link.setAttribute("aria-current", "location");
        });
      },
      { rootMargin: "-42% 0px -52% 0px", threshold: 0 }
    );

    sections.forEach(function (item) { activeObserver.observe(item.section); });
  }
})();
