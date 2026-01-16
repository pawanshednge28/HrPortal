class LeaveTypesController < ApplicationController
  before_action :set_leave_type, only: %i[ show edit update destroy ]

  # GET /leave_types or /leave_types.json
  def index
    @leave_types = policy_scope(LeaveType)
  end

  # GET /leave_types/1 or /leave_types/1.json
  def show
  end

  # GET /leave_types/new
  def new
    @leave_type = LeaveType.new
    authorize @leave_type
  end

  # GET /leave_types/1/edit
  def edit
  end

  # POST /leave_types or /leave_types.json
  def create
    @leave_type = LeaveType.new(leave_type_params)
    authorize @leave_type

    respond_to do |format|
      if @leave_type.save
        format.html { redirect_to @leave_type, notice: "Leave type was successfully created." }
        format.json { render :show, status: :created, location: @leave_type }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @leave_type.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /leave_types/1 or /leave_types/1.json
  def update
    respond_to do |format|
      if @leave_type.update(leave_type_params)
        format.html { redirect_to @leave_type, notice: "Leave type was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @leave_type }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @leave_type.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /leave_types/1 or /leave_types/1.json
  def destroy
    @leave_type.destroy!

    respond_to do |format|
      format.html { redirect_to leave_types_path, notice: "Leave type was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_leave_type
      @leave_type = LeaveType.find(params.expect(:id))
      authorize @leave_type
    end

    # Only allow a list of trusted parameters through.
    def leave_type_params
      params.expect(leave_type: [ :name, :code, :default_days, :yearly_limit ])
    end
end
