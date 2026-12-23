# frozen_string_literal: true

module Sentdm
  module Models
    module Channels
      # @see Sentdm::Resources::Channels::Markets#retrieve
      class MarketRetrieveParams < Sentdm::Internal::Type::BaseModel
        extend Sentdm::Internal::Type::RequestParameters::Converter
        include Sentdm::Internal::Type::RequestParameters

        # @!attribute channel
        #
        #   @return [Symbol, Sentdm::Models::Channels::MarketRetrieveParams::Channel]
        required :channel, enum: -> { Sentdm::Channels::MarketRetrieveParams::Channel }

        # @!attribute country
        #
        #   @return [String]
        required :country, String

        # @!attribute type
        #
        #   @return [Symbol, Sentdm::Models::Channels::MarketRetrieveParams::Type]
        required :type, enum: -> { Sentdm::Channels::MarketRetrieveParams::Type }

        # @!attribute x_profile_id
        #
        #   @return [String, nil]
        optional :x_profile_id, String

        # @!method initialize(channel:, country:, type:, x_profile_id: nil, request_options: {})
        #   @param channel [Symbol, Sentdm::Models::Channels::MarketRetrieveParams::Channel]
        #   @param country [String]
        #   @param type [Symbol, Sentdm::Models::Channels::MarketRetrieveParams::Type]
        #   @param x_profile_id [String]
        #   @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}]

        module Type
          extend Sentdm::Internal::Type::Enum

          LOCAL = :LOCAL
          TOLL_FREE = :TOLL_FREE
          SHORT_CODE = :SHORT_CODE
          ALPHANUMERIC = :ALPHANUMERIC
          TEN_DLC = :TEN_DLC
          MOBILE = :MOBILE
          TYPE_10_DLC = :"10DLC"

          # @!method self.values
          #   @return [Array<Symbol>]
        end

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
