# typed: strong

module Sentdm
  module Models
    class MessageSendResponse < Sentdm::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Sentdm::MessageSendResponse, Sentdm::Internal::AnyHash)
        end

      # The result of a multi-recipient send.
      #
      # Declared here rather than in the service layer. POST /v3/messages used to
      # publish MessageSendResult — a type in Common.Services.Messaging.Contracts — so
      # the public contract was whatever the send service happened to return, and
      # changing that service for an internal reason changed the API. The service keeps
      # its result; this is what a caller sees, and the mapping between them is a
      # decision the endpoint makes.
      #
      # The shape of an immediate send: it never has a scheduled_at key. A send that
      # carried scheduled_at is a ScheduledSendMessageResponse, and the endpoint decides
      # which of the two to answer with. From always returns this type.
      sig { returns(Sentdm::MessageSendResult) }
      attr_reader :data

      sig { params(data: Sentdm::MessageSendResult::OrHash).void }
      attr_writer :data

      # Request and response metadata
      sig { returns(Sentdm::APIMeta) }
      attr_reader :meta

      sig { params(meta: Sentdm::APIMeta::OrHash).void }
      attr_writer :meta

      # Indicates whether the request was successful
      sig { returns(Sentdm::MessageSendResponse::Success::TaggedBoolean) }
      attr_accessor :success

      # Error information
      sig { returns(T.nilable(Sentdm::ErrorDetail)) }
      attr_reader :error

      sig { params(error: T.nilable(Sentdm::ErrorDetail::OrHash)).void }
      attr_writer :error

      # Standard API response envelope for all v3 endpoints
      sig do
        params(
          data: Sentdm::MessageSendResult::OrHash,
          meta: Sentdm::APIMeta::OrHash,
          success: Sentdm::MessageSendResponse::Success::OrBoolean,
          error: T.nilable(Sentdm::ErrorDetail::OrHash)
        ).returns(T.attached_class)
      end
      def self.new(
        # The result of a multi-recipient send.
        #
        # Declared here rather than in the service layer. POST /v3/messages used to
        # publish MessageSendResult — a type in Common.Services.Messaging.Contracts — so
        # the public contract was whatever the send service happened to return, and
        # changing that service for an internal reason changed the API. The service keeps
        # its result; this is what a caller sees, and the mapping between them is a
        # decision the endpoint makes.
        #
        # The shape of an immediate send: it never has a scheduled_at key. A send that
        # carried scheduled_at is a ScheduledSendMessageResponse, and the endpoint decides
        # which of the two to answer with. From always returns this type.
        data:,
        # Request and response metadata
        meta:,
        # Indicates whether the request was successful
        success:,
        # Error information
        error: nil
      )
      end

      sig do
        override.returns(
          {
            data: Sentdm::MessageSendResult,
            meta: Sentdm::APIMeta,
            success: Sentdm::MessageSendResponse::Success::TaggedBoolean,
            error: T.nilable(Sentdm::ErrorDetail)
          }
        )
      end
      def to_hash
      end

      # Indicates whether the request was successful
      module Success
        extend Sentdm::Internal::Type::Enum

        TaggedBoolean =
          T.type_alias do
            T.all(T::Boolean, Sentdm::MessageSendResponse::Success)
          end
        OrBoolean = T.type_alias { T::Boolean }

        TRUE = T.let(true, Sentdm::MessageSendResponse::Success::TaggedBoolean)

        sig do
          override.returns(
            T::Array[Sentdm::MessageSendResponse::Success::TaggedBoolean]
          )
        end
        def self.values
        end
      end
    end
  end
end
