require "test_helper"

class TeachersSessionControllerTest < ActionDispatch::IntegrationTest
  test "should get new" do
    get teachers_session_new_url
    assert_response :success
  end
end
