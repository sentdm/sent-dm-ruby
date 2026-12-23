# frozen_string_literal: true

module Sentdm
  module Models
    # @see Sentdm::Resources::Messages#resend
    class MessageSendResponse < Sentdm::Internal::Type::BaseModel
      # @!attribute data
      #   The response data (null if error)
      #
      #   @return [Sentdm::Models::MessageSendResult, Object, nil]
      optional :data, union: -> { Sentdm::MessageSendResponse::Data }, nil?: true

      # @!attribute error
      #   Error details. Omitted on success.
      #
      #   @return [Sentdm::Models::ErrorDetail, Object, nil]
      optional :error, union: -> { Sentdm::MessageSendResponse::Error }, nil?: true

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
      #   @param data [Sentdm::Models::MessageSendResult, Object, nil] The response data (null if error)
      #
      #   @param error [Sentdm::Models::ErrorDetail, Object, nil] Error details. Omitted on success.
      #
      #   @param meta [Sentdm::Models::APIMeta] Request and response metadata
      #
      #   @param success [Boolean] Indicates whether the request was successful

      # The response data (null if error)
      #
      # @see Sentdm::Models::MessageSendResponse#data
      module Data
        extend Sentdm::Internal::Type::Union

        # The result of a multi-recipient send.
        #             
        # Declared here rather than in the service layer. POST /v3/messages used to publish
        # MessageSendResult — a type in Common.Services.Messaging.Contracts — so the public contract was
        # whatever the send service happened to return, and changing that service for an internal reason changed the
        # API. The service keeps its result; this is what a caller sees, and the mapping between them is a decision the
        # endpoint makes.
        #             
        # The shape of an immediate send: it never has a scheduled_at key. A send that carried
        # scheduled_at is a ScheduledSendMessageResponse, and the endpoint decides which of the two to
        # answer with. From always returns this type.
        variant -> { Sentdm::MessageSendResult }

        variant Sentdm::Internal::Type::Unknown

        # @!method self.variants
        #   @return [Array(Sentdm::Models::MessageSendResult, Object)]
      end

      # Error details. Omitted on success.
      #
      # @see Sentdm::Models::MessageSendResponse#error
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
