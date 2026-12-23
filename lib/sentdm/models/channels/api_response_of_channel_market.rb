# frozen_string_literal: true

module Sentdm
  module Models
    module Channels
      # @see Sentdm::Resources::Channels::Markets#retrieve
      class APIResponseOfChannelMarket < Sentdm::Internal::Type::BaseModel
        # @!attribute data
        #   The response data (null if error)
        #
        #   @return [Sentdm::Models::Channels::ChannelMarket, Object, nil]
        optional :data, union: -> { Sentdm::Channels::APIResponseOfChannelMarket::Data }, nil?: true

        # @!attribute error
        #   Error details. Omitted on success.
        #
        #   @return [Sentdm::Models::ErrorDetail, Object, nil]
        optional :error, union: -> { Sentdm::Channels::APIResponseOfChannelMarket::Error }, nil?: true

        # @!attribute meta
        #   Request and response metadata
        #
        #   @return [Sentdm::Models::APIMeta, nil]
        optional :meta, -> { Sentdm::APIMeta }

        # @!attribute success
        #   Indicates whether the request was successful
        #
        #   @return [Boolean, nil]
        optional :success, Sentdm::Internal::Type::Boolean

        # @!method initialize(data: nil, error: nil, meta: nil, success: nil)
        #   Standard API response envelope for all v3 endpoints
        #
        #   @param data [Sentdm::Models::Channels::ChannelMarket, Object, nil] The response data (null if error)
        #
        #   @param error [Sentdm::Models::ErrorDetail, Object, nil] Error details. Omitted on success.
        #
        #   @param meta [Sentdm::Models::APIMeta] Request and response metadata
        #
        #   @param success [Boolean] Indicates whether the request was successful

        # The response data (null if error)
        #
        # @see Sentdm::Models::Channels::APIResponseOfChannelMarket#data
        module Data
          extend Sentdm::Internal::Type::Union

          # One market the profile sends in on a channel — its sender, where that sender stands, and what the market wants.
          # Named for no one channel, as the routes it answers are not (/v3/channels/{channel}/{country}/{type}); SMS is
          # the channel with markets today.
          #             
          # A profile may send in several: it is a tenant, not a market. Each carries its own status, because
          # a profile can be live in one country and mid-registration in another — and each carries what it still owes,
          # rather than that being reported in a separate array a caller has to join on.
          variant -> { Sentdm::Channels::ChannelMarket }

          variant Sentdm::Internal::Type::Unknown

          # @!method self.variants
          #   @return [Array(Sentdm::Models::Channels::ChannelMarket, Object)]
        end

        # Error details. Omitted on success.
        #
        # @see Sentdm::Models::Channels::APIResponseOfChannelMarket#error
        module Error
          extend Sentdm::Internal::Type::Union

          # Error information
          variant -> { Sentdm::ErrorDetail }

          variant Sentdm::Internal::Type::Unknown

          # @!method self.variants
          #   @return [Array(Sentdm::Models::ErrorDetail, Object)]
        end
      end
    end
  end
end
