class ProfilesController < ApplicationController
  def show
    @user = current_user
    @employee = current_user.employee
  end

  def edit
    @user = current_user
    @employee = current_user.employee
  end

  def update
    @user = current_user
    @employee = current_user.employee

    User.transaction do
      @user.update!(user_params)
      @employee&.update!(employee_params)
    end

    redirect_to profile_path, notice: "Profile updated successfully."
  rescue ActiveRecord::RecordInvalid
    render :edit, status: :unprocessable_entity
  end

  private

  def user_params
    params.expect(user: %i[first_name last_name avatar])
  end

  def employee_params
    params.expect(employee: %i[phone address emergency_contact_name emergency_contact_phone])
  end
end
