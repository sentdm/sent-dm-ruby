# frozen_string_literal: true

require_relative "../test_helper"

class Sentdm::Test::Resources::ProfilesTest < Sentdm::Test::ResourceTest
  def test_create
    skip("Mock server tests are disabled")

    response = @sent.profiles.create

    assert_pattern do
      response => Sentdm::APIResponseOfProfileDetail
    end

    assert_pattern do
      response => {
        data: Sentdm::APIResponseOfProfileDetail::Data | nil,
        error: Sentdm::APIResponseOfProfileDetail::Error | nil,
        meta: Sentdm::APIMeta | nil,
        success: Sentdm::Internal::Type::Boolean | nil
      }
    end
  end

  def test_retrieve
    skip("Mock server tests are disabled")

    response = @sent.profiles.retrieve("770e8400-e29b-41d4-a716-446655440002")

    assert_pattern do
      response => Sentdm::APIResponseOfProfileDetail
    end

    assert_pattern do
      response => {
        data: Sentdm::APIResponseOfProfileDetail::Data | nil,
        error: Sentdm::APIResponseOfProfileDetail::Error | nil,
        meta: Sentdm::APIMeta | nil,
        success: Sentdm::Internal::Type::Boolean | nil
      }
    end
  end

  def test_update
    skip("Mock server tests are disabled")

    response = @sent.profiles.update("770e8400-e29b-41d4-a716-446655440002")

    assert_pattern do
      response => Sentdm::APIResponseOfProfileDetail
    end

    assert_pattern do
      response => {
        data: Sentdm::APIResponseOfProfileDetail::Data | nil,
        error: Sentdm::APIResponseOfProfileDetail::Error | nil,
        meta: Sentdm::APIMeta | nil,
        success: Sentdm::Internal::Type::Boolean | nil
      }
    end
  end

  def test_list
    skip("Mock server tests are disabled")

    response = @sent.profiles.list

    assert_pattern do
      response => Sentdm::APIResponseOfProfilesList
    end

    assert_pattern do
      response => {
        data: Sentdm::APIResponseOfProfilesList::Data | nil,
        error: Sentdm::APIResponseOfProfilesList::Error | nil,
        meta: Sentdm::APIMeta | nil,
        success: Sentdm::Internal::Type::Boolean | nil
      }
    end
  end

  def test_delete
    skip("Mock server tests are disabled")

    response = @sent.profiles.delete("770e8400-e29b-41d4-a716-446655440002")

    assert_pattern do
      response => nil
    end
  end

  def test_complete_required_params
    skip("Mock server tests are disabled")

    response =
      @sent.profiles.complete(
        "660e8400-e29b-41d4-a716-446655440000",
        web_hook_url: "https://your-app.com/webhook/profile-complete"
      )

    assert_pattern do
      response => Sentdm::APIResponseOfProfileCompletionResult
    end

    assert_pattern do
      response => {
        data: Sentdm::APIResponseOfProfileCompletionResult::Data | nil,
        error: Sentdm::APIResponseOfProfileCompletionResult::Error | nil,
        meta: Sentdm::APIMeta | nil,
        success: Sentdm::Internal::Type::Boolean | nil
      }
    end
  end
end
