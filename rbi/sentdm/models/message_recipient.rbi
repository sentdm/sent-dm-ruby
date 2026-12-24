# typed: strong

module Sentdm
  module Models
    class MessageRecipient < Sentdm::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Sentdm::MessageRecipient, Sentdm::Internal::AnyHash)
        end

      # Resolved template body for this recipient's channel, or null when the channel is
      # auto-detected.
      sig { returns(T.nilable(String)) }
      attr_accessor :body

      # Channel this message will be sent on — sms, whatsapp — or null to auto-detect.
      sig { returns(T.nilable(String)) }
      attr_accessor :channel

      # Identifier for tracking this recipient's message.
      sig { returns(String) }
      attr_accessor :message_id

      # Phone number in E.164 format.
      sig { returns(String) }
      attr_accessor :to

      # What one recipient of a send got, as the API reports it.
      sig do
        params(
          body: T.nilable(String),
          channel: T.nilable(String),
          message_id: String,
          to: String
        ).returns(T.attached_class)
      end
      def self.new(
        # Resolved template body for this recipient's channel, or null when the channel is
        # auto-detected.
        body:,
        # Channel this message will be sent on — sms, whatsapp — or null to auto-detect.
        channel:,
        # Identifier for tracking this recipient's message.
        message_id:,
        # Phone number in E.164 format.
        to:
      )
      end

      sig do
        override.returns(
          {
            body: T.nilable(String),
            channel: T.nilable(String),
            message_id: String,
            to: String
          }
        )
      end
      def to_hash
      end
    end
  end
end
