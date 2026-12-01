// Tutup menu mobile bainhira klik link
document.querySelectorAll(".navbar-nav .nav-link").forEach(function (link) {
  link.addEventListener("click", function () {
    var menu = document.getElementById("menu");
    if (menu.classList.contains("show")) {
      bootstrap.Collapse.getOrCreateInstance(menu).hide();
    }
  });
});
// Hamoos alert sorin hafoin segundu 5
setTimeout(function () {
  document.querySelectorAll(".alert").forEach(function (a) { a.remove(); });
}, 5000);
