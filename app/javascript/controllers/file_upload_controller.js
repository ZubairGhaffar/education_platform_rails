import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["input", "fileNameDisplay", "fileNameText", "preview", "submit"]

 // In your file_upload_controller.js, update the connect method:
connect() {
  console.log("File upload controller connected")
  console.log("Input target:", this.inputTarget)
  console.log("Submit target:", this.submitTarget)
}

  handleFileSelect(event) {
    const file = event.target.files[0]
    
    if (file) {
      this.showFileName(file)
      this.enableSubmitButton()
      this.showPreview(file)
    } else {
      this.clearFile()
    }
  }

  showFileName(file) {
    this.fileNameTextTarget.textContent = file.name
    this.fileNameDisplayTarget.classList.remove("hidden")
  }

  enableSubmitButton() {
    this.submitTarget.disabled = false
    this.submitTarget.classList.remove("opacity-50", "cursor-not-allowed")
  }

  showPreview(file) {
    this.clearPreview()
    
    if (file.type.startsWith('image/')) {
      this.previewImage(file)
    } else if (file.type === 'application/pdf') {
      this.previewPDF(file)
    } else {
      this.previewGeneric(file)
    }
  }

  previewImage(file) {
    const reader = new FileReader()
    reader.onload = (e) => {
      const img = document.createElement('img')
      img.src = e.target.result
      img.className = "max-w-full h-auto max-h-48 rounded-lg shadow-md"
      this.previewTarget.innerHTML = ''
      this.previewTarget.appendChild(img)
      this.previewTarget.classList.remove("hidden")
    }
    reader.readAsDataURL(file)
  }

  previewPDF(file) {
    this.previewTarget.innerHTML = `
      <div class="bg-red-100 border border-red-300 rounded-lg p-4 text-center">
        <svg class="w-12 h-12 text-red-500 mx-auto mb-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"></path>
        </svg>
        <p class="text-red-700 font-medium">PDF Document</p>
        <p class="text-red-600 text-sm">${file.name}</p>
      </div>
    `
    this.previewTarget.classList.remove("hidden")
  }

  previewGeneric(file) {
    this.previewTarget.innerHTML = `
      <div class="bg-gray-100 border border-gray-300 rounded-lg p-4 text-center">
        <svg class="w-12 h-12 text-gray-500 mx-auto mb-2" fill="none" stroke="currentColor" viewBox="0 0 24 24">
          <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"></path>
        </svg>
        <p class="text-gray-700 font-medium">${file.type.split('/')[1]?.toUpperCase() || 'File'} Document</p>
        <p class="text-gray-600 text-sm">${file.name}</p>
      </div>
    `
    this.previewTarget.classList.remove("hidden")
  }

  clearPreview() {
    this.previewTarget.innerHTML = ''
    this.previewTarget.classList.add("hidden")
  }

  clearFile() {
    this.inputTarget.value = ''
    this.fileNameDisplayTarget.classList.add("hidden")
    this.clearPreview()
    this.submitTarget.disabled = true
    this.submitTarget.classList.add("opacity-50", "cursor-not-allowed")
  }
}