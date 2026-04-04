class UsersController < ApplicationController
  INVITE_CODE = "12376"

  def invite_code
  end

  def verify_code
    if params[:code] == INVITE_CODE
      session[:invite_verified] = true
      redirect_to register_path
    else
      flash.now[:code_error] = "Incorrect code"
      render :invite_code, status: :unprocessable_entity
    end
  end

  def new
    redirect_to signup_path unless session[:invite_verified]
    @user = User.new
  end

  def create
    redirect_to signup_path and return unless session[:invite_verified]

    @user = User.new(user_params)
    if params[:user][:password] != params[:user][:password_confirmation]
      @user.errors.add(:password_confirmation, "doesn't match password")
      render :new, status: :unprocessable_entity
    elsif @user.save
      session.delete(:invite_verified)
      redirect_to signup_success_path
    else
      render :new, status: :unprocessable_entity
    end
  end

  def success
  end

  private

  def user_params
    params.require(:user).permit(:email, :username, :password, :password_confirmation)
  end
end
