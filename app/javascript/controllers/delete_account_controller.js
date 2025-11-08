import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["modal", "emailInput", "confirmButton", "errorMessage", "emailDisplay"]
  static values = { userEmail: String }

  connect() {
    // Close modal with Escape key
    this._handleEscape = this._handleEscape.bind(this)
    document.addEventListener('keydown', this._handleEscape)
  }

  disconnect() {
    document.removeEventListener('keydown', this._handleEscape)
  }

  open() {
    this.modalTarget.classList.remove('hidden')
    this.modalTarget.classList.add('flex')
    this.emailInputTarget.value = ''
    this._updateButtonState(false)
    
    // Trigger animation
    setTimeout(() => {
      this.modalTarget.classList.remove('opacity-0')
      this.modalTarget.querySelector('.modal-content').classList.remove('scale-95')
      this.modalTarget.querySelector('.modal-content').classList.add('scale-100')
    }, 10)
  }

  close() {
    this.modalTarget.classList.add('opacity-0')
    this.modalTarget.querySelector('.modal-content').classList.remove('scale-100')
    this.modalTarget.querySelector('.modal-content').classList.add('scale-95')
    
    setTimeout(() => {
      this.modalTarget.classList.add('hidden')
      this.modalTarget.classList.remove('flex')
    }, 300)
  }

  validateEmail() {
    const inputValue = this.emailInputTarget.value.trim()
    const isValid = inputValue === this.userEmailValue
    
    this._updateButtonState(isValid)
    this._showError(!isValid && inputValue.length > 0)
  }

  // Private methods
  _updateButtonState(isEnabled) {
    if (isEnabled) {
      this.confirmButtonTarget.disabled = false
      this.confirmButtonTarget.classList.remove('opacity-50', 'cursor-not-allowed')
      this.confirmButtonTarget.classList.add('opacity-100', 'cursor-pointer', 'hover:bg-red-700')
    } else {
      this.confirmButtonTarget.disabled = true
      this.confirmButtonTarget.classList.add('opacity-50', 'cursor-not-allowed')
      this.confirmButtonTarget.classList.remove('opacity-100', 'cursor-pointer', 'hover:bg-red-700')
    }
  }

  _showError(show) {
    if (show) {
      this.errorMessageTarget.classList.remove('hidden')
    } else {
      this.errorMessageTarget.classList.add('hidden')
    }
  }

  _handleEscape(event) {
    if (event.key === 'Escape' && !this.modalTarget.classList.contains('hidden')) {
      this.close()
    }
  }

  // Handle backdrop click
  backdropClick(event) {
    if (event.target === this.modalTarget) {
      this.close()
    }
  }
}