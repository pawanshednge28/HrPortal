require "test_helper"

class EmployeesControllerTest < ActionDispatch::IntegrationTest
  setup do
    @employee = employees(:one)
  end

  test "should get index" do
    get employees_url
    assert_response :success
  end

  test "should get new" do
    get new_employee_url
    assert_response :success
  end

  test "should create employee" do
    assert_difference("Employee.count") do
      post employees_url, params: { employee: { address: @employee.address, date_of_birth: @employee.date_of_birth, department_id: @employee.department_id, designation: @employee.designation, emergency_contact_name: @employee.emergency_contact_name, emergency_contact_phone: @employee.emergency_contact_phone, employee_code: @employee.employee_code, employment_type: @employee.employment_type, joining_date: @employee.joining_date, phone: @employee.phone, reporting_manager_id: @employee.reporting_manager_id, status: @employee.status, user_id: @employee.user_id } }
    end

    assert_redirected_to employee_url(Employee.last)
  end

  test "should show employee" do
    get employee_url(@employee)
    assert_response :success
  end

  test "should get edit" do
    get edit_employee_url(@employee)
    assert_response :success
  end

  test "should update employee" do
    patch employee_url(@employee), params: { employee: { address: @employee.address, date_of_birth: @employee.date_of_birth, department_id: @employee.department_id, designation: @employee.designation, emergency_contact_name: @employee.emergency_contact_name, emergency_contact_phone: @employee.emergency_contact_phone, employee_code: @employee.employee_code, employment_type: @employee.employment_type, joining_date: @employee.joining_date, phone: @employee.phone, reporting_manager_id: @employee.reporting_manager_id, status: @employee.status, user_id: @employee.user_id } }
    assert_redirected_to employee_url(@employee)
  end

  test "should destroy employee" do
    assert_difference("Employee.count", -1) do
      delete employee_url(@employee)
    end

    assert_redirected_to employees_url
  end
end
