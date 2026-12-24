# typed: strong

module Sentdm
  module Models
    class MessageSendResult < Sentdm::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Sentdm::MessageSendResult, Sentdm::Internal::AnyHash)
        end

      sig { returns(T::Array[Sentdm::MessageRecipient]) }
      attr_accessor :recipients

      # QUEUED: the batch is accepted. A request that carried scheduled_at is QUEUED
      # here too; each message moves to SCHEDULED once it is held, as GET
      # /v3/messages/{id} and the message.scheduled webhook report.
      sig { returns(Sentdm::MessageSendResult::Status::TaggedSymbol) }
      attr_accessor :status

      sig { returns(String) }
      attr_accessor :template_id

      sig { returns(String) }
      attr_accessor :template_name

      # UTC release time when the message was scheduled. Omitted for immediate sends.
      sig { returns(T.nilable(Time)) }
      attr_reader :scheduled_at

      sig { params(scheduled_at: Time).void }
      attr_writer :scheduled_at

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
      sig do
        params(
          recipients: T::Array[Sentdm::MessageRecipient::OrHash],
          status: Sentdm::MessageSendResult::Status::OrSymbol,
          template_id: String,
          template_name: String,
          scheduled_at: Time
        ).returns(T.attached_class)
      end
      def self.new(
        recipients:,
        # QUEUED: the batch is accepted. A request that carried scheduled_at is QUEUED
        # here too; each message moves to SCHEDULED once it is held, as GET
        # /v3/messages/{id} and the message.scheduled webhook report.
        status:,
        template_id:,
        template_name:,
        # UTC release time when the message was scheduled. Omitted for immediate sends.
        scheduled_at: nil
      )
      end

      sig do
        override.returns(
          {
            recipients: T::Array[Sentdm::MessageRecipient],
            status: Sentdm::MessageSendResult::Status::TaggedSymbol,
            template_id: String,
            template_name: String,
            scheduled_at: Time
          }
        )
      end
      def to_hash
      end

      # QUEUED: the batch is accepted. A request that carried scheduled_at is QUEUED
      # here too; each message moves to SCHEDULED once it is held, as GET
      # /v3/messages/{id} and the message.scheduled webhook report.
      module Status
        extend Sentdm::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, Sentdm::MessageSendResult::Status) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        QUEUED = T.let(:QUEUED, Sentdm::MessageSendResult::Status::TaggedSymbol)

        sig do
          override.returns(
            T::Array[Sentdm::MessageSendResult::Status::TaggedSymbol]
          )
        end
        def self.values
        end
      end
    end
  end
end
