# frozen_string_literal: true

module Sentdm
  module Models
    class MessageRecipient < Sentdm::Internal::Type::BaseModel
      # @!attribute body
      #   Body preview when available. Automatic routing can show an SMS preview before
      #   the final channel is selected. A preview longer than 4,096 characters is cut
      #   there. Simulated recipients can omit it.
      #
      #   @return [String, nil]
      optional :body, String, nil?: true

      # @!attribute channel
      #   Requested channel: sms, whatsapp, rcs or mms. Automatic routing returns sent on
      #   live requests and can be null in sandbox.
      #
      #   @return [String, nil]
      optional :channel, String, nil?: true

      # @!attribute message_id
      #   Identifier for tracking this recipient's message.
      #
      #   @return [String, nil]
      optional :message_id, String

      # @!attribute to
      #   Recipient as supplied, which can omit the leading plus.
      #
      #   @return [String, nil]
      optional :to, String

      # @!method initialize(body: nil, channel: nil, message_id: nil, to: nil)
      #   Some parameter documentations has been truncated, see
      #   {Sentdm::Models::MessageRecipient} for more details.
      #
      #   What one recipient of a send got, as the API reports it.
      #
      #   @param body [String, nil] Body preview when available. Automatic routing can show an SMS preview before th
      #
      #   @param channel [String, nil] Requested channel: sms, whatsapp, rcs or mms. Automatic routing returns sent on
      #
      #   @param message_id [String] Identifier for tracking this recipient's message.
      #
      #   @param to [String] Recipient as supplied, which can omit the leading plus.
    end
  end
end
