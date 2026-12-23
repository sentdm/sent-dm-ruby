# frozen_string_literal: true

module Sentdm
  module Models
    # @see Sentdm::Resources::Messages#retrieve_status
    class APIResponseOfMessage < Sentdm::Internal::Type::BaseModel
      # @!attribute data
      #   The response data (null if error)
      #
      #   @return [Sentdm::Models::Message, Object, nil]
      optional :data, union: -> { Sentdm::APIResponseOfMessage::Data }, nil?: true

      # @!attribute error
      #   Error details. Omitted on success.
      #
      #   @return [Sentdm::Models::ErrorDetail, Object, nil]
      optional :error, union: -> { Sentdm::APIResponseOfMessage::Error }, nil?: true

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
      #   @param data [Sentdm::Models::Message, Object, nil] The response data (null if error)
      #
      #   @param error [Sentdm::Models::ErrorDetail, Object, nil] Error details. Omitted on success.
      #
      #   @param meta [Sentdm::Models::APIMeta] Request and response metadata
      #
      #   @param success [Boolean] Indicates whether the request was successful

      # The response data (null if error)
      #
      # @see Sentdm::Models::APIResponseOfMessage#data
      module Data
        extend Sentdm::Internal::Type::Union

        # Message response for v3 API — same shape as v2 with snake_case JSON conventions.
        #             
        # The shape of a message that was sent immediately: it never has a scheduled_at key. A message that is
        # or was held for a later instant is a ScheduledMessageResponse, and the endpoint decides which of
        # the two to answer with. From
        # always returns this type.
        variant -> { Sentdm::Message }

        variant Sentdm::Internal::Type::Unknown

        # @!method self.variants
        #   @return [Array(Sentdm::Models::Message, Object)]
      end

      # Error details. Omitted on success.
      #
      # @see Sentdm::Models::APIResponseOfMessage#error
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
