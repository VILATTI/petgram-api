class Users::RegistrationsController < Devise::RegistrationsController
  respond_to :json

  skip_before_action :require_no_authentication, only: :create

  before_action :configure_sign_up_params, only: [:create]

  protected

  def configure_sign_up_params
    devise_parameter_sanitizer.permit(:sign_up, keys: [:username])
  end

  private

  def respond_with(resource, _opts = {})
    if resource.persisted?
      render json: {
        message: 'Signed up successfully',
        user: user_json(resource)
      }, status: :created
    else
      render json: {
        errors: resource.errors.full_messages
      }, status: :unprocessable_entity
    end
  end

  def user_json(user)
    {
      id: user.id,
      email: user.email,
      username: user.username
    }
  end
end
