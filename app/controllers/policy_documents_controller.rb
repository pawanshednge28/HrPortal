class PolicyDocumentsController < ApplicationController
  before_action :set_policy_document, only: %i[ show edit update destroy ]

  # GET /policy_documents or /policy_documents.json
  def index
    @policy_documents = policy_scope(PolicyDocument)
  end

  # GET /policy_documents/1 or /policy_documents/1.json
  def show
  end

  # GET /policy_documents/new
  def new
    @policy_document = PolicyDocument.new
    authorize @policy_document
  end

  # GET /policy_documents/1/edit
  def edit
  end

  # POST /policy_documents or /policy_documents.json
  def create
    @policy_document = PolicyDocument.new(policy_document_params)
    @policy_document.created_by = current_user
    authorize @policy_document

    respond_to do |format|
      if @policy_document.save
        format.html { redirect_to @policy_document, notice: "Policy document was successfully created." }
        format.json { render :show, status: :created, location: @policy_document }
      else
        format.html { render :new, status: :unprocessable_entity }
        format.json { render json: @policy_document.errors, status: :unprocessable_entity }
      end
    end
  end

  # PATCH/PUT /policy_documents/1 or /policy_documents/1.json
  def update
    respond_to do |format|
      if @policy_document.update(policy_document_params)
        format.html { redirect_to @policy_document, notice: "Policy document was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @policy_document }
      else
        format.html { render :edit, status: :unprocessable_entity }
        format.json { render json: @policy_document.errors, status: :unprocessable_entity }
      end
    end
  end

  # DELETE /policy_documents/1 or /policy_documents/1.json
  def destroy
    @policy_document.destroy!

    respond_to do |format|
      format.html { redirect_to policy_documents_path, notice: "Policy document was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_policy_document
      @policy_document = PolicyDocument.find(params.expect(:id))
      authorize @policy_document
    end

    # Only allow a list of trusted parameters through.
    def policy_document_params
      params.expect(policy_document: [ :title, :category, :requires_acknowledgement, :audience, :department_id, :file ])
    end
end
