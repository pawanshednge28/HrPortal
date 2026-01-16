// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails
import "@hotwired/turbo-rails"
import "controllers"

const toggleSidebarCollapsed = () => {
  document.body.classList.toggle("sidebar-collapsed")
}

const openSidebar = () => {
  document.body.classList.add("sidebar-open")
}

const closeSidebar = () => {
  document.body.classList.remove("sidebar-open")
}

const bindSidebarControls = () => {
  const collapseButton = document.getElementById("sidebarCollapse")
  const openButton = document.getElementById("sidebarOpen")
  const overlay = document.getElementById("sidebarOverlay")

  collapseButton?.addEventListener("click", toggleSidebarCollapsed)
  openButton?.addEventListener("click", openSidebar)
  overlay?.addEventListener("click", closeSidebar)

  document.querySelectorAll("[data-submenu-target]").forEach((toggle) => {
    toggle.addEventListener("click", () => {
      const targetId = toggle.getAttribute("data-submenu-target")
      const submenu = document.getElementById(targetId)
      submenu?.classList.toggle("show")
    })
  })

  document.querySelectorAll(".nav-submenu").forEach((submenu) => {
    if (submenu.querySelector(".nav-link.active")) {
      submenu.classList.add("show")
    }
  })
}

document.addEventListener("turbo:load", bindSidebarControls)
