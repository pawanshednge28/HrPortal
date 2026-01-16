class AttendanceCorrectionRequestsController < ApplicationController
  before_action :set_attendance_correction_request, only: %i[ show edit update destroy ]

  # GET /attendance_correction_requests or /attendance_correction_requests.json
  def index
    @attendance_correction_requests = policy_scope(AttendanceCorrectionRequest)
  end

  # GET /attendance_correction_requests/1 or /attendance_correction_requests/1.json
  def show
  end

  # GET /attendance_correction_requests/new
  def new
    @attendance_correction_request = AttendanceCorrectionRequest.new
    authorize @attendance_correction_request
  end

  # GET /attendance_correction_requests/1/edit
  def edit
  end

  # POST /attendance_correction_requests or /attendance_correction_requests.json
  def create
    @attendance_correction_request = AttendanceCorrectionRequest.new(attendance_correction_request_params)
    if current_user.role_employee?
      @attendance_correction_request.employee = current_user.employee
    end
    authorize @attendance_correction_request

    respond_to do |format|
      if @attendance_correction_request.save
        format.html { redirect_to @attendance_correction_request, notice: "Attendance correction request was successfully created." }
        format.json { render :show, status: :created, location: @attendance_correction_request }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @attendance_correction_request.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /attendance_correction_requests/1 or /attendance_correction_requests/1.json
  def update
    respond_to do |format|
      if @attendance_correction_request.update(attendance_correction_request_params)
        if @attendance_correction_request.saved_change_to_status? && (current_user.role_admin? || current_user.role_hr? || current_user.role_manager?)
          @attendance_correction_request.update_column(:reviewed_by_id, current_user.id)
        end
        format.html { redirect_to @attendance_correction_request, notice: "Attendance correction request was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @attendance_correction_request }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @attendance_correction_request.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /attendance_correction_requests/1 or /attendance_correction_requests/1.json
  def destroy
    @attendance_correction_request.destroy!

    respond_to do |format|
      format.html { redirect_to attendance_correction_requests_path, notice: "Attendance correction request was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_attendance_correction_request
      @attendance_correction_request = AttendanceCorrectionRequest.find(params.expect(:id))
      authorize @attendance_correction_request
    end

    # Only allow a list of trusted parameters through.
    def attendance_correction_request_params
      base = [ :date, :requested_check_in, :requested_check_out, :reason ]
      if current_user.role_admin? || current_user.role_hr?
        params.expect(attendance_correction_request: base + [ :employee_id, :status ])
      elsif current_user.role_manager?
        params.expect(attendance_correction_request: base + [ :status ])
      else
        params.expect(attendance_correction_request: base)
      end
    end
end
