/* ==========================================================================
   Interatividade do Portfólio — Nícolas Chenquel Nogueira
   - Tema Escuro / Claro + Modo Monoespaçado (persistidos em localStorage)
   - Menu overlay em tela cheia
   - Lente interativa de atuação (3 pilares)
   - Arquivo split-screen (hover preview, filtros e acordeão)
   - Fundo generativo leve em Canvas: curvas isobáricas + grãos atmosféricos
   ========================================================================== */

(function () {
  "use strict";

  const root = document.documentElement;
  const body = document.body;
  const prefersReducedMotion = window.matchMedia("(prefers-reduced-motion: reduce)");

  /* ------------------------------------------------------------------------
     1. Tema (Escuro / Claro) e Modo Monoespaçado
     ------------------------------------------------------------------------ */
  const btnDark = document.getElementById("btnThemeDark");
  const btnLight = document.getElementById("btnThemeLight");
  const btnMono = document.getElementById("btnToggleMono");
  const btnMobileTheme = document.getElementById("btnMobileTheme");
  const mobileThemeIcon = document.getElementById("mobileThemeIcon");

  function setTheme(theme) {
    const resolved = theme === "light" ? "light" : "dark";
    root.setAttribute("data-theme", resolved);
    try {
      localStorage.setItem("ncn-theme", resolved);
    } catch (_) {}

    if (btnDark) btnDark.setAttribute("aria-pressed", String(resolved === "dark"));
    if (btnLight) btnLight.setAttribute("aria-pressed", String(resolved === "light"));

    if (mobileThemeIcon) {
      mobileThemeIcon.innerHTML =
        resolved === "light"
          ? '<path d="M21 12.79A9 9 0 1 1 11.21 3 7 7 0 0 0 21 12.79z"/>'
          : '<circle cx="12" cy="12" r="4"/><path d="M12 2v2M12 20v2M4.93 4.93l1.41 1.41M17.66 17.66l1.41 1.41M2 12h2M20 12h2M6.34 17.66l-1.41 1.41M19.07 4.93l-1.41 1.41"/>';
    }
  }

  function setMono(enabled) {
    body.classList.toggle("is-mono", enabled);
    if (btnMono) btnMono.setAttribute("aria-pressed", String(enabled));
    try {
      localStorage.setItem("ncn-mono", enabled ? "1" : "0");
    } catch (_) {}
  }

  let savedTheme = "dark";
  let savedMono = false;
  try {
    savedTheme = localStorage.getItem("ncn-theme") || "dark";
    savedMono = localStorage.getItem("ncn-mono") === "1";
  } catch (_) {}

  setTheme(savedTheme);
  setMono(savedMono);

  if (btnDark) btnDark.addEventListener("click", () => setTheme("dark"));
  if (btnLight) btnLight.addEventListener("click", () => setTheme("light"));
  if (btnMono) btnMono.addEventListener("click", () => setMono(!body.classList.contains("is-mono")));
  if (btnMobileTheme) {
    btnMobileTheme.addEventListener("click", () => {
      setTheme(root.getAttribute("data-theme") === "light" ? "dark" : "light");
    });
  }

  /* ------------------------------------------------------------------------
     2. Menu Overlay em tela cheia
     ------------------------------------------------------------------------ */
  const menuToggle = document.getElementById("menuToggle");
  const menuClose = document.getElementById("menuClose");
  const menuOverlay = document.getElementById("menuOverlay");
  const menuLinks = menuOverlay ? Array.from(menuOverlay.querySelectorAll("a")) : [];

  function openMenu() {
    if (!menuOverlay || !menuToggle) return;
    menuOverlay.classList.add("is-open");
    menuOverlay.setAttribute("aria-hidden", "false");
    menuToggle.setAttribute("aria-expanded", "true");
    body.classList.add("menu-open");
    if (menuClose) menuClose.focus();
  }

  function closeMenu(returnFocus) {
    if (!menuOverlay || !menuToggle) return;
    menuOverlay.classList.remove("is-open");
    menuOverlay.setAttribute("aria-hidden", "true");
    menuToggle.setAttribute("aria-expanded", "false");
    body.classList.remove("menu-open");
    if (returnFocus) menuToggle.focus();
  }

  if (menuToggle) {
    menuToggle.addEventListener("click", () => {
      if (menuOverlay.classList.contains("is-open")) closeMenu(true);
      else openMenu();
    });
  }

  if (menuClose) {
    menuClose.addEventListener("click", () => closeMenu(true));
  }

  menuLinks.forEach((link) => {
    link.addEventListener("click", () => closeMenu(false));
  });

  document.addEventListener("keydown", (event) => {
    if (event.key === "Escape" && menuOverlay && menuOverlay.classList.contains("is-open")) {
      closeMenu(true);
    }
  });

  /* ------------------------------------------------------------------------
     3. Lente Interativa de Identidade (3 pilares)
     ------------------------------------------------------------------------ */
  const pillarData = {
    clima: {
      index: "01 / 03",
      title: "Climatologia, dados e risco hídrico",
      desc: "Pipelines reprodutíveis sobre reanálises e séries observacionais para monitorar secas, extremos térmicos e teleconexões no estado do Rio de Janeiro.",
      m1Label: "Escala espacial",
      m1Val: "1.746 células · 0,05°",
      m2Label: "Séries analisadas",
      m2Val: "CHIRPS v3 · ERA5 · INMET",
      footer: "R · Python · DuckDB · terra · sf · SPEI/SPI · Mann-Kendall · QGIS"
    },
    dev: {
      index: "02 / 03",
      title: "Engenharia web científica e interfaces",
      desc: "Aplicações leves, acessíveis e executáveis direto no navegador — de mapas espaciais e painéis climáticos a simuladores 3D e sistemas de gestão.",
      m1Label: "Apps publicados",
      m1Val: "Atlas · ClimaRJ · Nascimento",
      m2Label: "Padrão técnico",
      m2Val: "Web estática · API · Android",
      footer: "JavaScript · TypeScript · Leaflet · ECharts · Three.js · FastAPI · Firebase"
    },
    bio: {
      index: "03 / 03",
      title: "Biologia, docência e divulgação aberta",
      desc: "Aulas interativas, livros didáticos e oficinas que unem método científico, ecologia, estatística aplicada e programação na educação básica e superior.",
      m1Label: "Módulos abertos",
      m1Val: "5 simuladores Bio-N-Class",
      m2Label: "Formação e foco",
      m2Val: "UFRJ · UENF · BNCC / PBL",
      footer: "Bioestatística · Ensino por investigação · p5.js · KaTeX · Typst"
    }
  };

  const lensTabs = Array.from(document.querySelectorAll(".lens-tab"));
  const lensCounter = document.getElementById("lensCounter");
  const lensTitle = document.getElementById("lensTitle");
  const lensDesc = document.getElementById("lensDesc");
  const lensM1Label = document.getElementById("lensM1Label");
  const lensM1Val = document.getElementById("lensM1Val");
  const lensM2Label = document.getElementById("lensM2Label");
  const lensM2Val = document.getElementById("lensM2Val");
  const lensFooter = document.getElementById("lensFooter");

  function selectPillar(key) {
    const data = pillarData[key];
    if (!data) return;

    lensTabs.forEach((tab) => {
      tab.setAttribute("aria-selected", String(tab.dataset.pillar === key));
    });

    if (lensCounter) lensCounter.textContent = data.index;
    if (lensTitle) lensTitle.textContent = data.title;
    if (lensDesc) lensDesc.textContent = data.desc;
    if (lensM1Label) lensM1Label.textContent = data.m1Label;
    if (lensM1Val) lensM1Val.textContent = data.m1Val;
    if (lensM2Label) lensM2Label.textContent = data.m2Label;
    if (lensM2Val) lensM2Val.textContent = data.m2Val;
    if (lensFooter) lensFooter.textContent = data.footer;
  }

  lensTabs.forEach((tab) => {
    tab.addEventListener("click", () => selectPillar(tab.dataset.pillar));
  });

  /* ------------------------------------------------------------------------
     4. Arquivo Interativo Split-Screen (06–14)
     ------------------------------------------------------------------------ */
  const archiveItems = Array.from(document.querySelectorAll(".archive-item"));
  const filterButtons = Array.from(document.querySelectorAll(".filter-btn"));
  const archiveCount = document.getElementById("archiveCount");

  const previewImgA = document.getElementById("previewImgA");
  const previewImgB = document.getElementById("previewImgB");
  const previewSpec = document.getElementById("previewSpec");
  const specTag = document.getElementById("specTag");
  const specTitle = document.getElementById("specTitle");
  const specMeta = document.getElementById("specMeta");
  const previewCapMeta = document.getElementById("previewCapMeta");
  const previewCapTitle = document.getElementById("previewCapTitle");
  const previewCapLink = document.getElementById("previewCapLink");

  let activeLayer = previewImgA;
  let lastPreviewSrc = "";

  function updatePreview(item) {
    if (!item) return;
    const title = item.dataset.title || "";
    const meta = item.dataset.meta || "";
    const src = item.dataset.image || "";
    const alt = item.dataset.alt || title;
    const link = item.dataset.link || "";
    const linkLabel = item.dataset.linkLabel || "Abrir";
    const spec = item.dataset.spec || "";

    if (previewCapTitle) previewCapTitle.textContent = title;
    if (previewCapMeta) previewCapMeta.textContent = meta;

    if (previewCapLink) {
      if (link) {
        previewCapLink.href = link;
        previewCapLink.textContent = linkLabel + " ↗";
        previewCapLink.hidden = false;
      } else {
        previewCapLink.hidden = true;
      }
    }

    if (src) {
      if (previewSpec) previewSpec.classList.remove("is-visible");
      if (src !== lastPreviewSrc && previewImgA && previewImgB) {
        const nextLayer = activeLayer === previewImgA ? previewImgB : previewImgA;
        nextLayer.src = src;
        nextLayer.alt = alt;
        nextLayer.classList.add("is-visible");
        activeLayer.classList.remove("is-visible");
        activeLayer = nextLayer;
        lastPreviewSrc = src;
      } else if (activeLayer) {
        activeLayer.classList.add("is-visible");
      }
    } else {
      if (previewImgA) previewImgA.classList.remove("is-visible");
      if (previewImgB) previewImgB.classList.remove("is-visible");
      lastPreviewSrc = "";
      if (previewSpec) {
        if (specTag) specTag.textContent = meta;
        if (specTitle) specTitle.textContent = title;
        if (specMeta) specMeta.textContent = spec;
        previewSpec.classList.add("is-visible");
      }
    }
  }

  function setActiveArchiveItem(targetItem, toggleAccordion) {
    archiveItems.forEach((item) => {
      const btn = item.querySelector(".archive-trigger");
      const detail = item.querySelector(".archive-detail");
      const isTarget = item === targetItem;

      if (toggleAccordion) {
        if (isTarget) {
          const isOpen = btn && btn.getAttribute("aria-expanded") === "true";
          const nextState = !isOpen;
          item.classList.toggle("is-active", nextState);
          if (btn) btn.setAttribute("aria-expanded", String(nextState));
          if (detail) detail.hidden = !nextState;
        } else {
          item.classList.remove("is-active");
          if (btn) btn.setAttribute("aria-expanded", "false");
          if (detail) detail.hidden = true;
        }
      } else {
        item.classList.toggle("is-active", isTarget);
      }
    });

    updatePreview(targetItem);
  }

  archiveItems.forEach((item) => {
    const btn = item.querySelector(".archive-trigger");
    item.addEventListener("mouseenter", () => {
      if (window.matchMedia("(min-width: 1081px)").matches) {
        updatePreview(item);
      }
    });

    if (btn) {
      btn.addEventListener("focus", () => {
        if (window.matchMedia("(min-width: 1081px)").matches) {
          updatePreview(item);
        }
      });

      btn.addEventListener("click", () => {
        setActiveArchiveItem(item, true);
      });
    }
  });

  filterButtons.forEach((btn) => {
    btn.addEventListener("click", () => {
      const filter = btn.dataset.filter || "all";
      filterButtons.forEach((b) => b.setAttribute("aria-pressed", String(b === btn)));

      let visibleCount = 0;
      let firstVisible = null;

      archiveItems.forEach((item) => {
        const match = filter === "all" || item.dataset.category === filter;
        item.hidden = !match;
        if (match) {
          visibleCount += 1;
          if (!firstVisible) firstVisible = item;
        }
      });

      if (archiveCount) {
        archiveCount.textContent = String(visibleCount).padStart(2, "0");
      }

      if (firstVisible) {
        updatePreview(firstVisible);
      }
    });
  });

  if (archiveItems.length > 0) {
    updatePreview(archiveItems[0]);
  }

  /* ------------------------------------------------------------------------
     5. Fundo generativo leve em Canvas: curvas isobáricas + grãos atmosféricos
     ------------------------------------------------------------------------ */
  const canvas = document.getElementById("contourCanvas");
  if (canvas && canvas.getContext) {
    const ctx = canvas.getContext("2d");
    let width = 0;
    let height = 0;
    let dpr = 1;
    let rafId = null;
    let time = 0;
    let pointerX = 0.5;
    let pointerY = 0.5;

    const particles = [];
    const particleCount = 72;

    function initParticles() {
      particles.length = 0;
      for (let i = 0; i < particleCount; i++) {
        particles.push({
          x: Math.random(),
          y: Math.random(),
          r: 0.6 + Math.random() * 1.15,
          vx: (Math.random() - 0.5) * 0.00008,
          vy: (Math.random() - 0.5) * 0.00008,
          alpha: 0.14 + Math.random() * 0.28
        });
      }
    }

    function resize() {
      const rect = canvas.getBoundingClientRect();
      dpr = Math.min(window.devicePixelRatio || 1, 2);
      width = Math.max(1, rect.width);
      height = Math.max(1, rect.height);
      canvas.width = Math.floor(width * dpr);
      canvas.height = Math.floor(height * dpr);
      ctx.setTransform(dpr, 0, 0, dpr, 0, 0);
      drawFrame(time);
    }

    function getPalette() {
      const isLight = root.getAttribute("data-theme") === "light";
      return isLight
        ? {
            line: "rgba(21, 23, 28, 0.068)",
            lineAccent: "rgba(22, 94, 77, 0.12)",
            dot: "rgba(21, 23, 28, "
          }
        : {
            line: "rgba(242, 241, 236, 0.055)",
            lineAccent: "rgba(94, 196, 168, 0.11)",
            dot: "rgba(242, 241, 236, "
          };
    }

    function drawFrame(t) {
      ctx.clearRect(0, 0, width, height);
      const pal = getPalette();

      // Família de curvas isobáricas / topográficas suaves no canto superior direito
      const cx = width * (0.76 + (pointerX - 0.5) * 0.04);
      const cy = height * (0.28 + (pointerY - 0.5) * 0.04);
      const rings = 9;
      const maxDim = Math.max(width, height);

      for (let r = 0; r < rings; r++) {
        const baseR = maxDim * (0.1 + r * 0.072);
        ctx.beginPath();
        const steps = 96;
        for (let s = 0; s <= steps; s++) {
          const theta = (s / steps) * Math.PI * 2;
          const wave1 = Math.sin(theta * 2 + t * 0.00045 + r * 0.42) * (16 + r * 3.5);
          const wave2 = Math.cos(theta * 3 - t * 0.00032 + r * 0.28) * (10 + r * 2.2);
          const radius = baseR + wave1 + wave2;
          const x = cx + Math.cos(theta) * radius * 1.18;
          const y = cy + Math.sin(theta) * radius * 0.78;
          if (s === 0) ctx.moveTo(x, y);
          else ctx.lineTo(x, y);
        }
        ctx.closePath();
        ctx.strokeStyle = r === 2 || r === 5 ? pal.lineAccent : pal.line;
        ctx.lineWidth = 1;
        ctx.stroke();
      }

      // Pontos atmosféricos sutis (efeito stipple inspirado em p5aholic.me)
      for (let i = 0; i < particles.length; i++) {
        const p = particles[i];
        const px = p.x * width;
        const py = p.y * height;
        ctx.fillStyle = pal.dot + p.alpha.toFixed(3) + ")";
        ctx.beginPath();
        ctx.arc(px, py, p.r, 0, Math.PI * 2);
        ctx.fill();
      }
    }

    function step() {
      time += 16;
      for (let i = 0; i < particles.length; i++) {
        const p = particles[i];
        p.x += p.vx;
        p.y += p.vy;
        if (p.x < 0) p.x += 1;
        if (p.x > 1) p.x -= 1;
        if (p.y < 0) p.y += 1;
        if (p.y > 1) p.y -= 1;
      }
      drawFrame(time);
      rafId = window.requestAnimationFrame(step);
    }

    initParticles();
    resize();

    if (!prefersReducedMotion.matches) {
      rafId = window.requestAnimationFrame(step);

      window.addEventListener(
        "pointermove",
        (event) => {
          pointerX = event.clientX / Math.max(window.innerWidth, 1);
          pointerY = event.clientY / Math.max(window.innerHeight, 1);
        },
        { passive: true }
      );
    }

    window.addEventListener("resize", resize);

    document.addEventListener("visibilitychange", () => {
      if (document.hidden && rafId !== null) {
        window.cancelAnimationFrame(rafId);
        rafId = null;
      } else if (!document.hidden && !prefersReducedMotion.matches && rafId === null) {
        rafId = window.requestAnimationFrame(step);
      }
    });

    // Redesenha imediatamente ao alternar o tema
    const observer = new MutationObserver(() => drawFrame(time));
    observer.observe(root, { attributes: true, attributeFilter: ["data-theme"] });
  }
})();
