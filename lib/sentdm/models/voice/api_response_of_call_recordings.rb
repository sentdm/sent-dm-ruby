# frozen_string_literal: true

module Sentdm
  module Models
    module Voice
      # @see Sentdm::Resources::Voice::Calls#list_recordings
      class APIResponseOfCallRecordings < Sentdm::Internal::Type::BaseModel
        # @!attribute data
        #   The response data (null if error)
        #
        #   @return [Sentdm::Models::Voice::CallRecordings, Object, nil]
        optional :data, union: -> { Sentdm::Voice::APIResponseOfCallRecordings::Data }, nil?: true

        # @!attribute error
        #   Error details. Omitted on success.
        #
        #   @return [Sentdm::Models::ErrorDetail, Object, nil]
        optional :error, union: -> { Sentdm::Voice::APIResponseOfCallRecordings::Error }, nil?: true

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
        #   @param data [Sentdm::Models::Voice::CallRecordings, Object, nil] The response data (null if error)
        #
        #   @param error [Sentdm::Models::ErrorDetail, Object, nil] Error details. Omitted on success.
        #
        #   @param meta [Sentdm::Models::APIMeta] Request and response metadata
        #
        #   @param success [Boolean] Indicates whether the request was successful

        # The response data (null if error)
        #
        # @see Sentdm::Models::Voice::APIResponseOfCallRecordings#data
        module Data
          extend Sentdm::Internal::Type::Union

          # The recordings of a call, each as a short-lived download link
          variant -> { Sentdm::Voice::CallRecordings }

          variant Sentdm::Internal::Type::Unknown

          # @!method self.variants
          #   @return [Array(Sentdm::Models::Voice::CallRecordings, Object)]
        end

        # Error details. Omitted on success.
        #
        # @see Sentdm::Models::Voice::APIResponseOfCallRecordings#error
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
