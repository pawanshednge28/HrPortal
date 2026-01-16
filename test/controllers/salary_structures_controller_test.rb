require "test_helper"

class SalaryStructuresControllerTest < ActionDispatch::IntegrationTest
  setup do
    @salary_structure = salary_structures(:one)
  end

  test "should get index" do
    get salary_structures_url
    assert_response :success
  end

  test "should get new" do
    get new_salary_structure_url
    assert_response :success
  end

  test "should create salary_structure" do
    assert_difference("SalaryStructure.count") do
      post salary_structures_url, params: { salary_structure: { allowances: @salary_structure.allowances, basic: @salary_structure.basic, deductions: @salary_structure.deductions, effective_from: @salary_structure.effective_from, employee_id: @salary_structure.employee_id } }
    end

    assert_redirected_to salary_structure_url(SalaryStructure.last)
  end

  test "should show salary_structure" do
    get salary_structure_url(@salary_structure)
    assert_response :success
  end

  test "should get edit" do
    get edit_salary_structure_url(@salary_structure)
    assert_response :success
  end

  test "should update salary_structure" do
    patch salary_structure_url(@salary_structure), params: { salary_structure: { allowances: @salary_structure.allowances, basic: @salary_structure.basic, deductions: @salary_structure.deductions, effective_from: @salary_structure.effective_from, employee_id: @salary_structure.employee_id } }
    assert_redirected_to salary_structure_url(@salary_structure)
  end

  test "should destroy salary_structure" do
    assert_difference("SalaryStructure.count", -1) do
      delete salary_structure_url(@salary_structure)
    end

    assert_redirected_to salary_structures_url
  end
end
