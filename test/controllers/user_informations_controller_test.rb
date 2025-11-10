require "test_helper"

class UserInformationsControllerTest < ActionDispatch::IntegrationTest
  test "should get index" do
    get user_informations_index_url
    assert_response :success
  end
end
