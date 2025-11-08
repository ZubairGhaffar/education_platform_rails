// app/javascript/controllers/assignment_questions_controller.js
import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["container"]
  static values = { index: Number }

  connect() {
    // Initialize with the current number of question fields
    this.indexValue = this.containerTarget.children.length
  }

  addQuestion(event) {
    event.preventDefault()
    
    const newIndex = this.indexValue
    
    // Create a new question field with unique index
    const newField = `
      <div class="border border-gray-200 rounded-lg p-4 bg-gray-50 space-y-3">
        <div>
          <label class="block text-sm font-medium text-gray-700 mb-1">Question</label>
          <textarea 
            name="assignment[questions_attributes][${newIndex}][content]" 
            rows="2" 
            class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-2 focus:ring-blue-500 focus:border-blue-500" 
            required="required"
            placeholder="Enter your question here..."></textarea>
        </div>

        <div class="grid grid-cols-2 gap-4">
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Type</label>
            <select 
              name="assignment[questions_attributes][${newIndex}][question_type]" 
              class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-2 focus:ring-blue-500 focus:border-blue-500">
              <option value="text">Text</option>
              <option value="multiple_choice">Multiple Choice</option>
            </select>
          </div>
          <div>
            <label class="block text-sm font-medium text-gray-700 mb-1">Points</label>
            <input 
              type="number" 
              name="assignment[questions_attributes][${newIndex}][points]" 
              value="1" 
              min="0" 
              step="1" 
              class="w-full px-3 py-2 border border-gray-300 rounded-md shadow-sm focus:ring-2 focus:ring-blue-500 focus:border-blue-500" 
              required="required">
          </div>
        </div>

        <button type="button" 
                data-action="click->assignment-questions#removeQuestion"
                class="text-red-600 text-sm hover:text-red-800">
          Remove Question
        </button>
        
        <input type="hidden" name="assignment[questions_attributes][${newIndex}][_destroy]" class="destroy-field" value="false">
      </div>
    `
    
    this.containerTarget.insertAdjacentHTML('beforeend', newField)
    this.indexValue++
  }

  removeQuestion(event) {
    event.preventDefault()
    
    const questionElement = event.target.closest('.border')
    const destroyField = questionElement.querySelector('.destroy-field')
    
    if (destroyField) {
      destroyField.value = "1"
      questionElement.style.display = 'none'
    } else {
      // For new records, just remove the element
      if (this.containerTarget.children.length > 1) {
        questionElement.remove()
      }
    }
  }
}