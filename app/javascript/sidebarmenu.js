
document.addEventListener("turbo:load", () => {
  "use strict";

  const currentUrl = window.location.href;
  const links = document.querySelectorAll("#sidebarnav a");

  // Auto-select active menu
  links.forEach(link => {
    if (link.href === currentUrl) {
      link.classList.add("active");

      let parent = link.parentElement;
      while (parent && !parent.classList.contains("sidebar-nav")) {
        if (parent.tagName === "LI") {
          parent.classList.add("active", "selected");
        }
        if (parent.tagName === "UL") {
          parent.classList.add("in");
        }
        parent = parent.parentElement;
      }
    }
  });

  // Toggle submenu
  document.querySelectorAll("#sidebarnav > li > a.has-arrow").forEach(link => {
    link.addEventListener("click", e => {
      e.preventDefault();
      const submenu = link.nextElementSibling;
      submenu?.classList.toggle("in");
      link.classList.toggle("active");
    });
  });
});
