import "jquery"
import "bootstrap"
import "@hotwired/turbo-rails"

import "controllers"



import "waves"
import "sidebarmenu"

import "app"
import "app.init"
import "app.init.dark"
import "app.init.horizontal"
import "app.init.iconbar"
import "app.init.mini-sidebar"

import "app-style-switcher"
import "app-style-switcher.horizontal"

import "custom"

document.addEventListener("turbo:load", () => {
  setTimeout(() => {
    document.querySelectorAll(".flash").forEach(el => el.remove());
  }, 3000);
});
document.addEventListener("turbo:load", () => {
  document
    .querySelectorAll(
      ".modal-backdrop, .page-overlay, .preloader, .overlay"
    )
    .forEach(el => el.remove());

  document.body.classList.remove("modal-open");
  document.body.style.removeProperty("padding-right");
  })


  document.getElementById("pincode").addEventListener("blur", function () {
    const pincode = this.value;

    if (pincode.length !== 6) return;

    fetch(`/pincode/${pincode}`)
      .then(response => response.json())
      .then(data => {
        if (data.Status === "Success") {
          const details = data.PostOffice[0];

          document.getElementById("city").value = details.District;
          document.getElementById("address").value = details.Name;
          document.getElementById("state").value = details.State;
          document.getElementById("district").value = details.District;
          document.getElementById("postoffice").value = details.BranchType;
        } else {
          alert("Invalid Pincode");
        }
      })
      .catch(error => console.error(error));
  });

