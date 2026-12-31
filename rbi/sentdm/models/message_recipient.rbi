# typed: strong

module Sentdm
  module Models
    class MessageRecipient < Sentdm::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Sentdm::MessageRecipient, Sentdm::Internal::AnyHash)
        end

      # Body preview when available. Automatic routing can show an SMS preview before
      # the final channel is selected. A preview longer than 4,096 characters is cut
      # there. Simulated recipients can omit it.
      sig { returns(T.nilable(String)) }
      attr_accessor :body

      # Requested channel: sms, whatsapp, rcs or mms. Automatic routing returns sent on
      # live requests and can be null in sandbox.
      sig { returns(T.nilable(String)) }
      attr_accessor :channel

      # Identifier for tracking this recipient's message.
      sig { returns(T.nilable(String)) }
      attr_reader :message_id

      sig { params(message_id: String).void }
      attr_writer :message_id

      # Recipient as supplied, which can omit the leading plus.
      sig { returns(T.nilable(String)) }
      attr_reader :to

      sig { params(to: String).void }
      attr_writer :to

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
        # Body preview when available. Automatic routing can show an SMS preview before
        # the final channel is selected. A preview longer than 4,096 characters is cut
        # there. Simulated recipients can omit it.
        body: nil,
        # Requested channel: sms, whatsapp, rcs or mms. Automatic routing returns sent on
        # live requests and can be null in sandbox.
        channel: nil,
        # Identifier for tracking this recipient's message.
        message_id: nil,
        # Recipient as supplied, which can omit the leading plus.
        to: nil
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
