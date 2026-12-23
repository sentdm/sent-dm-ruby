# frozen_string_literal: true

require_relative "../test_helper"

class Sentdm::Test::Resources::NumbersTest < Sentdm::Test::ResourceTest
  def test_lookup
    skip("Mock server tests are disabled")

    response = @sent.numbers.lookup("+12025551234")

    assert_pattern do
      response => Sentdm::APIResponseOfNumberLookupResult
    end

    assert_pattern do
      response => {
        data: Sentdm::APIResponseOfNumberLookupResult::Data | nil,
        error: Sentdm::APIResponseOfNumberLookupResult::Error | nil,
        meta: Sentdm::APIMeta | nil,
        success: Sentdm::Internal::Type::Boolean | nil
      }
    end
  end
end
