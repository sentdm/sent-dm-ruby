# typed: strong

module Sentdm
  module Models
    class TemplateChannelStatus < Sentdm::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Sentdm::TemplateChannelStatus, Sentdm::Internal::AnyHash)
        end

      # The channel: sms, whatsapp, rcs or mms
      sig { returns(T.nilable(String)) }
      attr_reader :channel

      sig { params(channel: String).void }
      attr_writer :channel

      # Why the channel is not approved, when a reason was given
      sig { returns(T.nilable(String)) }
      attr_accessor :reason

      # Who a channel in review is waiting on: meta once it was submitted to Meta, or
      # sent for Sent's own review. Null for a channel not in review, and for WhatsApp
      # while it was not submitted to Meta
      sig { returns(T.nilable(String)) }
      attr_accessor :reviewer

      # APPROVED while the channel sends the template. Otherwise where its review
      # stands: PENDING while it is in review, REJECTED once it was rejected, REVOKED
      # when an approval was withdrawn, or the state WhatsApp reports for the template
      # (PAUSED, DISABLED, DELETED and the like).
      sig { returns(T.nilable(String)) }
      attr_reader :status

      sig { params(status: String).void }
      attr_writer :status

      # When the channel's status was last decided
      sig { returns(T.nilable(Time)) }
      attr_reader :updated_at

      sig { params(updated_at: Time).void }
      attr_writer :updated_at

      # Where a template stands on one channel.
      sig do
        params(
          channel: String,
          reason: T.nilable(String),
          reviewer: T.nilable(String),
          status: String,
          updated_at: Time
        ).returns(T.attached_class)
      end
      def self.new(
        # The channel: sms, whatsapp, rcs or mms
        channel: nil,
        # Why the channel is not approved, when a reason was given
        reason: nil,
        # Who a channel in review is waiting on: meta once it was submitted to Meta, or
        # sent for Sent's own review. Null for a channel not in review, and for WhatsApp
        # while it was not submitted to Meta
        reviewer: nil,
        # APPROVED while the channel sends the template. Otherwise where its review
        # stands: PENDING while it is in review, REJECTED once it was rejected, REVOKED
        # when an approval was withdrawn, or the state WhatsApp reports for the template
        # (PAUSED, DISABLED, DELETED and the like).
        status: nil,
        # When the channel's status was last decided
        updated_at: nil
      )
      end

      sig do
        override.returns(
          {
            channel: String,
            reason: T.nilable(String),
            reviewer: T.nilable(String),
            status: String,
            updated_at: Time
          }
        )
      end
      def to_hash
      end
    end
  end
end
