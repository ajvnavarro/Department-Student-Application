import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["switch", "label"]

  connect() {
    this.sync()
  }

  toggle() {
    const theme = this.switchTarget.checked ? "dark" : "light"
    document.documentElement.setAttribute("data-bs-theme", theme)
    localStorage.setItem("theme", theme)
    this.sync()
  }

  sync() {
    const dark = document.documentElement.getAttribute("data-bs-theme") === "dark"
    this.switchTarget.checked = dark
    this.labelTarget.textContent = dark ? "🌙 Dark mode" : "☀️ Light mode"
  }
}