# frozen_string_literal: true

require_relative "../../test_helper"

class Sentdm::Test::Resources::Voice::CatalogueTest < Sentdm::Test::ResourceTest
  def test_list
    skip("Mock server tests are disabled")

    response = @sent.voice.catalogue.list

    assert_pattern do
      response => Sentdm::Voice::APIResponseOfVoiceCatalogue
    end

    assert_pattern do
      response => {
        data: Sentdm::Voice::APIResponseOfVoiceCatalogue::Data | nil,
        error: Sentdm::Voice::APIResponseOfVoiceCatalogue::Error | nil,
        meta: Sentdm::APIMeta | nil,
        success: Sentdm::Internal::Type::Boolean | nil
      }
    end
  end
end
