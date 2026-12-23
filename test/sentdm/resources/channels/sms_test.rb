# frozen_string_literal: true

require_relative "../../test_helper"

class Sentdm::Test::Resources::Channels::SMSTest < Sentdm::Test::ResourceTest
  def test_create_required_params
    skip("Mock server tests are disabled")

    response = @sent.channels.sms.create(country: "US", number_type: :TEN_DLC)

    assert_pattern do
      response => Sentdm::Channels::APIResponseOfChannelMarket
    end

    assert_pattern do
      response => {
        data: Sentdm::Channels::APIResponseOfChannelMarket::Data | nil,
        error: Sentdm::Channels::APIResponseOfChannelMarket::Error | nil,
        meta: Sentdm::APIMeta | nil,
        success: Sentdm::Internal::Type::Boolean | nil
      }
    end
  end
end
