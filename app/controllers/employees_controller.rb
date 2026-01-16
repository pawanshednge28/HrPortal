class EmployeesController < ApplicationController
  before_action :set_employee, only: %i[ show edit update destroy ]

  # GET /employees or /employees.json
  def index
    @employees = policy_scope(Employee)
    authorize Employee
  end

  # GET /employees/1 or /employees/1.json
  def show
  end

  # GET /employees/new
  def new
    @employee = Employee.new
    @employee.build_user
    authorize @employee
  end

  # GET /employees/1/edit
  def edit
    @employee.build_user if @employee.user.nil?
  end

  # POST /employees or /employees.json
  def create
    @employee = Employee.new(employee_params)
    authorize @employee
    ensure_user_password(@employee)

    respond_to do |format|
      if @employee.save
        format.html { redirect_to @employee, notice: "Employee was successfully created." }
        format.json { render :show, status: :created, location: @employee }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @employee.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /employees/1 or /employees/1.json
  def update
    respond_to do |format|
      @employee.assign_attributes(employee_params)
      ensure_user_password(@employee)

      if @employee.save
        format.html { redirect_to @employee, notice: "Employee was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @employee }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @employee.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /employees/1 or /employees/1.json
  def destroy
    @employee.destroy!

    respond_to do |format|
      format.html { redirect_to employees_path, notice: "Employee was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_employee
      @employee = Employee.find(params.expect(:id))
      authorize @employee
    end

    # Only allow a list of trusted parameters through.
    def employee_params
      if current_user.role_admin? || current_user.role_hr?
        permitted = params.expect(employee: [ :user_id, :department_id, :employee_code, :designation, :reporting_manager_id, :joining_date, :employment_type, :status, :phone, :address, :emergency_contact_name, :emergency_contact_phone, :date_of_birth, user_attributes: [ :first_name, :last_name, :email, :role, :password, :password_confirmation ] ])
        permitted.delete(:user_attributes) if permitted[:user_id].present?
        permitted
      else
        params.expect(employee: [ :phone, :address, :emergency_contact_name, :emergency_contact_phone ])
      end
    end

    def ensure_user_password(employee)
      return if employee.user.nil?
      return if employee.user.persisted? && employee.user.encrypted_password.present?
      return if employee.user.password.present?

      generated_password = SecureRandom.base58(12)
      employee.user.password = generated_password
      employee.user.password_confirmation = generated_password
    end
end
