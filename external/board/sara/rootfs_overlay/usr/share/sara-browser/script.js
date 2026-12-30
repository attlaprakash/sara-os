(() => {
  const THEMES = {
    heritage: {
      name: "1. Rooted & Warm (Heritage)",
      tag: 'data-theme="heritage"',
      desc: "Andhra craft, human, editorial. Rooted in regional heritage.",
      swatches: [
        { role: "Ground", hex: "#FFF8EC", border: true },
        { role: "Ink", hex: "#2B1B12" },
        { role: "Primary", hex: "#B84A32" },
        { role: "Highlight", hex: "#D9A441" }
      ]
    },
    energetic: {
      name: "2. Modern Energetic (Single Drop)",
      tag: 'data-theme="energetic"',
      desc: "3+1 minimalist approach: monolithic structure with a single fiery Chilli accent.",
      swatches: [
        { role: "Ground", hex: "#FFFDF7", border: true },
        { role: "Ink", hex: "#1B1B1B" },
        { role: "Primary", hex: "#E4572E" },
        { role: "Accent", hex: "#F2C14E" }
      ]
    },
    calm: {
      name: "3. Calm Premium (Editorial)",
      tag: 'data-theme="calm"',
      desc: "Low-saturation, editorial clarity. Feels like a precision software tool.",
      swatches: [
        { role: "Ground", hex: "#F8F9FA", border: true },
        { role: "Ink", hex: "#182230" },
        { role: "Ochre", hex: "#C6923A" },
        { role: "Sage", hex: "#6B8F71" }
      ]
    },
    night: {
      name: "4. Night Mode / Pure Monochrome",
      tag: 'data-theme="night"',
      desc: "Ultimate distillation: zero clutter, razor-sharp contrast on dark reading mode.",
      swatches: [
        { role: "Ground", hex: "#141210", border: true },
        { role: "Emblem", hex: "#F5F2EB", border: true },
        { role: "Subtle Signal", hex: "#C23B2A" }
      ]
    }
  };

  const TAB_URLS = {
    newtab: "sara://newtab",
    reader: "sara://reader/quiet-browser",
    spec: "sara://identity/tokens"
  };

  const root = document.documentElement;
  const specThemeName = document.getElementById("specThemeName");
  const specThemeTag = document.getElementById("specThemeTag");
  const specThemeDesc = document.getElementById("specThemeDesc");
  const specSwatches = document.getElementById("specSwatches");
  const addressUrl = document.getElementById("addressUrl");

  function renderSpec(themeKey) {
    const info = THEMES[themeKey];
    if (!info) return;
    specThemeName.textContent = info.name;
    specThemeTag.textContent = info.tag;
    specThemeDesc.textContent = info.desc;
    specSwatches.innerHTML = info.swatches
      .map(
        (s) => `
        <div class="spec-swatch-card">
          <div class="spec-swatch-color" style="background:${s.hex};${s.border ? "border-bottom:1px solid var(--line);" : ""}"></div>
          <div class="spec-swatch-meta">
            <strong>${s.role}</strong>
            <span>${s.hex}</span>
          </div>
        </div>`
      )
      .join("");
  }

  function applyTheme(themeKey) {
    if (!THEMES[themeKey]) return;
    root.setAttribute("data-theme", themeKey);

    document.querySelectorAll("[data-set-theme]").forEach((btn) => {
      const active = btn.getAttribute("data-set-theme") === themeKey;
      btn.classList.toggle("is-active", active);
      if (btn.getAttribute("role") === "tab") {
        btn.setAttribute("aria-selected", String(active));
      }
    });

    document.querySelectorAll(".palette-card").forEach((card) => {
      const active = card.getAttribute("data-card-theme") === themeKey;
      const tag = card.querySelector(".pc-active-tag");
      if (tag) tag.textContent = active ? "Active theme" : "Apply theme";
    });

    renderSpec(themeKey);
    try {
      localStorage.setItem("sara-browser-theme", themeKey);
    } catch (_) {}
  }

  document.querySelectorAll("[data-set-theme]").forEach((btn) => {
    btn.addEventListener("click", () => {
      applyTheme(btn.getAttribute("data-set-theme"));
    });
  });

  // Restore last chosen palette
  try {
    const saved = localStorage.getItem("sara-browser-theme");
    applyTheme(saved && THEMES[saved] ? saved : "heritage");
  } catch (_) {
    applyTheme("heritage");
  }

  // Interactive browser tabs
  function openBrowserTab(tabKey) {
    if (!TAB_URLS[tabKey]) return;
    document.querySelectorAll(".browser-tab").forEach((tab) => {
      const active = tab.getAttribute("data-btab") === tabKey;
      tab.classList.toggle("is-active", active);
      tab.setAttribute("aria-selected", String(active));
    });
    document.querySelectorAll(".bview").forEach((view) => {
      view.classList.toggle("is-active", view.getAttribute("data-bview") === tabKey);
    });
    addressUrl.textContent = TAB_URLS[tabKey];
  }

  document.querySelectorAll(".browser-tab").forEach((tab) => {
    tab.addEventListener("click", () => openBrowserTab(tab.getAttribute("data-btab")));
  });

  document.querySelectorAll("[data-open-btab]").forEach((el) => {
    el.addEventListener("click", () => openBrowserTab(el.getAttribute("data-open-btab")));
  });

  // Distilled Reader Mode toggle
  const distillToggle = document.getElementById("distillToggle");
  const distillLabel = document.getElementById("distillLabel");
  const readerSurface = document.getElementById("readerSurface");
  const readerModeNote = document.getElementById("readerModeNote");
  const readerInlineToggle = document.getElementById("readerInlineToggle");
  let isDistilled = true;

  function setDistilled(next) {
    isDistilled = next;
    distillToggle.setAttribute("aria-pressed", String(isDistilled));
    distillLabel.textContent = isDistilled ? "Distilled" : "Raw Web";
    readerSurface.classList.toggle("is-raw", !isDistilled);
    readerModeNote.textContent = isDistilled
      ? "Distilled view active — popups & clutter stripped."
      : "Simulated raw web page — banners, ads & tracker slots visible.";
    readerInlineToggle.textContent = isDistilled ? "Compare with raw page" : "Return to distilled view";
  }

  distillToggle.addEventListener("click", () => {
    openBrowserTab("reader");
    setDistilled(!isDistilled);
  });

  readerInlineToggle.addEventListener("click", () => setDistilled(!isDistilled));

  // Mock browser search bar feedback
  const mockSearchForm = document.getElementById("mockSearchForm");
  const mockSearchInput = document.getElementById("mockSearchInput");
  const searchFeedback = document.getElementById("searchFeedback");

  mockSearchForm.addEventListener("submit", (e) => {
    e.preventDefault();
    const q = mockSearchInput.value.trim();
    if (!q) {
      searchFeedback.textContent = "Try typing a query like “reader” or “themes” to navigate this preview.";
      return;
    }
    const lower = q.toLowerCase();
    if (lower.includes("read") || lower.includes("distill")) {
      openBrowserTab("reader");
      searchFeedback.textContent = "";
    } else if (lower.includes("theme") || lower.includes("palette") || lower.includes("token")) {
      openBrowserTab("spec");
      searchFeedback.textContent = "";
    } else {
      addressUrl.textContent = `sara://search?q=${encodeURIComponent(q)}`;
      searchFeedback.textContent = `Preview mode: SĀRA would search privately for “${q}” with zero tracking.`;
    }
  });

  // Mobile menu
  const menuToggle = document.getElementById("menuToggle");
  const mobileNav = document.getElementById("mobileNav");

  menuToggle.addEventListener("click", () => {
    const expanded = menuToggle.getAttribute("aria-expanded") === "true";
    menuToggle.setAttribute("aria-expanded", String(!expanded));
    mobileNav.hidden = expanded;
  });

  mobileNav.querySelectorAll("a").forEach((link) => {
    link.addEventListener("click", () => {
      menuToggle.setAttribute("aria-expanded", "false");
      mobileNav.hidden = true;
    });
  });

  // Study Sheet modal
  const studyModal = document.getElementById("studyModal");
  const openStudyModal = document.getElementById("openStudyModal");

  function closeStudyModal() {
    studyModal.hidden = true;
    document.body.style.overflow = "";
  }

  openStudyModal.addEventListener("click", () => {
    studyModal.hidden = false;
    document.body.style.overflow = "hidden";
  });

  studyModal.querySelectorAll("[data-close-modal]").forEach((el) => {
    el.addEventListener("click", closeStudyModal);
  });

  document.addEventListener("keydown", (e) => {
    if (e.key === "Escape" && !studyModal.hidden) closeStudyModal();
  });

  // Waitlist form (honest local preview confirmation)
  const waitlistForm = document.getElementById("waitlistForm");
  const waitlistEmail = document.getElementById("waitlistEmail");
  const waitlistPlatform = document.getElementById("waitlistPlatform");
  const waitlistFeedback = document.getElementById("waitlistFeedback");

  waitlistForm.addEventListener("submit", (e) => {
    e.preventDefault();
    const email = waitlistEmail.value.trim();
    const platform = waitlistPlatform.value;
    if (!email) return;
    waitlistFeedback.textContent = `Noted locally for ${email} (${platform}). Connect a backend endpoint when opening public signups.`;
    waitlistFeedback.classList.add("is-success");
    waitlistForm.reset();
  });
})();
