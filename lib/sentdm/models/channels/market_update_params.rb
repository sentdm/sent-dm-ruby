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
        #   @return [String]
        required :channel, String

        # @!attribute country
        #
        #   @return [String]
        required :country, String

        # @!attribute type
        #
        #   @return [String]
        required :type, String

        # @!attribute body
        #   Base for v3 request DTOs. The API key is not bound here:
        #   CustomerV3AuthenticationHandler reads it from the headers and endpoints read the
        #   customer from the CustomerId claim. An endpoint that takes no input uses
        #   FastEndpoints' EmptyRequest, because a request DTO with nothing to bind fails on
        #   its first request.
        #
        #   @return [Sentdm::Models::Channels::MarketUpdateParams::Body]
        required :body, -> { Sentdm::Channels::MarketUpdateParams::Body }

        # @!attribute idempotency_key
        #
        #   @return [String, nil]
        optional :idempotency_key, String

        # @!attribute x_profile_id
        #
        #   @return [String, nil]
        optional :x_profile_id, String

        # @!method initialize(channel:, country:, type:, body:, idempotency_key: nil, x_profile_id: nil, request_options: {})
        #   Some parameter documentations has been truncated, see
        #   {Sentdm::Models::Channels::MarketUpdateParams} for more details.
        #
        #   @param channel [String]
        #
        #   @param country [String]
        #
        #   @param type [String]
        #
        #   @param body [Sentdm::Models::Channels::MarketUpdateParams::Body] Base for v3 request DTOs. The API key is not bound here: CustomerV3Authenticatio
        #
        #   @param idempotency_key [String]
        #
        #   @param x_profile_id [String]
        #
        #   @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}]

        class Body < Sentdm::Internal::Type::BaseModel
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

          # @!method initialize(compliance: nil, sandbox: nil)
          #   Some parameter documentations has been truncated, see
          #   {Sentdm::Models::Channels::MarketUpdateParams::Body} for more details.
          #
          #   Base for v3 request DTOs. The API key is not bound here:
          #   CustomerV3AuthenticationHandler reads it from the headers and endpoints read the
          #   customer from the CustomerId claim. An endpoint that takes no input uses
          #   FastEndpoints' EmptyRequest, because a request DTO with nothing to bind fails on
          #   its first request.
          #
          #   @param compliance [Sentdm::Models::Channels::MarketCompliance] The compliance values a market registers with. `brand` and `campaign` apply to U
          #
          #   @param sandbox [Boolean]
        end
      end
    end
  end
end
