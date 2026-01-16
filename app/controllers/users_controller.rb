class UsersController < ApplicationController
  before_action :set_user, only: %i[edit update]

  def index
    @users = policy_scope(User).order(:email)
    authorize User
  end

  def new
    @user = User.new
    authorize @user
  end

  def create
    @user = User.new(user_params)
    authorize @user

    if @user.save
      redirect_to users_path, notice: "User was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def edit
  end

  def update
    if @user.update(user_params)
      redirect_to users_path, notice: "User was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def reset_password
    @user = User.find(params.expect(:id))
    authorize @user
    @user.send_reset_password_instructions
    redirect_to users_path, notice: "Password reset instructions sent to #{@user.email}."
  end

  private

  def set_user
    @user = User.find(params.expect(:id))
    authorize @user
  end

  def user_params
    attrs = params.expect(user: %i[first_name last_name role email password password_confirmation])
    if attrs[:password].blank? && attrs[:password_confirmation].blank?
      attrs = attrs.except(:password, :password_confirmation)
    end
    attrs
  end
end
