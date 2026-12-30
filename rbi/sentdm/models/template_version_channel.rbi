# typed: strong

module Sentdm
  module Models
    class TemplateVersionChannel < Sentdm::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Sentdm::TemplateVersionChannel, Sentdm::Internal::AnyHash)
        end

      # The channel: sms, whatsapp, rcs or mms
      sig { returns(T.nilable(String)) }
      attr_reader :channel

      sig { params(channel: String).void }
      attr_writer :channel

      # Whether this is the version the channel sends, when it sends: approved there and
      # not stopped by Meta. Whether the account can send on the channel (an active
      # sender) is not part of it
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :live

      sig { params(live: T::Boolean).void }
      attr_writer :live

      # Why the channel is not approved, when a reason was given
      sig { returns(T.nilable(String)) }
      attr_accessor :reason

      # Who a channel in review is waiting on: meta once it was submitted to Meta, or
      # sent for Sent's own review. Null for a channel not in review, and for WhatsApp
      # while it was not submitted to Meta
      sig { returns(T.nilable(String)) }
      attr_accessor :reviewer

      # PENDING, APPROVED, REJECTED, REVOKED when an approval was withdrawn, SUPERSEDED
      # when a newer version replaced it before a decision, or the state WhatsApp
      # reports for the template (PAUSED, DISABLED, DELETED and the like)
      sig { returns(T.nilable(String)) }
      attr_reader :status

      sig { params(status: String).void }
      attr_writer :status

      # When the channel was decided, or submitted while it is in review
      sig { returns(T.nilable(Time)) }
      attr_reader :updated_at

      sig { params(updated_at: Time).void }
      attr_writer :updated_at

      # The review of one version of a template on one channel.
      sig do
        params(
          channel: String,
          live: T::Boolean,
          reason: T.nilable(String),
          reviewer: T.nilable(String),
          status: String,
          updated_at: Time
        ).returns(T.attached_class)
      end
      def self.new(
        # The channel: sms, whatsapp, rcs or mms
        channel: nil,
        # Whether this is the version the channel sends, when it sends: approved there and
        # not stopped by Meta. Whether the account can send on the channel (an active
        # sender) is not part of it
        live: nil,
        # Why the channel is not approved, when a reason was given
        reason: nil,
        # Who a channel in review is waiting on: meta once it was submitted to Meta, or
        # sent for Sent's own review. Null for a channel not in review, and for WhatsApp
        # while it was not submitted to Meta
        reviewer: nil,
        # PENDING, APPROVED, REJECTED, REVOKED when an approval was withdrawn, SUPERSEDED
        # when a newer version replaced it before a decision, or the state WhatsApp
        # reports for the template (PAUSED, DISABLED, DELETED and the like)
        status: nil,
        # When the channel was decided, or submitted while it is in review
        updated_at: nil
      )
      end

      sig do
        override.returns(
          {
            channel: String,
            live: T::Boolean,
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
