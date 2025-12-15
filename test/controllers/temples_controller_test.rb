require "test_helper"

class TemplesControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get temples_index_url
    assert_response :success
  end

  test "should get show" do
    get temples_show_url
    assert_response :success
  end

  test "should get new" do
    get temples_new_url
    assert_response :success
  end

  test "should get edit" do
    get temples_edit_url
    assert_response :success
  end
end
