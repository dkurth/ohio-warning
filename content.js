(function () {
  const match = location.hostname.match(/^([a-z0-9-]+)\.console\.aws\.amazon\.com$/);
  if (!match || match[1] === "us-east-1") return;

  const banner = document.createElement("div");
  banner.textContent = "WARNING! You may be in Ohio!";
  Object.assign(banner.style, {
    position: "fixed",
    top: "0",
    left: "0",
    right: "0",
    zIndex: "2147483647",
    background: "#c8102e",
    color: "#fff",
    font: "bold 24px sans-serif",
    textAlign: "center",
    padding: "16px",
    boxShadow: "0 2px 8px rgba(0,0,0,.4)",
  });

  const close = document.createElement("span");
  close.textContent = " \u2715";
  close.style.cssText = "cursor:pointer;margin-left:16px;";
  close.addEventListener("click", () => banner.remove());
  banner.appendChild(close);

  (document.body || document.documentElement).prepend(banner);
})();
