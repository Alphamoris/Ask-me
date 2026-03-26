/**
 * Learning Analytics Explorer — The Atelier
 * Client-side: scroll reveals, chip fills, copy, spinner, query string pre-fill
 */

/* ── Intersection Observer for scroll reveals ──────────────── */
document.addEventListener("DOMContentLoaded", () => {
  const reveals = document.querySelectorAll(".reveal");

  if ("IntersectionObserver" in window) {
    const observer = new IntersectionObserver(
      (entries) => {
        entries.forEach((entry) => {
          if (entry.isIntersecting) {
            entry.target.classList.add("revealed");

            /* Process any nested .stagger containers */
            const staggers = entry.target.querySelectorAll(".stagger");
            staggers.forEach((stagger) => {
              stagger.classList.add("revealed");
              const children = stagger.children;
              for (let i = 0; i < children.length; i++) {
                children[i].style.transitionDelay = `${i * 0.07}s`;
              }
            });

            /* Apply stagger delays if the element itself is a stagger */
            if (entry.target.classList.contains("stagger")) {
              const children = entry.target.children;
              for (let i = 0; i < children.length; i++) {
                children[i].style.transitionDelay = `${i * 0.07}s`;
              }
            }

            observer.unobserve(entry.target);
          }
        });
      },
      { threshold: 0.08, rootMargin: "0px 0px -20px 0px" }
    );
    reveals.forEach((el) => observer.observe(el));
  } else {
    /* Fallback: just show everything */
    reveals.forEach((el) => el.classList.add("revealed"));
  }

  /* ── Form submit spinner ────────────────────────────────── */
  const form = document.getElementById("query-form");
  if (form) {
    form.addEventListener("submit", () => {
      const btnText = document.querySelector(".btn-text");
      const spinner = document.getElementById("spinner");
      const runBtn = document.getElementById("run-btn");
      if (btnText) btnText.textContent = "Running…";
      if (spinner) spinner.classList.remove("hidden");
      if (runBtn) runBtn.disabled = true;
    });
  }

  /* ── Pre-fill from query string (?q=...) ────────────────── */
  const params = new URLSearchParams(window.location.search);
  const qParam = params.get("q");
  const textarea = document.getElementById("question-input");
  if (qParam && textarea && !textarea.value.trim()) {
    textarea.value = qParam;
  }
});

/* ── Fill textarea from example chip ───────────────────────── */
function fillQuestion(chipEl) {
  const textarea = document.getElementById("question-input");
  if (textarea && chipEl) {
    textarea.value = chipEl.textContent.trim();
    textarea.focus();

    /* Brief gold flash on the chip */
    chipEl.style.borderColor = "var(--gold)";
    chipEl.style.color = "var(--text)";
    setTimeout(() => {
      chipEl.style.borderColor = "";
      chipEl.style.color = "";
    }, 600);
  }
}

/* ── Copy SQL to clipboard ─────────────────────────────────── */
function copySQL() {
  const block = document.getElementById("sql-block");
  if (!block) return;
  const sql = block.innerText;
  navigator.clipboard.writeText(sql).then(() => {
    const btn = document.querySelector(".copy-btn");
    if (btn) {
      const original = btn.innerHTML;
      btn.innerHTML = "<span>✓</span> Copied";
      btn.style.color = "var(--gold)";
      btn.style.borderColor = "var(--gold-dim)";
      setTimeout(() => {
        btn.innerHTML = original;
        btn.style.color = "";
        btn.style.borderColor = "";
      }, 1800);
    }
  });
}
