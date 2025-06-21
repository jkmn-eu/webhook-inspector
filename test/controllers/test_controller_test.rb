require "test_helper"

class TestControllerTest < ActionDispatch::IntegrationTest
  test "should get tester" do
    get test_tester_url
    assert_response :success
  end
end
