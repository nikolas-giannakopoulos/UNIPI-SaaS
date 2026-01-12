// Configure your import map in config/importmap.rb. Read more: https://github.com/rails/importmap-rails
import "@hotwired/turbo-rails"
import "controllers"

// Dropdowns functionality (notifications & profile)
// Use turbo:load instead of DOMContentLoaded for Turbo compatibility
document.addEventListener('turbo:load', function () {
  // Notifications dropdown
  const notificationsBtn = document.getElementById('notifications-btn');
  const notificationsMenu = document.getElementById('notifications');

  if (notificationsBtn && notificationsMenu) {
    notificationsBtn.addEventListener('click', function (e) {
      e.stopPropagation();
      notificationsMenu.classList.toggle('show');
      // Close profile menu if open
      const profileMenu = document.getElementById('profile-menu');
      if (profileMenu) {
        profileMenu.classList.remove('show');
      }
    });
  }

  // Profile dropdown
  const profileBtn = document.getElementById('profile-btn');
  const profileMenu = document.getElementById('profile-menu');

  if (profileBtn && profileMenu) {
    profileBtn.addEventListener('click', function (e) {
      e.stopPropagation();
      profileMenu.classList.toggle('show');
      // Close notifications if open
      if (notificationsMenu) {
        notificationsMenu.classList.remove('show');
      }
    });
  }

  // Close dropdowns when clicking outside
  document.addEventListener('click', function () {
    if (notificationsMenu) {
      notificationsMenu.classList.remove('show');
    }
    if (profileMenu) {
      profileMenu.classList.remove('show');
    }
  });

  // Prevent dropdown from closing when clicking inside
  [notificationsMenu, profileMenu].forEach(menu => {
    if (menu) {
      menu.addEventListener('click', function (e) {
        e.stopPropagation();
      });
    }
  });
});
