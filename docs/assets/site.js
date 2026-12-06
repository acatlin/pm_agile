// Shared header, footer and copy buttons for every page.
(function () {
  const REPO = "https://github.com/acatlin/pm_agile";
  const pages = [
    ["index.html", "Start"],
    ["basics.html", "Agile basics"],
    ["product-loop.html", "Product loop"],
    ["ai-products.html", "AI products"],
    ["agentic.html", "Agentic debate"],
    ["resources.html", "Resources"],
    null,
    ["demo.html", "Demo"],
    ["assignment.html", "Assignment"],
    ["tutor.html", "AI tutor"],
    null,
    ["instructor.html", "Instructor kit"]
  ];
  const here = location.pathname.split("/").pop() || "index.html";
  const links = pages.map(p => p === null
    ? '<span class="sep"></span>'
    : `<a href="${p[0]}"${p[0] === here ? ' class="here" aria-current="page"' : ""}>${p[1]}</a>`).join("");

  const header = document.getElementById("site-header");
  if (header) {
    header.className = "site-header";
    header.innerHTML = `<div class="inner">
      <a class="brand" href="index.html">Agile <span>&times;</span> AI Product Management</a>
      <nav class="main" aria-label="Site">${links}</nav>
    </div>`;
  }
  const footer = document.getElementById("site-footer");
  if (footer) {
    footer.className = "site-footer";
    footer.innerHTML = `<div class="inner">A teaching module on agile thinking for AI product management.
      All linked readings and videos are free to access and belong to their authors.
      <a href="${REPO}">Source on GitHub</a>.</div>`;
  }

  // Copy buttons on prompt blocks.
  document.querySelectorAll(".prompt").forEach(block => {
    const pre = block.querySelector("pre");
    if (!pre) return;
    const btn = document.createElement("button");
    btn.className = "copy";
    btn.type = "button";
    btn.textContent = "Copy";
    btn.addEventListener("click", async () => {
      try {
        await navigator.clipboard.writeText(pre.innerText);
        btn.textContent = "Copied";
      } catch (e) {
        const range = document.createRange();
        range.selectNodeContents(pre);
        const sel = getSelection();
        sel.removeAllRanges();
        sel.addRange(range);
        btn.textContent = "Selected: press Ctrl+C";
      }
      setTimeout(() => (btn.textContent = "Copy"), 2000);
    });
    block.appendChild(btn);
  });
})();
