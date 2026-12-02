(function () {
  var toggle = document.querySelector(".masthead__toggle");
  var nav = document.getElementById("site-nav");

  if (!toggle || !nav) return;

  toggle.addEventListener("click", function () {
    var isOpen = nav.classList.toggle("is-open");
    toggle.setAttribute("aria-expanded", isOpen);
  });
})();
