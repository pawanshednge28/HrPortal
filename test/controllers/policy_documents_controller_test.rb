require "test_helper"

class PolicyDocumentsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @policy_document = policy_documents(:one)
  end

  test "should get index" do
    get policy_documents_url
    assert_response :success
  end

  test "should get new" do
    get new_policy_document_url
    assert_response :success
  end

  test "should create policy_document" do
    assert_difference("PolicyDocument.count") do
      post policy_documents_url, params: { policy_document: { category: @policy_document.category, created_by_id: @policy_document.created_by_id, requires_acknowledgement: @policy_document.requires_acknowledgement, title: @policy_document.title } }
    end

    assert_redirected_to policy_document_url(PolicyDocument.last)
  end

  test "should show policy_document" do
    get policy_document_url(@policy_document)
    assert_response :success
  end

  test "should get edit" do
    get edit_policy_document_url(@policy_document)
    assert_response :success
  end

  test "should update policy_document" do
    patch policy_document_url(@policy_document), params: { policy_document: { category: @policy_document.category, created_by_id: @policy_document.created_by_id, requires_acknowledgement: @policy_document.requires_acknowledgement, title: @policy_document.title } }
    assert_redirected_to policy_document_url(@policy_document)
  end

  test "should destroy policy_document" do
    assert_difference("PolicyDocument.count", -1) do
      delete policy_document_url(@policy_document)
    end

    assert_redirected_to policy_documents_url
  end
end
