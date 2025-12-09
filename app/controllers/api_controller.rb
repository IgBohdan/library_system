class ApiController < ApplicationController
  # CSRF захист не потрібен для API, оскільки його обробляють клієнти API (наприклад, мобільні додатки, JS-фреймворки)
  protect_from_forgery with: :null_session

  # Додайте інші глобальні налаштування для API, такі як автентифікація
  # before_action :authenticate_api_user!
end
