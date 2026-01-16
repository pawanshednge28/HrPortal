class EmployeeDocumentsController < ApplicationController
  before_action :set_employee_document, only: %i[ show edit update destroy ]

  # GET /employee_documents or /employee_documents.json
  def index
    @employee_documents = policy_scope(EmployeeDocument)
  end

  # GET /employee_documents/1 or /employee_documents/1.json
  def show
  end

  # GET /employee_documents/new
  def new
    @employee_document = EmployeeDocument.new
    authorize @employee_document
  end

  # GET /employee_documents/1/edit
  def edit
  end

  # POST /employee_documents or /employee_documents.json
  def create
    @employee_document = EmployeeDocument.new(employee_document_params)
    authorize @employee_document

    respond_to do |format|
      if @employee_document.save
        format.html { redirect_to @employee_document, notice: "Employee document was successfully created." }
        format.json { render :show, status: :created, location: @employee_document }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @employee_document.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /employee_documents/1 or /employee_documents/1.json
  def update
    respond_to do |format|
      if @employee_document.update(employee_document_params)
        format.html { redirect_to @employee_document, notice: "Employee document was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @employee_document }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @employee_document.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /employee_documents/1 or /employee_documents/1.json
  def destroy
    @employee_document.destroy!

    respond_to do |format|
      format.html { redirect_to employee_documents_path, notice: "Employee document was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_employee_document
      @employee_document = EmployeeDocument.find(params.expect(:id))
      authorize @employee_document
    end

    # Only allow a list of trusted parameters through.
    def employee_document_params
      params.expect(employee_document: [ :employee_id, :document_type, :description, :file ])
    end
end
