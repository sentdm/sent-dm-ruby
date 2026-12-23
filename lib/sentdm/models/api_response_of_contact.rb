# frozen_string_literal: true

module Sentdm
  module Models
    # @see Sentdm::Resources::Contacts#create
    class APIResponseOfContact < Sentdm::Internal::Type::BaseModel
      # @!attribute data
      #   The response data (null if error)
      #
      #   @return [Sentdm::Models::ContactResponse, Object, nil]
      optional :data, union: -> { Sentdm::APIResponseOfContact::Data }, nil?: true

      # @!attribute error
      #   Error details. Omitted on success.
      #
      #   @return [Sentdm::Models::ErrorDetail, Object, nil]
      optional :error, union: -> { Sentdm::APIResponseOfContact::Error }, nil?: true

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
      #   @param data [Sentdm::Models::ContactResponse, Object, nil] The response data (null if error)
      #
      #   @param error [Sentdm::Models::ErrorDetail, Object, nil] Error details. Omitted on success.
      #
      #   @param meta [Sentdm::Models::APIMeta] Request and response metadata
      #
      #   @param success [Boolean] Indicates whether the request was successful

      # The response data (null if error)
      #
      # @see Sentdm::Models::APIResponseOfContact#data
      module Data
        extend Sentdm::Internal::Type::Union

        # Contact response for v3 API
        # Uses snake_case for JSON property names
        variant -> { Sentdm::ContactResponse }

        variant Sentdm::Internal::Type::Unknown

        # @!method self.variants
        #   @return [Array(Sentdm::Models::ContactResponse, Object)]
      end

      # Error details. Omitted on success.
      #
      # @see Sentdm::Models::APIResponseOfContact#error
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
