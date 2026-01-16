class PayrollRecordsController < ApplicationController
  before_action :set_payroll_record, only: %i[ show edit update destroy ]

  # GET /payroll_records or /payroll_records.json
  def index
    @payroll_records = policy_scope(PayrollRecord)
  end

  # GET /payroll_records/1 or /payroll_records/1.json
  def show
  end

  # GET /payroll_records/new
  def new
    @payroll_record = PayrollRecord.new
    authorize @payroll_record
  end

  # GET /payroll_records/1/edit
  def edit
  end

  # POST /payroll_records or /payroll_records.json
  def create
    @payroll_record = PayrollRecord.new(payroll_record_params)
    authorize @payroll_record

    respond_to do |format|
      if @payroll_record.save
        format.html { redirect_to @payroll_record, notice: "Payroll record was successfully created." }
        format.json { render :show, status: :created, location: @payroll_record }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @payroll_record.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /payroll_records/1 or /payroll_records/1.json
  def update
    respond_to do |format|
      if @payroll_record.update(payroll_record_params)
        format.html { redirect_to @payroll_record, notice: "Payroll record was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @payroll_record }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @payroll_record.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /payroll_records/1 or /payroll_records/1.json
  def destroy
    @payroll_record.destroy!

    respond_to do |format|
      format.html { redirect_to payroll_records_path, notice: "Payroll record was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_payroll_record
      @payroll_record = PayrollRecord.find(params.expect(:id))
      authorize @payroll_record
    end

    # Only allow a list of trusted parameters through.
    def payroll_record_params
      params.expect(payroll_record: [ :employee_id, :pay_period, :basic, :allowances, :deductions, :net_pay, :status ])
    end
end
