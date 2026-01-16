class LeaveRequestsController < ApplicationController
  before_action :set_leave_request, only: %i[ show edit update destroy ]

  # GET /leave_requests or /leave_requests.json
  def index
    @leave_requests = policy_scope(LeaveRequest)
    respond_to do |format|
      format.html
      format.json
      format.csv do
        send_data LeaveRequest.to_csv(@leave_requests),
                  filename: "leave-requests-#{Date.current}.csv"
      end
    end
  end

  # GET /leave_requests/1 or /leave_requests/1.json
  def show
  end

  # GET /leave_requests/new
  def new
    @leave_request = LeaveRequest.new
    authorize @leave_request
  end

  # GET /leave_requests/1/edit
  def edit
  end

  # POST /leave_requests or /leave_requests.json
  def create
    @leave_request = LeaveRequest.new(leave_request_params)
    @leave_request.applied_on ||= Date.current
    if current_user.role_employee?
      @leave_request.employee = current_user.employee
    end
    authorize @leave_request

    respond_to do |format|
      if @leave_request.save
        format.html { redirect_to @leave_request, notice: "Leave request was successfully created." }
        format.json { render :show, status: :created, location: @leave_request }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @leave_request.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /leave_requests/1 or /leave_requests/1.json
  def update
    respond_to do |format|
      if @leave_request.update(leave_request_params)
        if @leave_request.saved_change_to_status? && (@leave_request.status_approved? || @leave_request.status_rejected?)
          LeaveRequestMailer.with(leave_request: @leave_request).status_updated.deliver_later
        end
        format.html { redirect_to @leave_request, notice: "Leave request was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @leave_request }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @leave_request.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /leave_requests/1 or /leave_requests/1.json
  def destroy
    @leave_request.destroy!

    respond_to do |format|
      format.html { redirect_to leave_requests_path, notice: "Leave request was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_leave_request
      @leave_request = LeaveRequest.find(params.expect(:id))
      authorize @leave_request
    end

    # Only allow a list of trusted parameters through.
    def leave_request_params
      base = [ :employee_id, :leave_type_id, :start_date, :end_date, :reason, :applied_on, :attachment ]
      if current_user.role_admin? || current_user.role_hr?
        params.expect(leave_request: base + [ :status, :manager_id, :hr_id ])
      elsif current_user.role_manager?
        params.expect(leave_request: base + [ :status, :manager_id ])
      else
        params.expect(leave_request: base)
      end
    end
end
