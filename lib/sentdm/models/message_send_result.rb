# frozen_string_literal: true

module Sentdm
  module Models
    class MessageSendResult < Sentdm::Internal::Type::BaseModel
      # @!attribute recipients
      #
      #   @return [Array<Sentdm::Models::MessageRecipient>]
      required :recipients, -> { Sentdm::Internal::Type::ArrayOf[Sentdm::MessageRecipient] }

      # @!attribute status
      #   QUEUED: the batch is accepted. A request that carried scheduled_at is QUEUED
      #   here too; each message moves to SCHEDULED once it is held, as GET
      #   /v3/messages/{id} and the message.scheduled webhook report.
      #
      #   @return [Symbol, Sentdm::Models::MessageSendResult::Status]
      required :status, enum: -> { Sentdm::MessageSendResult::Status }

      # @!attribute template_id
      #
      #   @return [String]
      required :template_id, String

      # @!attribute template_name
      #
      #   @return [String]
      required :template_name, String

      # @!attribute scheduled_at
      #   UTC release time when the message was scheduled. Omitted for immediate sends.
      #
      #   @return [Time, nil]
      optional :scheduled_at, Time

      # @!method initialize(recipients:, status:, template_id:, template_name:, scheduled_at: nil)
      #   Some parameter documentations has been truncated, see
      #   {Sentdm::Models::MessageSendResult} for more details.
      #
      #   The result of a multi-recipient send.
      #
      #   Declared here rather than in the service layer. POST /v3/messages used to
      #   publish MessageSendResult — a type in Common.Services.Messaging.Contracts — so
      #   the public contract was whatever the send service happened to return, and
      #   changing that service for an internal reason changed the API. The service keeps
      #   its result; this is what a caller sees, and the mapping between them is a
      #   decision the endpoint makes.
      #
      #   The shape of an immediate send: it never has a scheduled_at key. A send that
      #   carried scheduled_at is a ScheduledSendMessageResponse, and the endpoint decides
      #   which of the two to answer with. From always returns this type.
      #
      #   @param recipients [Array<Sentdm::Models::MessageRecipient>]
      #
      #   @param status [Symbol, Sentdm::Models::MessageSendResult::Status] QUEUED: the batch is accepted. A request that carried scheduled_at is QUEUED
      #
      #   @param template_id [String]
      #
      #   @param template_name [String]
      #
      #   @param scheduled_at [Time] UTC release time when the message was scheduled. Omitted for immediate sends.

      # QUEUED: the batch is accepted. A request that carried scheduled_at is QUEUED
      # here too; each message moves to SCHEDULED once it is held, as GET
      # /v3/messages/{id} and the message.scheduled webhook report.
      #
      # @see Sentdm::Models::MessageSendResult#status
      module Status
        extend Sentdm::Internal::Type::Enum

        QUEUED = :QUEUED

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
