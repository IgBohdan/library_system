class ApplicationController < ActionController::Base
  protect_from_forgery with: :exception
  before_action :configure_permitted_parameters, if: :devise_controller?
  # Only allow modern browsers supporting webp images, web push, badges, import maps, CSS nesting, and CSS :has.
  allow_browser versions: :modern

  # Changes to the importmap will invalidate the etag for HTML responses
  stale_when_importmap_changes

  # Authenticate user unless it's an Active Admin controller or static landing page
  before_action :authenticate_user!, unless: :should_skip_authentication?

  protected

  def configure_permitted_parameters
    devise_parameter_sanitizer.permit(:sign_up, keys: [:full_name])
    devise_parameter_sanitizer.permit(:account_update, keys: [:full_name])
  end

    before_action :set_locale # This line was added by user in application_controller.rb and should stay.
  private

  def set_locale
    I18n.locale = params[:locale] || session[:locale] || I18n.default_locale
    session[:locale] = I18n.locale
  end

  def default_url_options
    { locale: I18n.locale }
  end

  def should_skip_authentication?
    self.class.ancestors.include?(ActiveAdmin::BaseController) || # Active Admin controllers
    (controller_name == 'static_pages' && action_name == 'landing_page') # Static landing page
  end
end
