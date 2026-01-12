# Pin npm packages by running ./bin/importmap

pin "application"
pin "@hotwired/turbo-rails", to: "turbo.min.js"
pin "@hotwired/stimulus", to: "stimulus.min.js"
pin "@hotwired/stimulus-loading", to: "stimulus-loading.js"
pin_all_from "app/javascript/controllers", under: "controllers"
pin "jquery", to: "https://cdn.jsdelivr.net/npm/jquery@3.7.1/dist/jquery.min.js"
pin "bootstrap", to: "https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.bundle.min.js"

pin "sidebarmenu"

pin "waves"

pin "app"
pin "app.init"
pin "app.init.dark"
pin "app.init.horizontal"
pin "app.init.iconbar"
pin "app.init.mini-sidebar"

pin "app-style-switcher"
pin "app-style-switcher.horizontal"

pin "custom"


