# typed: strong

module Sentdm
  module Models
    class InboundMessageEventPayload < Sentdm::Internal::Type::BaseModel
      OrHash = T.type_alias { T.any(Sentdm::InboundMessageEventPayload, Sentdm::Internal::AnyHash) }

      # The contact's number in E.164 format, meaning the number the message came from.
      sig { returns(String) }
      attr_accessor :inbound_number

      # When the message was received, in UTC (yyyy-MM-ddTHH:mm:ssZ).
      sig { returns(String) }
      attr_accessor :received_at

      # The account the message belongs to.
      sig { returns(T.nilable(String)) }
      attr_reader :account_id

      sig { params(account_id: String).void }
      attr_writer :account_id

      # The channel the message arrived on, for example sms or mms.
      sig { returns(T.nilable(String)) }
      attr_reader :channel

      sig { params(channel: String).void }
      attr_writer :channel

      # The currency of price: always USD. Sent with price and omitted without it.
      sig { returns(T.nilable(String)) }
      attr_accessor :currency

      # WhatsApp only: what the contact submitted in a Flow. Omitted on every other
      # message, so their payloads keep the shape they have always had.
      sig { returns(T.nilable(Sentdm::InboundMessageEventPayload::FlowResponse::Variants)) }
      attr_accessor :flow_response

      # Attachments the contact sent, present only on channels that carry them (mms
      # today) and omitted otherwise. Some inbound MMS routes forward text only: their
      # attachments are unavailable both here and on the stored message.
      #
      # Each url points at the carrier's own copy of the file — sent.dm records where
      # the attachment is, not the attachment itself. The link is unauthenticated and
      # expires on the carrier's schedule, which differs between them: assume days, not
      # months. Download what you need on receipt; re-reading the message through GET
      # /v3/messages/{id} returns the same stored link, not a fresh one, so once it
      # lapses the entry remains with whatever the carrier declared about the file but
      # the file is no longer reachable.
      sig { returns(T.nilable(T::Array[Sentdm::InboundMedia])) }
      attr_accessor :media

      # The inbound message.
      sig { returns(T.nilable(String)) }
      attr_reader :message_id

      sig { params(message_id: String).void }
      attr_writer :message_id

      # Your number in E.164 format, meaning the number the message was addressed to.
      sig { returns(T.nilable(String)) }
      attr_reader :outbound_number

      sig { params(outbound_number: String).void }
      attr_writer :outbound_number

      # What receiving this message was charged, in USD. Omitted when it cost nothing.
      sig { returns(T.nilable(Float)) }
      attr_accessor :price

      # The ad the contact tapped to start the conversation, present only on whatsapp
      # messages sent from a Click to WhatsApp ad and omitted entirely otherwise.
      #
      # This is Meta's referral object passed through unchanged, with Meta's field names
      # and nesting: source_url, source_id, source_type, headline, body, media_type,
      # image_url (image ads), video_url and thumbnail_url (video ads), ctwa_clid and
      # welcome_message.text. Which fields appear is Meta's decision: ctwa_clid in
      # particular is not sent for ads shown in WhatsApp Status, so treat every field as
      # optional.
      sig { returns(T.nilable(Sentdm::InboundMessageEventPayload::Referral::Variants)) }
      attr_accessor :referral

      # The segments Price was charged for: always 1 for a received message. Omitted
      # with price.
      sig { returns(T.nilable(Integer)) }
      attr_accessor :segments

      # The Sent agent whose conversation this reply arrived in, when the contact is in
      # one, as on the messages it sent. Absent otherwise.
      sig { returns(T.nilable(String)) }
      attr_accessor :sent_agent_id

      # The conversation (agent × contact) the reply belongs to, when it belongs to one.
      sig { returns(T.nilable(String)) }
      attr_accessor :sent_instance_id

      # The message body. Sent as null when the inbound message carried no text, for
      # example a media-only message. The field is always present, so read it and check
      # for null rather than checking whether the key exists.
      sig { returns(T.nilable(String)) }
      attr_accessor :text

      # When the message was received, in UTC (yyyy-MM-ddTHH:mm:ssZ). Same value as
      # ReceivedAt, kept for envelope consistency with outbound events.
      sig { returns(T.nilable(String)) }
      attr_reader :updated_at

      sig { params(updated_at: String).void }
      attr_writer :updated_at

      # Body of a message.received event. Delivered when a contact messages one of your
      # numbers.
      sig do
        params(
          inbound_number: String,
          received_at: String,
          account_id: String,
          channel: String,
          currency: T.nilable(String),
          flow_response: T.nilable(
            T.any(
              Sentdm::InboundMessageEventPayload::FlowResponse::SentDmServicesCommonServicesWebhooksContractsInboundFlowResponseWebhookPayload::OrHash,
              T.anything
            )
          ),
          media: T.nilable(T::Array[Sentdm::InboundMedia::OrHash]),
          message_id: String,
          outbound_number: String,
          price: T.nilable(Float),
          referral: T.nilable(Sentdm::InboundMessageEventPayload::Referral::Variants),
          segments: T.nilable(Integer),
          sent_agent_id: T.nilable(String),
          sent_instance_id: T.nilable(String),
          text: T.nilable(String),
          updated_at: String
        )
          .returns(T.attached_class)
      end
      def self.new(
        # The contact's number in E.164 format, meaning the number the message came from.
      inbound_number:,
        # When the message was received, in UTC (yyyy-MM-ddTHH:mm:ssZ).
      received_at:,
        # The account the message belongs to.
      account_id: nil,
        # The channel the message arrived on, for example sms or mms.
      channel: nil,
        # The currency of price: always USD. Sent with price and omitted without it.
      currency: nil,
        # WhatsApp only: what the contact submitted in a Flow. Omitted on every other
      # message, so their payloads keep the shape they have always had.
      flow_response: nil,
        # Attachments the contact sent, present only on channels that carry them (mms
      # today) and omitted otherwise. Some inbound MMS routes forward text only: their
      # attachments are unavailable both here and on the stored message.
      #
      # Each url points at the carrier's own copy of the file — sent.dm records where
      # the attachment is, not the attachment itself. The link is unauthenticated and
      # expires on the carrier's schedule, which differs between them: assume days, not
      # months. Download what you need on receipt; re-reading the message through GET
      # /v3/messages/{id} returns the same stored link, not a fresh one, so once it
      # lapses the entry remains with whatever the carrier declared about the file but
      # the file is no longer reachable.
      media: nil,
        # The inbound message.
      message_id: nil,
        # Your number in E.164 format, meaning the number the message was addressed to.
      outbound_number: nil,
        # What receiving this message was charged, in USD. Omitted when it cost nothing.
      price: nil,
        # The ad the contact tapped to start the conversation, present only on whatsapp
      # messages sent from a Click to WhatsApp ad and omitted entirely otherwise.
      #
      # This is Meta's referral object passed through unchanged, with Meta's field names
      # and nesting: source_url, source_id, source_type, headline, body, media_type,
      # image_url (image ads), video_url and thumbnail_url (video ads), ctwa_clid and
      # welcome_message.text. Which fields appear is Meta's decision: ctwa_clid in
      # particular is not sent for ads shown in WhatsApp Status, so treat every field as
      # optional.
      referral: nil,
        # The segments Price was charged for: always 1 for a received message. Omitted
      # with price.
      segments: nil,
        # The Sent agent whose conversation this reply arrived in, when the contact is in
      # one, as on the messages it sent. Absent otherwise.
      sent_agent_id: nil,
        # The conversation (agent × contact) the reply belongs to, when it belongs to one.
      sent_instance_id: nil,
        # The message body. Sent as null when the inbound message carried no text, for
      # example a media-only message. The field is always present, so read it and check
      # for null rather than checking whether the key exists.
      text: nil,
        # When the message was received, in UTC (yyyy-MM-ddTHH:mm:ssZ). Same value as
      # ReceivedAt, kept for envelope consistency with outbound events.
      updated_at: nil
      ); end

      sig do
        override
          .returns(
            {
              inbound_number: String,
              received_at: String,
              account_id: String,
              channel: String,
              currency: T.nilable(String),
              flow_response: T.nilable(Sentdm::InboundMessageEventPayload::FlowResponse::Variants),
              media: T.nilable(T::Array[Sentdm::InboundMedia]),
              message_id: String,
              outbound_number: String,
              price: T.nilable(Float),
              referral: T.nilable(Sentdm::InboundMessageEventPayload::Referral::Variants),
              segments: T.nilable(Integer),
              sent_agent_id: T.nilable(String),
              sent_instance_id: T.nilable(String),
              text: T.nilable(String),
              updated_at: String
            }
          )
      end
      def to_hash; end

      # WhatsApp only: what the contact submitted in a Flow. Omitted on every other
      # message, so their payloads keep the shape they have always had.
      module FlowResponse
        extend Sentdm::Internal::Type::Union

        Variants =
          T.type_alias do
            T.nilable(
              T.any(
                Sentdm::InboundMessageEventPayload::FlowResponse::SentDmServicesCommonServicesWebhooksContractsInboundFlowResponseWebhookPayload,
                T.anything
              )
            )
          end

        class SentDmServicesCommonServicesWebhooksContractsInboundFlowResponseWebhookPayload < Sentdm::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Sentdm::InboundMessageEventPayload::FlowResponse::SentDmServicesCommonServicesWebhooksContractsInboundFlowResponseWebhookPayload,
                Sentdm::Internal::AnyHash
              )
            end

          # The answers as WhatsApp returns them, keyed by the Flow's own field names.
          sig { returns(T.nilable(T.anything)) }
          attr_reader :answers

          sig { params(answers: T.anything).void }
          attr_writer :answers

          sig { returns(T.nilable(String)) }
          attr_accessor :flow_id

          # The Sent message whose Flow was submitted; null when the reply names none this
          # account sent.
          sig { returns(T.nilable(String)) }
          attr_accessor :in_reply_to

          sig { returns(T.nilable(String)) }
          attr_accessor :template_id

          # The answers to a WhatsApp Flow and the message whose Flow was submitted.
          sig do
            params(
              answers: T.anything,
              flow_id: T.nilable(String),
              in_reply_to: T.nilable(String),
              template_id: T.nilable(String)
            )
              .returns(T.attached_class)
          end
          def self.new(
            # The answers as WhatsApp returns them, keyed by the Flow's own field names.
          answers: nil,
            flow_id: nil,
            # The Sent message whose Flow was submitted; null when the reply names none this
          # account sent.
          in_reply_to: nil,
            template_id: nil
          ); end

          sig do
            override
              .returns(
                {answers: T.anything, flow_id: T.nilable(String), in_reply_to: T.nilable(String), template_id: T.nilable(String)}
              )
          end
          def to_hash; end
        end

        sig { override.returns(T::Array[Sentdm::InboundMessageEventPayload::FlowResponse::Variants]) }
        def self.variants; end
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
      module Referral
        extend Sentdm::Internal::Type::Union

        Variants = T.type_alias { T.anything }

        sig { override.returns(T::Array[Sentdm::InboundMessageEventPayload::Referral::Variants]) }
        def self.variants; end
      end
    end
  end
end
