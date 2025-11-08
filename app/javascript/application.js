// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails
import "controllers"


document.addEventListener('click', function(event) {
  const dropdowns = document.querySelectorAll('[data-controller="dropdown"]');
  dropdowns.forEach(dropdown => {
    if (!dropdown.contains(event.target)) {
      const menu = dropdown.querySelector('[data-dropdown-target="menu"]');
      if (menu && !menu.classList.contains('hidden')) {
        menu.classList.add('hidden');
      }
    }
  });
});