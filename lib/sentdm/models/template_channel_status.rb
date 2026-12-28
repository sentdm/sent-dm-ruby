# frozen_string_literal: true

module Sentdm
  module Models
    class TemplateChannelStatus < Sentdm::Internal::Type::BaseModel
      # @!attribute channel
      #   The channel: sms, whatsapp, rcs or mms
      #
      #   @return [String, nil]
      optional :channel, String

      # @!attribute reason
      #   Why the channel is not approved, when a reason was given
      #
      #   @return [String, nil]
      optional :reason, String, nil?: true

      # @!attribute status
      #   APPROVED while the channel sends the template. Otherwise where its review
      #   stands: PENDING while it is in review, REJECTED once it was rejected, REVOKED
      #   when an approval was withdrawn, or the state WhatsApp reports for the template
      #   (PAUSED, DISABLED, DELETED and the like).
      #
      #   @return [String, nil]
      optional :status, String

      # @!attribute updated_at
      #   When the channel's status was last decided
      #
      #   @return [Time, nil]
      optional :updated_at, Time

      # @!method initialize(channel: nil, reason: nil, status: nil, updated_at: nil)
      #   Some parameter documentations has been truncated, see
      #   {Sentdm::Models::TemplateChannelStatus} for more details.
      #
      #   Where a template stands on one channel.
      #
      #   @param channel [String] The channel: sms, whatsapp, rcs or mms
      #
      #   @param reason [String, nil] Why the channel is not approved, when a reason was given
      #
      #   @param status [String] APPROVED while the channel sends the template. Otherwise where its review stands
      #
      #   @param updated_at [Time] When the channel's status was last decided
    end
  end
end
