require "test_helper"

class WebhookRequestsControllerTest < ActionDispatch::IntegrationTest
  test "should get receive" do
    get webhook_requests_receive_url
    assert_response :success
  end
end
