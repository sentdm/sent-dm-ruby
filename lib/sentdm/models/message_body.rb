# frozen_string_literal: true

module Sentdm
  module Models
    class MessageBody < Sentdm::Internal::Type::BaseModel
      # @!attribute buttons
      #
      #   @return [Array<Sentdm::Models::MessageButton>, nil]
      optional :buttons, -> { Sentdm::Internal::Type::ArrayOf[Sentdm::MessageButton] }, nil?: true

      # @!attribute card_count
      #   How many RCS rich cards the message sent in its card message: one is a
      #   standalone card, more is a carousel. Null on every other message, and on a card
      #   message recorded before it was kept (RcsBillingUnits then counts CardMedia).
      #   CardMedia cannot say it, as a card needs no image.
      #
      #   @return [Integer, nil]
      optional :card_count, Integer, api_name: :cardCount, nil?: true

      # @!attribute card_media
      #   The images and videos of the RCS rich cards a message sent, in card order; null
      #   on every other message. The cards' titles and descriptions are lines of Content
      #   and their suggestions are in Buttons, so history and the inbox show them as they
      #   show any message.
      #
      #   Not Media: a replay resends that as the request's attachments
      #   (MessageReplayCommandBuilder), which would turn a card's picture into an MMS
      #   attachment or a WhatsApp header on the next attempt.
      #
      #   @return [Array<Sentdm::Models::MessageMedia>, nil]
      optional :card_media,
               -> { Sentdm::Internal::Type::ArrayOf[Sentdm::MessageMedia] },
               api_name: :cardMedia,
               nil?: true

      # @!attribute content
      #
      #   @return [String, nil]
      optional :content, String

      # @!attribute flow_response
      #   WhatsApp only: what a contact submitted in a Flow, on the inbound message that
      #   carried it; null on every other message. Written once, when the inbound message
      #   is stored, so the outbound rebuilds never meet it.
      #
      #   @return [Sentdm::Models::MessageBody::FlowResponse::SentDmServicesCommonEntitiesMessageFlowResponse, Object, nil]
      optional :flow_response,
               union: -> { Sentdm::MessageBody::FlowResponse },
               api_name: :flowResponse,
               nil?: true

      # @!attribute footer
      #
      #   @return [String, nil]
      optional :footer, String, nil?: true

      # @!attribute header
      #
      #   @return [String, nil]
      optional :header, String, nil?: true

      # @!attribute header_media
      #   The asset delivered on a media header, when the template has one.
      #
      #   Deliberately a separate field rather than part of Header: that is rendered
      #   _text_ which RcsChannelOrchestrator prepends as a line of the body, so putting a
      #   URL there would leak a raw link into RCS and SMS transcripts. Keeping the asset
      #   out of the text means display surfaces can show the image while every text path
      #   stays clean.
      #
      #   @return [Sentdm::Models::MessageHeaderMedia, Object, nil]
      optional :header_media, union: -> { Sentdm::MessageBody::HeaderMedia }, api_name: :headerMedia, nil?: true

      # @!attribute media
      #   Media recorded with the message, including MMS attachments, RCS files and
      #   template media, and captured inbound attachments.
      #
      #   Persisted rather than derived because a resend and a curfew release rebuild the
      #   send from the stored row — MessageReplayCommandBuilder reads templateId and
      #   templateVariables and nothing else — so media that lives only on the original
      #   request would silently turn a replayed MMS into a text message.
      #
      #   @return [Array<Sentdm::Models::MessageMedia>, nil]
      optional :media, -> { Sentdm::Internal::Type::ArrayOf[Sentdm::MessageMedia] }, nil?: true

      # @!attribute subject
      #   MMS subject line. Null on every other channel.
      #
      #   @return [String, nil]
      optional :subject, String, nil?: true

      # @!method initialize(buttons: nil, card_count: nil, card_media: nil, content: nil, flow_response: nil, footer: nil, header: nil, header_media: nil, media: nil, subject: nil)
      #   Some parameter documentations has been truncated, see
      #   {Sentdm::Models::MessageBody} for more details.
      #
      #   Structured message body format for database storage. Preserves channel-specific
      #   components (header, header media, body, footer, buttons, MMS subject and media).
      #
      #   Persisted as the messageBody jsonb column on Messages. Every write path goes
      #   through MessageUtils.MessageBodyJsonOptions, which writes nulls, so the envelope
      #   shape is stable regardless of channel or status. Anything that rebuilds this
      #   object field by field — the four IMessageBodyStrategy implementations and
      #   MessageUtils.BuildSegmentBody — has to carry every member, or that member is
      #   silently dropped on whichever path forgot it.
      #
      #   @param buttons [Array<Sentdm::Models::MessageButton>, nil]
      #
      #   @param card_count [Integer, nil] How many RCS rich cards the message sent in its card message: one is a standalon
      #
      #   @param card_media [Array<Sentdm::Models::MessageMedia>, nil] The images and videos of the RCS rich cards a message sent, in card order; null
      #
      #   @param content [String]
      #
      #   @param flow_response [Sentdm::Models::MessageBody::FlowResponse::SentDmServicesCommonEntitiesMessageFlowResponse, Object, nil] WhatsApp only: what a contact submitted in a Flow, on the inbound message that c
      #
      #   @param footer [String, nil]
      #
      #   @param header [String, nil]
      #
      #   @param header_media [Sentdm::Models::MessageHeaderMedia, Object, nil] The asset delivered on a media header, when the template has one.
      #
      #   @param media [Array<Sentdm::Models::MessageMedia>, nil] Media recorded with the message, including MMS attachments, RCS files and templa
      #
      #   @param subject [String, nil] MMS subject line. Null on every other channel.

      # WhatsApp only: what a contact submitted in a Flow, on the inbound message that
      # carried it; null on every other message. Written once, when the inbound message
      # is stored, so the outbound rebuilds never meet it.
      #
      # @see Sentdm::Models::MessageBody#flow_response
      module FlowResponse
        extend Sentdm::Internal::Type::Union

        # The answers to a WhatsApp Flow, with the message the contact answered. The answers are kept as WhatsApp returned them,
        # keyed by the Flow's own field names, which only the customer who built the Flow knows the meaning of.
        variant -> { Sentdm::MessageBody::FlowResponse::SentDmServicesCommonEntitiesMessageFlowResponse }

        variant Sentdm::Internal::Type::Unknown

        class SentDmServicesCommonEntitiesMessageFlowResponse < Sentdm::Internal::Type::BaseModel
          # @!attribute answers
          #
          #   @return [Object, nil]
          optional :answers, Sentdm::Internal::Type::Unknown

          # @!attribute flow_id
          #   The Flow the message's button opened, as the message recorded it.
          #
          #   @return [String, nil]
          optional :flow_id, String, api_name: :flowId, nil?: true

          # @!attribute in_reply_to
          #   The message whose Flow was submitted; null when the reply names none this
          #   customer sent.
          #
          #   @return [String, nil]
          optional :in_reply_to, String, api_name: :inReplyTo, nil?: true

          # @!attribute template_id
          #   The template that message was sent from.
          #
          #   @return [String, nil]
          optional :template_id, String, api_name: :templateId, nil?: true

          # @!method initialize(answers: nil, flow_id: nil, in_reply_to: nil, template_id: nil)
          #   Some parameter documentations has been truncated, see
          #   {Sentdm::Models::MessageBody::FlowResponse::SentDmServicesCommonEntitiesMessageFlowResponse}
          #   for more details.
          #
          #   The answers to a WhatsApp Flow, with the message the contact answered. The
          #   answers are kept as WhatsApp returned them, keyed by the Flow's own field names,
          #   which only the customer who built the Flow knows the meaning of.
          #
          #   @param answers [Object]
          #
          #   @param flow_id [String, nil] The Flow the message's button opened, as the message recorded it.
          #
          #   @param in_reply_to [String, nil] The message whose Flow was submitted; null when the reply names none this custom
          #
          #   @param template_id [String, nil] The template that message was sent from.
        end

        # @!method self.variants
        #   @return [Array(Sentdm::Models::MessageBody::FlowResponse::SentDmServicesCommonEntitiesMessageFlowResponse, Object)]
      end

      # The asset delivered on a media header, when the template has one.
      #
      # Deliberately a separate field rather than part of Header: that is rendered
      # _text_ which RcsChannelOrchestrator prepends as a line of the body, so putting a
      # URL there would leak a raw link into RCS and SMS transcripts. Keeping the asset
      # out of the text means display surfaces can show the image while every text path
      # stays clean.
      #
      # @see Sentdm::Models::MessageBody#header_media
      module HeaderMedia
        extend Sentdm::Internal::Type::Union

        # The media asset that rode a message's header, recorded as sent.
        variant -> { Sentdm::MessageHeaderMedia }

        variant Sentdm::Internal::Type::Unknown

        # @!method self.variants
        #   @return [Array(Sentdm::Models::MessageHeaderMedia, Object)]
      end
    end
  end
end
