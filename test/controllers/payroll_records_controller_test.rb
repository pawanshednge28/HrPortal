require "test_helper"

class PayrollRecordsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @payroll_record = payroll_records(:one)
  end

  test "should get index" do
    get payroll_records_url
    assert_response :success
  end

  test "should get new" do
    get new_payroll_record_url
    assert_response :success
  end

  test "should create payroll_record" do
    assert_difference("PayrollRecord.count") do
      post payroll_records_url, params: { payroll_record: { allowances: @payroll_record.allowances, basic: @payroll_record.basic, deductions: @payroll_record.deductions, employee_id: @payroll_record.employee_id, net_pay: @payroll_record.net_pay, pay_period: @payroll_record.pay_period, status: @payroll_record.status } }
    end

    assert_redirected_to payroll_record_url(PayrollRecord.last)
  end

  test "should show payroll_record" do
    get payroll_record_url(@payroll_record)
    assert_response :success
  end

  test "should get edit" do
    get edit_payroll_record_url(@payroll_record)
    assert_response :success
  end

  test "should update payroll_record" do
    patch payroll_record_url(@payroll_record), params: { payroll_record: { allowances: @payroll_record.allowances, basic: @payroll_record.basic, deductions: @payroll_record.deductions, employee_id: @payroll_record.employee_id, net_pay: @payroll_record.net_pay, pay_period: @payroll_record.pay_period, status: @payroll_record.status } }
    assert_redirected_to payroll_record_url(@payroll_record)
  end

  test "should destroy payroll_record" do
    assert_difference("PayrollRecord.count", -1) do
      delete payroll_record_url(@payroll_record)
    end

    assert_redirected_to payroll_records_url
  end
end
