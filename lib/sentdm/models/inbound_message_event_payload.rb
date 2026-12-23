# frozen_string_literal: true

module Sentdm
  module Models
    class InboundMessageEventPayload < Sentdm::Internal::Type::BaseModel
      # @!attribute inbound_number
      #   The contact's number in E.164 format, meaning the number the message came from.
      #
      #   @return [String]
      required :inbound_number, String

      # @!attribute received_at
      #   When the message was received, in UTC (yyyy-MM-ddTHH:mm:ssZ).
      #
      #   @return [String]
      required :received_at, String

      # @!attribute account_id
      #   The account the message belongs to.
      #
      #   @return [String, nil]
      optional :account_id, String

      # @!attribute channel
      #   The channel the message arrived on, for example sms or mms.
      #
      #   @return [String, nil]
      optional :channel, String

      # @!attribute currency
      #   The currency of price: always USD. Sent with price and omitted without it.
      #
      #   @return [String, nil]
      optional :currency, String, nil?: true

      # @!attribute flow_response
      #   WhatsApp only: what the contact submitted in a Flow. Omitted on every other
      #   message, so their payloads keep the shape they have always had.
      #
      #   @return [Sentdm::Models::InboundMessageEventPayload::FlowResponse::SentDmServicesCommonServicesWebhooksContractsInboundFlowResponseWebhookPayload, Object, nil]
      optional :flow_response, union: -> { Sentdm::InboundMessageEventPayload::FlowResponse }, nil?: true

      # @!attribute media
      #   Attachments the contact sent, present only on channels that carry them (mms
      #   today) and omitted otherwise. Some inbound MMS routes forward text only: their
      #   attachments are unavailable both here and on the stored message.
      #
      #   Each url points at the carrier's own copy of the file — sent.dm records where
      #   the attachment is, not the attachment itself. The link is unauthenticated and
      #   expires on the carrier's schedule, which differs between them: assume days, not
      #   months. Download what you need on receipt; re-reading the message through GET
      #   /v3/messages/{id} returns the same stored link, not a fresh one, so once it
      #   lapses the entry remains with whatever the carrier declared about the file but
      #   the file is no longer reachable.
      #
      #   @return [Array<Sentdm::Models::InboundMedia>, nil]
      optional :media, -> { Sentdm::Internal::Type::ArrayOf[Sentdm::InboundMedia] }, nil?: true

      # @!attribute message_id
      #   The inbound message.
      #
      #   @return [String, nil]
      optional :message_id, String

      # @!attribute outbound_number
      #   Your number in E.164 format, meaning the number the message was addressed to.
      #
      #   @return [String, nil]
      optional :outbound_number, String

      # @!attribute price
      #   What receiving this message was charged, in USD. Omitted when it cost nothing.
      #
      #   @return [Float, nil]
      optional :price, Float, nil?: true

      # @!attribute referral
      #   The ad the contact tapped to start the conversation, present only on whatsapp
      #   messages sent from a Click to WhatsApp ad and omitted entirely otherwise.
      #
      #   This is Meta's referral object passed through unchanged, with Meta's field names
      #   and nesting: source_url, source_id, source_type, headline, body, media_type,
      #   image_url (image ads), video_url and thumbnail_url (video ads), ctwa_clid and
      #   welcome_message.text. Which fields appear is Meta's decision: ctwa_clid in
      #   particular is not sent for ads shown in WhatsApp Status, so treat every field as
      #   optional.
      #
      #   @return [Object, nil]
      optional :referral, union: -> { Sentdm::InboundMessageEventPayload::Referral }, nil?: true

      # @!attribute segments
      #   The segments Price was charged for: always 1 for a received message. Omitted
      #   with price.
      #
      #   @return [Integer, nil]
      optional :segments, Integer, nil?: true

      # @!attribute sent_agent_id
      #   The Sent agent whose conversation this reply arrived in, when the contact is in
      #   one, as on the messages it sent. Absent otherwise.
      #
      #   @return [String, nil]
      optional :sent_agent_id, String, nil?: true

      # @!attribute sent_instance_id
      #   The conversation (agent × contact) the reply belongs to, when it belongs to one.
      #
      #   @return [String, nil]
      optional :sent_instance_id, String, nil?: true

      # @!attribute text
      #   The message body. Sent as null when the inbound message carried no text, for
      #   example a media-only message. The field is always present, so read it and check
      #   for null rather than checking whether the key exists.
      #
      #   @return [String, nil]
      optional :text, String, nil?: true

      # @!attribute updated_at
      #   When the message was received, in UTC (yyyy-MM-ddTHH:mm:ssZ). Same value as
      #   ReceivedAt, kept for envelope consistency with outbound events.
      #
      #   @return [String, nil]
      optional :updated_at, String

      # @!method initialize(inbound_number:, received_at:, account_id: nil, channel: nil, currency: nil, flow_response: nil, media: nil, message_id: nil, outbound_number: nil, price: nil, referral: nil, segments: nil, sent_agent_id: nil, sent_instance_id: nil, text: nil, updated_at: nil)
      #   Some parameter documentations has been truncated, see
      #   {Sentdm::Models::InboundMessageEventPayload} for more details.
      #
      #   Body of a message.received event. Delivered when a contact messages one of your
      #   numbers.
      #
      #   @param inbound_number [String] The contact's number in E.164 format, meaning the number the message came from.
      #
      #   @param received_at [String] When the message was received, in UTC (yyyy-MM-ddTHH:mm:ssZ).
      #
      #   @param account_id [String] The account the message belongs to.
      #
      #   @param channel [String] The channel the message arrived on, for example sms or mms.
      #
      #   @param currency [String, nil] The currency of price: always USD. Sent with price and omitted without it.
      #
      #   @param flow_response [Sentdm::Models::InboundMessageEventPayload::FlowResponse::SentDmServicesCommonServicesWebhooksContractsInboundFlowResponseWebhookPayload, Object, nil] WhatsApp only: what the contact submitted in a Flow. Omitted on every other mess
      #
      #   @param media [Array<Sentdm::Models::InboundMedia>, nil] Attachments the contact sent, present only on channels that carry them (mms toda
      #
      #   @param message_id [String] The inbound message.
      #
      #   @param outbound_number [String] Your number in E.164 format, meaning the number the message was addressed to.
      #
      #   @param price [Float, nil] What receiving this message was charged, in USD. Omitted when it cost nothing.
      #
      #   @param referral [Object, nil] The ad the contact tapped to start the conversation, present only on whatsapp
      #
      #   @param segments [Integer, nil] The segments Price was charged for: always 1 for a received message. Omitted wit
      #
      #   @param sent_agent_id [String, nil] The Sent agent whose conversation this reply arrived in, when the contact is in
      #
      #   @param sent_instance_id [String, nil] The conversation (agent × contact) the reply belongs to, when it belongs to one.
      #
      #   @param text [String, nil] The message body. Sent as null when the inbound message carried no text, for
      #
      #   @param updated_at [String] When the message was received, in UTC (yyyy-MM-ddTHH:mm:ssZ). Same value as

      # WhatsApp only: what the contact submitted in a Flow. Omitted on every other
      # message, so their payloads keep the shape they have always had.
      #
      # @see Sentdm::Models::InboundMessageEventPayload#flow_response
      module FlowResponse
        extend Sentdm::Internal::Type::Union

        # The answers to a WhatsApp Flow and the message whose Flow was submitted.
        variant -> { Sentdm::InboundMessageEventPayload::FlowResponse::SentDmServicesCommonServicesWebhooksContractsInboundFlowResponseWebhookPayload }

        variant Sentdm::Internal::Type::Unknown

        class SentDmServicesCommonServicesWebhooksContractsInboundFlowResponseWebhookPayload < Sentdm::Internal::Type::BaseModel
          # @!attribute answers
          #   The answers as WhatsApp returns them, keyed by the Flow's own field names.
          #
          #   @return [Object, nil]
          optional :answers, Sentdm::Internal::Type::Unknown

          # @!attribute flow_id
          #
          #   @return [String, nil]
          optional :flow_id, String, nil?: true

          # @!attribute in_reply_to
          #   The Sent message whose Flow was submitted; null when the reply names none this
          #   account sent.
          #
          #   @return [String, nil]
          optional :in_reply_to, String, nil?: true

          # @!attribute template_id
          #
          #   @return [String, nil]
          optional :template_id, String, nil?: true

          # @!method initialize(answers: nil, flow_id: nil, in_reply_to: nil, template_id: nil)
          #   Some parameter documentations has been truncated, see
          #   {Sentdm::Models::InboundMessageEventPayload::FlowResponse::SentDmServicesCommonServicesWebhooksContractsInboundFlowResponseWebhookPayload}
          #   for more details.
          #
          #   The answers to a WhatsApp Flow and the message whose Flow was submitted.
          #
          #   @param answers [Object] The answers as WhatsApp returns them, keyed by the Flow's own field names.
          #
          #   @param flow_id [String, nil]
          #
          #   @param in_reply_to [String, nil] The Sent message whose Flow was submitted; null when the reply names none this a
          #
          #   @param template_id [String, nil]
        end

        # @!method self.variants
        #   @return [Array(Sentdm::Models::InboundMessageEventPayload::FlowResponse::SentDmServicesCommonServicesWebhooksContractsInboundFlowResponseWebhookPayload, Object)]
      end

      # The ad the contact tapped to start the conversation, present only on whatsapp
      # messages sent from a Click to WhatsApp ad and omitted entirely otherwise.
      #
      # This is Meta's referral object passed through unchanged, with Meta's field names
      # and nesting: source_url, source_id, source_type, headline, body, media_type,
      # image_url (image ads), video_url and thumbnail_url (video ads), ctwa_clid and
      # welcome_message.text. Which fields appear is Meta's decision: ctwa_clid in
      # particular is not sent for ads shown in WhatsApp Status, so treat every field as
      # optional.
      #
      # @see Sentdm::Models::InboundMessageEventPayload#referral
      module Referral
        extend Sentdm::Internal::Type::Union

        variant Sentdm::Internal::Type::Unknown

        # @!method self.variants
        #   @return [Array(Object)]
      end
    end
  end
end
