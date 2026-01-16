class EmployeeRequestsController < ApplicationController
  before_action :set_employee_request, only: %i[ show edit update destroy ]

  # GET /employee_requests or /employee_requests.json
  def index
    @employee_requests = policy_scope(EmployeeRequest)
  end

  # GET /employee_requests/1 or /employee_requests/1.json
  def show
  end

  # GET /employee_requests/new
  def new
    @employee_request = EmployeeRequest.new
    authorize @employee_request
  end

  # GET /employee_requests/1/edit
  def edit
  end

  # POST /employee_requests or /employee_requests.json
  def create
    @employee_request = EmployeeRequest.new(employee_request_params)
    @employee_request.applied_on ||= Date.current
    if current_user.role_employee?
      @employee_request.employee = current_user.employee
    end
    authorize @employee_request

    respond_to do |format|
      if @employee_request.save
        format.html { redirect_to @employee_request, notice: "Employee request was successfully created." }
        format.json { render :show, status: :created, location: @employee_request }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @employee_request.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /employee_requests/1 or /employee_requests/1.json
  def update
    respond_to do |format|
      if @employee_request.update(employee_request_params)
        format.html { redirect_to @employee_request, notice: "Employee request was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @employee_request }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @employee_request.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /employee_requests/1 or /employee_requests/1.json
  def destroy
    @employee_request.destroy!

    respond_to do |format|
      format.html { redirect_to employee_requests_path, notice: "Employee request was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_employee_request
      @employee_request = EmployeeRequest.find(params.expect(:id))
      authorize @employee_request
    end

    # Only allow a list of trusted parameters through.
    def employee_request_params
      base = [ :type, :from_date, :to_date, :amount, :reason, :details, :attachment ]
      if current_user.role_admin? || current_user.role_hr?
        params.expect(employee_request: base + [ :employee_id, :status, :approved_on, :applied_on ])
      elsif current_user.role_manager?
        params.expect(employee_request: base + [ :status, :approved_on, :applied_on ])
      else
        params.expect(employee_request: base)
      end
    end
end
