require "test_helper"

class AttendanceCorrectionRequestsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @attendance_correction_request = attendance_correction_requests(:one)
  end

  test "should get index" do
    get attendance_correction_requests_url
    assert_response :success
  end

  test "should get new" do
    get new_attendance_correction_request_url
    assert_response :success
  end

  test "should create attendance_correction_request" do
    assert_difference("AttendanceCorrectionRequest.count") do
      post attendance_correction_requests_url, params: { attendance_correction_request: { date: @attendance_correction_request.date, employee_id: @attendance_correction_request.employee_id, reason: @attendance_correction_request.reason, requested_check_in: @attendance_correction_request.requested_check_in, requested_check_out: @attendance_correction_request.requested_check_out, reviewed_by_id: @attendance_correction_request.reviewed_by_id, status: @attendance_correction_request.status } }
    end

    assert_redirected_to attendance_correction_request_url(AttendanceCorrectionRequest.last)
  end

  test "should show attendance_correction_request" do
    get attendance_correction_request_url(@attendance_correction_request)
    assert_response :success
  end

  test "should get edit" do
    get edit_attendance_correction_request_url(@attendance_correction_request)
    assert_response :success
  end

  test "should update attendance_correction_request" do
    patch attendance_correction_request_url(@attendance_correction_request), params: { attendance_correction_request: { date: @attendance_correction_request.date, employee_id: @attendance_correction_request.employee_id, reason: @attendance_correction_request.reason, requested_check_in: @attendance_correction_request.requested_check_in, requested_check_out: @attendance_correction_request.requested_check_out, reviewed_by_id: @attendance_correction_request.reviewed_by_id, status: @attendance_correction_request.status } }
    assert_redirected_to attendance_correction_request_url(@attendance_correction_request)
  end

  test "should destroy attendance_correction_request" do
    assert_difference("AttendanceCorrectionRequest.count", -1) do
      delete attendance_correction_request_url(@attendance_correction_request)
    end

    assert_redirected_to attendance_correction_requests_url
  end
end
