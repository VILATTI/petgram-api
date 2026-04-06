class Users::SessionsController < Devise::SessionsController
  respond_to :json

  skip_before_action :require_no_authentication, only: :create
  skip_before_action :verify_signed_out_user, only: :destroy

  private

  def respond_with(resource, _opts = {})
    render json: {
      message: 'Logged in successfully',
      user: user_json(resource)
    }, status: :ok
  end

  def respond_to_on_destroy
    render json: { message: 'Logged out successfully' }, status: :ok
  end

  def user_json(user)
    {
      id: user.id,
      email: user.email,
      username: user.username
    }
  end
end
