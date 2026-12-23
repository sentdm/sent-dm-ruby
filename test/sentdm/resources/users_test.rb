# frozen_string_literal: true

require_relative "../test_helper"

class Sentdm::Test::Resources::UsersTest < Sentdm::Test::ResourceTest
  def test_retrieve
    skip("Mock server tests are disabled")

    response = @sent.users.retrieve("880e8400-e29b-41d4-a716-446655440003")

    assert_pattern do
      response => Sentdm::APIResponseOfUser
    end

    assert_pattern do
      response => {
        data: Sentdm::APIResponseOfUser::Data | nil,
        error: Sentdm::APIResponseOfUser::Error | nil,
        meta: Sentdm::APIMeta | nil,
        success: Sentdm::Internal::Type::Boolean | nil
      }
    end
  end

  def test_list
    skip("Mock server tests are disabled")

    response = @sent.users.list

    assert_pattern do
      response => Sentdm::APIResponseOfUsersList
    end

    assert_pattern do
      response => {
        data: Sentdm::APIResponseOfUsersList::Data | nil,
        error: Sentdm::APIResponseOfUsersList::Error | nil,
        meta: Sentdm::APIMeta | nil,
        success: Sentdm::Internal::Type::Boolean | nil
      }
    end
  end

  def test_invite
    skip("Mock server tests are disabled")

    response = @sent.users.invite

    assert_pattern do
      response => Sentdm::APIResponseOfUser
    end

    assert_pattern do
      response => {
        data: Sentdm::APIResponseOfUser::Data | nil,
        error: Sentdm::APIResponseOfUser::Error | nil,
        meta: Sentdm::APIMeta | nil,
        success: Sentdm::Internal::Type::Boolean | nil
      }
    end
  end

  def test_remove
    skip("Mock server tests are disabled")

    response = @sent.users.remove("aa0e8400-e29b-41d4-a716-446655440005")

    assert_pattern do
      response => nil
    end
  end

  def test_update_role
    skip("Mock server tests are disabled")

    response = @sent.users.update_role("aa0e8400-e29b-41d4-a716-446655440005")

    assert_pattern do
      response => Sentdm::APIResponseOfUser
    end

    assert_pattern do
      response => {
        data: Sentdm::APIResponseOfUser::Data | nil,
        error: Sentdm::APIResponseOfUser::Error | nil,
        meta: Sentdm::APIMeta | nil,
        success: Sentdm::Internal::Type::Boolean | nil
      }
    end
  end
end
