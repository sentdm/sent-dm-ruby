# frozen_string_literal: true

module Sentdm
  module Models
    # @see Sentdm::Resources::SenderProfiles#create
    class APIResponseOfSenderProfile < Sentdm::Internal::Type::BaseModel
      # @!attribute data
      #   The response data (null if error)
      #
      #   @return [Sentdm::Models::SenderProfile, Object, nil]
      optional :data, union: -> { Sentdm::APIResponseOfSenderProfile::Data }, nil?: true

      # @!attribute error
      #   Error details. Omitted on success.
      #
      #   @return [Sentdm::Models::ErrorDetail, Object, nil]
      optional :error, union: -> { Sentdm::APIResponseOfSenderProfile::Error }, nil?: true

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
      #   @param data [Sentdm::Models::SenderProfile, Object, nil] The response data (null if error)
      #
      #   @param error [Sentdm::Models::ErrorDetail, Object, nil] Error details. Omitted on success.
      #
      #   @param meta [Sentdm::Models::APIMeta] Request and response metadata
      #
      #   @param success [Boolean] Indicates whether the request was successful

      # The response data (null if error)
      #
      # @see Sentdm::Models::APIResponseOfSenderProfile#data
      module Data
        extend Sentdm::Internal::Type::Union

        # A sender profile as the API reports it — the same document the create call accepts, plus the read-only
        # facts it cannot: each market's status and what it still owes.
        #             
        # No status at the profile, brand or campaign level. Brand and campaign are identity, and
        # identity has no lifecycle. What has one is the registration of a sender in a market, and the approval of
        # a channel — so status lives there, where it says which specific thing is blocked rather than flattening
        # several answers into one.
        variant -> { Sentdm::SenderProfile }

        variant Sentdm::Internal::Type::Unknown

        # @!method self.variants
        #   @return [Array(Sentdm::Models::SenderProfile, Object)]
      end

      # Error details. Omitted on success.
      #
      # @see Sentdm::Models::APIResponseOfSenderProfile#error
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
