# frozen_string_literal: true

module Sentdm
  module Models
    module Channels
      # @see Sentdm::Resources::Channels::Markets#list
      class MarketListParams < Sentdm::Internal::Type::BaseModel
        extend Sentdm::Internal::Type::RequestParameters::Converter
        include Sentdm::Internal::Type::RequestParameters

        # @!attribute channel
        #
        #   @return [Symbol, Sentdm::Models::Channels::MarketListParams::Channel]
        required :channel, enum: -> { Sentdm::Channels::MarketListParams::Channel }

        # @!attribute x_profile_id
        #
        #   @return [String, nil]
        optional :x_profile_id, String

        # @!method initialize(channel:, x_profile_id: nil, request_options: {})
        #   @param channel [Symbol, Sentdm::Models::Channels::MarketListParams::Channel]
        #   @param x_profile_id [String]
        #   @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}]

        module Channel
          extend Sentdm::Internal::Type::Enum

          SMS = :sms

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
