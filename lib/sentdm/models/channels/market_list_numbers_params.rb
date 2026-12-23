# frozen_string_literal: true

module Sentdm
  module Models
    module Channels
      # @see Sentdm::Resources::Channels::Markets#list_numbers
      class MarketListNumbersParams < Sentdm::Internal::Type::BaseModel
        extend Sentdm::Internal::Type::RequestParameters::Converter
        include Sentdm::Internal::Type::RequestParameters

        # @!attribute channel
        #
        #   @return [Symbol, Sentdm::Models::Channels::MarketListNumbersParams::Channel]
        required :channel, enum: -> { Sentdm::Channels::MarketListNumbersParams::Channel }

        # @!attribute country
        #
        #   @return [String]
        required :country, String

        # @!attribute type
        #
        #   @return [Symbol, Sentdm::Models::Channels::MarketListNumbersParams::Type]
        required :type, enum: -> { Sentdm::Channels::MarketListNumbersParams::Type }

        # @!attribute campaign_id
        #   Only the numbers of this campaign (US TEN_DLC); all of the market's when absent.
        #
        #   @return [String, nil]
        optional :campaign_id, String, nil?: true

        # @!attribute x_profile_id
        #
        #   @return [String, nil]
        optional :x_profile_id, String

        # @!method initialize(channel:, country:, type:, campaign_id: nil, x_profile_id: nil, request_options: {})
        #   Some parameter documentations has been truncated, see
        #   {Sentdm::Models::Channels::MarketListNumbersParams} for more details.
        #
        #   @param channel [Symbol, Sentdm::Models::Channels::MarketListNumbersParams::Channel]
        #
        #   @param country [String]
        #
        #   @param type [Symbol, Sentdm::Models::Channels::MarketListNumbersParams::Type]
        #
        #   @param campaign_id [String, nil] Only the numbers of this campaign (US TEN_DLC); all of the market's when absent.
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
