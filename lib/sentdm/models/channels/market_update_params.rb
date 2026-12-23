# frozen_string_literal: true

module Sentdm
  module Models
    module Channels
      # @see Sentdm::Resources::Channels::Markets#update
      class MarketUpdateParams < Sentdm::Internal::Type::BaseModel
        extend Sentdm::Internal::Type::RequestParameters::Converter
        include Sentdm::Internal::Type::RequestParameters

        # @!attribute channel
        #
        #   @return [Symbol, Sentdm::Models::Channels::MarketUpdateParams::Channel]
        required :channel, enum: -> { Sentdm::Channels::MarketUpdateParams::Channel }

        # @!attribute country
        #
        #   @return [String]
        required :country, String

        # @!attribute type
        #
        #   @return [Symbol, Sentdm::Models::Channels::MarketUpdateParams::Type]
        required :type, enum: -> { Sentdm::Channels::MarketUpdateParams::Type }

        # @!attribute compliance
        #   The compliance values a market registers with. `brand` and `campaign` apply to
        #   US `TEN_DLC`; other markets use keys from their own requirements for answers.
        #   Upload files separately.
        #
        #   @return [Sentdm::Models::Channels::MarketCompliance, nil]
        optional :compliance, -> { Sentdm::Channels::MarketCompliance }

        # @!attribute sandbox
        #
        #   @return [Boolean, nil]
        optional :sandbox, Sentdm::Internal::Type::Boolean

        # @!attribute idempotency_key
        #
        #   @return [String, nil]
        optional :idempotency_key, String

        # @!attribute x_profile_id
        #
        #   @return [String, nil]
        optional :x_profile_id, String

        # @!method initialize(channel:, country:, type:, compliance: nil, sandbox: nil, idempotency_key: nil, x_profile_id: nil, request_options: {})
        #   Some parameter documentations has been truncated, see
        #   {Sentdm::Models::Channels::MarketUpdateParams} for more details.
        #
        #   @param channel [Symbol, Sentdm::Models::Channels::MarketUpdateParams::Channel]
        #
        #   @param country [String]
        #
        #   @param type [Symbol, Sentdm::Models::Channels::MarketUpdateParams::Type]
        #
        #   @param compliance [Sentdm::Models::Channels::MarketCompliance] The compliance values a market registers with. `brand` and `campaign` apply to U
        #
        #   @param sandbox [Boolean]
        #
        #   @param idempotency_key [String]
        #
        #   @param x_profile_id [String]
        #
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
