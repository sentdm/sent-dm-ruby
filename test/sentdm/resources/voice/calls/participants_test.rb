# frozen_string_literal: true

require_relative "../../../test_helper"

class Sentdm::Test::Resources::Voice::Calls::ParticipantsTest < Sentdm::Test::ResourceTest
  def test_update_required_params
    skip("Mock server tests are disabled")

    response =
      @sent.voice.calls.participants.update(
        "call_9f2ab000-0000-4000-8000-000000000002",
        id: "call_9f2ab000-0000-4000-8000-000000000001"
      )

    assert_pattern do
      response => nil
    end
  end

  def test_list
    skip("Mock server tests are disabled")

    response = @sent.voice.calls.participants.list("call_9f2ab000-0000-4000-8000-000000000001")

    assert_pattern do
      response => Sentdm::Voice::Calls::APIResponseOfListOfCallParticipant
    end

    assert_pattern do
      response => {
        data: ^(Sentdm::Internal::Type::ArrayOf[Sentdm::Voice::Calls::CallParticipant]) | nil,
        error: Sentdm::Voice::Calls::APIResponseOfListOfCallParticipant::Error | nil,
        meta: Sentdm::APIMeta | nil,
        success: Sentdm::Internal::Type::Boolean | nil
      }
    end
  end

  def test_add
    skip("Mock server tests are disabled")

    response = @sent.voice.calls.participants.add("call_9f2ab000-0000-4000-8000-000000000001")

    assert_pattern do
      response => Sentdm::Voice::APIResponseOfCall
    end

    assert_pattern do
      response => {
        data: Sentdm::Voice::APIResponseOfCall::Data | nil,
        error: Sentdm::Voice::APIResponseOfCall::Error | nil,
        meta: Sentdm::APIMeta | nil,
        success: Sentdm::Internal::Type::Boolean | nil
      }
    end
  end

  def test_remove_required_params
    skip("Mock server tests are disabled")

    response =
      @sent.voice.calls.participants.remove(
        "call_9f2ab000-0000-4000-8000-000000000002",
        id: "call_9f2ab000-0000-4000-8000-000000000001"
      )

    assert_pattern do
      response => nil
    end
  end

  def test_remove_all
    skip("Mock server tests are disabled")

    response = @sent.voice.calls.participants.remove_all("call_9f2ab000-0000-4000-8000-000000000001")

    assert_pattern do
      response => nil
    end
  end
end
