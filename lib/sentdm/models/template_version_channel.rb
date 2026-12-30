# frozen_string_literal: true

module Sentdm
  module Models
    class TemplateVersionChannel < Sentdm::Internal::Type::BaseModel
      # @!attribute channel
      #   The channel: sms, whatsapp, rcs or mms
      #
      #   @return [String, nil]
      optional :channel, String

      # @!attribute live
      #   Whether this is the version the channel sends, when it sends: approved there and
      #   not stopped by Meta. Whether the account can send on the channel (an active
      #   sender) is not part of it
      #
      #   @return [Boolean, nil]
      optional :live, Sentdm::Internal::Type::Boolean

      # @!attribute reason
      #   Why the channel is not approved, when a reason was given
      #
      #   @return [String, nil]
      optional :reason, String, nil?: true

      # @!attribute reviewer
      #   Who a channel in review is waiting on: meta once it was submitted to Meta, or
      #   sent for Sent's own review. Null for a channel not in review, and for WhatsApp
      #   while it was not submitted to Meta
      #
      #   @return [String, nil]
      optional :reviewer, String, nil?: true

      # @!attribute status
      #   PENDING, APPROVED, REJECTED, REVOKED when an approval was withdrawn, SUPERSEDED
      #   when a newer version replaced it before a decision, or the state WhatsApp
      #   reports for the template (PAUSED, DISABLED, DELETED and the like)
      #
      #   @return [String, nil]
      optional :status, String

      # @!attribute updated_at
      #   When the channel was decided, or submitted while it is in review
      #
      #   @return [Time, nil]
      optional :updated_at, Time

      # @!method initialize(channel: nil, live: nil, reason: nil, reviewer: nil, status: nil, updated_at: nil)
      #   Some parameter documentations has been truncated, see
      #   {Sentdm::Models::TemplateVersionChannel} for more details.
      #
      #   The review of one version of a template on one channel.
      #
      #   @param channel [String] The channel: sms, whatsapp, rcs or mms
      #
      #   @param live [Boolean] Whether this is the version the channel sends, when it sends: approved there and
      #
      #   @param reason [String, nil] Why the channel is not approved, when a reason was given
      #
      #   @param reviewer [String, nil] Who a channel in review is waiting on: meta once it was submitted to Meta, or se
      #
      #   @param status [String] PENDING, APPROVED, REJECTED, REVOKED when an approval was withdrawn, SUPERSEDED
      #
      #   @param updated_at [Time] When the channel was decided, or submitted while it is in review
    end
  end
end
