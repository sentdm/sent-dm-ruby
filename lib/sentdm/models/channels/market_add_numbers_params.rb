# frozen_string_literal: true

module Sentdm
  module Models
    module Channels
      # @see Sentdm::Resources::Channels::Markets#add_numbers
      class MarketAddNumbersParams < Sentdm::Internal::Type::BaseModel
        extend Sentdm::Internal::Type::RequestParameters::Converter
        include Sentdm::Internal::Type::RequestParameters

        # @!attribute channel
        #
        #   @return [Symbol, Sentdm::Models::Channels::MarketAddNumbersParams::Channel]
        required :channel, enum: -> { Sentdm::Channels::MarketAddNumbersParams::Channel }

        # @!attribute country
        #
        #   @return [String]
        required :country, String

        # @!attribute type
        #
        #   @return [Symbol, Sentdm::Models::Channels::MarketAddNumbersParams::Type]
        required :type, enum: -> { Sentdm::Channels::MarketAddNumbersParams::Type }

        # @!attribute numbers
        #   The numbers, one entry per area code, e.g. [{"area_code": "415", "quantity": 2},
        #   {"quantity": 1}]. quantity defaults to 1, and an entry without area_code means
        #   any area code. Required.
        #
        #   POST adds them to what the market or campaign already asks for; PATCH replaces
        #   that list with them, and has to cover every number already held, since none is
        #   ever released. The sum of all quantities must not exceed 49.
        #
        #   @return [Array<Sentdm::Models::Channels::SMSNumberRequest>]
        required :numbers, -> { Sentdm::Internal::Type::ArrayOf[Sentdm::Channels::SMSNumberRequest] }

        # @!attribute idempotency_key
        #
        #   @return [String]
        required :idempotency_key, String

        # @!attribute campaign_id
        #   The campaign to add the numbers to, as campaigns[].id reports it. Required on
        #   SMS US TEN_DLC, where every number belongs to a campaign; refused on a market
        #   without campaigns.
        #
        #   @return [String, nil]
        optional :campaign_id, String, nil?: true

        # @!attribute sandbox
        #   Set to true to simulate this change. Validation can read live data. Rate limits
        #   and replay handling still apply.
        #
        #   @return [Boolean, nil]
        optional :sandbox, Sentdm::Internal::Type::Boolean

        # @!attribute x_profile_id
        #
        #   @return [String, nil]
        optional :x_profile_id, String

        # @!method initialize(channel:, country:, type:, numbers:, idempotency_key:, campaign_id: nil, sandbox: nil, x_profile_id: nil, request_options: {})
        #   Some parameter documentations has been truncated, see
        #   {Sentdm::Models::Channels::MarketAddNumbersParams} for more details.
        #
        #   @param channel [Symbol, Sentdm::Models::Channels::MarketAddNumbersParams::Channel]
        #
        #   @param country [String]
        #
        #   @param type [Symbol, Sentdm::Models::Channels::MarketAddNumbersParams::Type]
        #
        #   @param numbers [Array<Sentdm::Models::Channels::SMSNumberRequest>] The numbers, one entry per area code, e.g. [{"area_code": "415", "quantity": 2},
        #
        #   @param idempotency_key [String]
        #
        #   @param campaign_id [String, nil] The campaign to add the numbers to, as campaigns[].id reports it. Required on SM
        #
        #   @param sandbox [Boolean] Set to true to simulate this change. Validation can read live data. Rate limits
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
