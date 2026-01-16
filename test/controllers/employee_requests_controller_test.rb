require "test_helper"

class EmployeeRequestsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @employee_request = employee_requests(:one)
  end

  test "should get index" do
    get employee_requests_url
    assert_response :success
  end

  test "should get new" do
    get new_employee_request_url
    assert_response :success
  end

  test "should create employee_request" do
    assert_difference("EmployeeRequest.count") do
      post employee_requests_url, params: { employee_request: { amount: @employee_request.amount, applied_on: @employee_request.applied_on, approved_on: @employee_request.approved_on, details: @employee_request.details, employee_id: @employee_request.employee_id, from_date: @employee_request.from_date, reason: @employee_request.reason, status: @employee_request.status, to_date: @employee_request.to_date, type: @employee_request.type } }
    end

    assert_redirected_to employee_request_url(EmployeeRequest.last)
  end

  test "should show employee_request" do
    get employee_request_url(@employee_request)
    assert_response :success
  end

  test "should get edit" do
    get edit_employee_request_url(@employee_request)
    assert_response :success
  end

  test "should update employee_request" do
    patch employee_request_url(@employee_request), params: { employee_request: { amount: @employee_request.amount, applied_on: @employee_request.applied_on, approved_on: @employee_request.approved_on, details: @employee_request.details, employee_id: @employee_request.employee_id, from_date: @employee_request.from_date, reason: @employee_request.reason, status: @employee_request.status, to_date: @employee_request.to_date, type: @employee_request.type } }
    assert_redirected_to employee_request_url(@employee_request)
  end

  test "should destroy employee_request" do
    assert_difference("EmployeeRequest.count", -1) do
      delete employee_request_url(@employee_request)
    end

    assert_redirected_to employee_requests_url
  end
end
