# frozen_string_literal: true

module Sentdm
  module Models
    # @see Sentdm::Resources::Profiles#complete
    class APIResponseOfProfileCompletionResult < Sentdm::Internal::Type::BaseModel
      # @!attribute data
      #   The response data (null if error)
      #
      #   @return [Sentdm::Models::ProfileCompletionResult, Object, nil]
      optional :data, union: -> { Sentdm::APIResponseOfProfileCompletionResult::Data }, nil?: true

      # @!attribute error
      #   Error details. Omitted on success.
      #
      #   @return [Sentdm::Models::ErrorDetail, Object, nil]
      optional :error, union: -> { Sentdm::APIResponseOfProfileCompletionResult::Error }, nil?: true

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
      #   @param data [Sentdm::Models::ProfileCompletionResult, Object, nil] The response data (null if error)
      #
      #   @param error [Sentdm::Models::ErrorDetail, Object, nil] Error details. Omitted on success.
      #
      #   @param meta [Sentdm::Models::APIMeta] Request and response metadata
      #
      #   @param success [Boolean] Indicates whether the request was successful

      # The response data (null if error)
      #
      # @see Sentdm::Models::APIResponseOfProfileCompletionResult#data
      module Data
        extend Sentdm::Internal::Type::Union

        # Response when a profile is already in the completed state and no further action is taken.
        variant -> { Sentdm::ProfileCompletionResult }

        variant Sentdm::Internal::Type::Unknown

        # @!method self.variants
        #   @return [Array(Sentdm::Models::ProfileCompletionResult, Object)]
      end

      # Error details. Omitted on success.
      #
      # @see Sentdm::Models::APIResponseOfProfileCompletionResult#error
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
