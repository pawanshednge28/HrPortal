class SalaryStructuresController < ApplicationController
  before_action :set_salary_structure, only: %i[ show edit update destroy ]

  # GET /salary_structures or /salary_structures.json
  def index
    @salary_structures = policy_scope(SalaryStructure)
  end

  # GET /salary_structures/1 or /salary_structures/1.json
  def show
  end

  # GET /salary_structures/new
  def new
    @salary_structure = SalaryStructure.new
    authorize @salary_structure
  end

  # GET /salary_structures/1/edit
  def edit
  end

  # POST /salary_structures or /salary_structures.json
  def create
    @salary_structure = SalaryStructure.new(salary_structure_params)
    authorize @salary_structure

    respond_to do |format|
      if @salary_structure.save
        format.html { redirect_to @salary_structure, notice: "Salary structure was successfully created." }
        format.json { render :show, status: :created, location: @salary_structure }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @salary_structure.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /salary_structures/1 or /salary_structures/1.json
  def update
    respond_to do |format|
      if @salary_structure.update(salary_structure_params)
        format.html { redirect_to @salary_structure, notice: "Salary structure was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @salary_structure }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @salary_structure.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /salary_structures/1 or /salary_structures/1.json
  def destroy
    @salary_structure.destroy!

    respond_to do |format|
      format.html { redirect_to salary_structures_path, notice: "Salary structure was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_salary_structure
      @salary_structure = SalaryStructure.find(params.expect(:id))
      authorize @salary_structure
    end

    # Only allow a list of trusted parameters through.
    def salary_structure_params
      params.expect(salary_structure: [ :employee_id, :basic, :allowances, :deductions, :effective_from ])
    end
end
