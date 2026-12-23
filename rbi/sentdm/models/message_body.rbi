# typed: strong

module Sentdm
  module Models
    class MessageBody < Sentdm::Internal::Type::BaseModel
      OrHash = T.type_alias { T.any(Sentdm::MessageBody, Sentdm::Internal::AnyHash) }

      sig { returns(T.nilable(T::Array[Sentdm::MessageButton])) }
      attr_accessor :buttons

      # How many RCS rich cards the message sent in its card message: one is a
      # standalone card, more is a carousel. Null on every other message, and on a card
      # message recorded before it was kept (RcsBillingUnits then counts CardMedia).
      # CardMedia cannot say it, as a card needs no image.
      sig { returns(T.nilable(Integer)) }
      attr_accessor :card_count

      # The images and videos of the RCS rich cards a message sent, in card order; null
      # on every other message. The cards' titles and descriptions are lines of Content
      # and their suggestions are in Buttons, so history and the inbox show them as they
      # show any message.
      #
      # Not Media: a replay resends that as the request's attachments
      # (MessageReplayCommandBuilder), which would turn a card's picture into an MMS
      # attachment or a WhatsApp header on the next attempt.
      sig { returns(T.nilable(T::Array[Sentdm::MessageMedia])) }
      attr_accessor :card_media

      sig { returns(T.nilable(String)) }
      attr_reader :content

      sig { params(content: String).void }
      attr_writer :content

      # WhatsApp only: what a contact submitted in a Flow, on the inbound message that
      # carried it; null on every other message. Written once, when the inbound message
      # is stored, so the outbound rebuilds never meet it.
      sig { returns(T.nilable(Sentdm::MessageBody::FlowResponse::Variants)) }
      attr_accessor :flow_response

      sig { returns(T.nilable(String)) }
      attr_accessor :footer

      sig { returns(T.nilable(String)) }
      attr_accessor :header

      # The asset delivered on a media header, when the template has one.
      #
      # Deliberately a separate field rather than part of Header: that is rendered
      # _text_ which RcsChannelOrchestrator prepends as a line of the body, so putting a
      # URL there would leak a raw link into RCS and SMS transcripts. Keeping the asset
      # out of the text means display surfaces can show the image while every text path
      # stays clean.
      sig { returns(T.nilable(Sentdm::MessageBody::HeaderMedia::Variants)) }
      attr_accessor :header_media

      # Media recorded with the message, including MMS attachments, RCS files and
      # template media, and captured inbound attachments.
      #
      # Persisted rather than derived because a resend and a curfew release rebuild the
      # send from the stored row — MessageReplayCommandBuilder reads templateId and
      # templateVariables and nothing else — so media that lives only on the original
      # request would silently turn a replayed MMS into a text message.
      sig { returns(T.nilable(T::Array[Sentdm::MessageMedia])) }
      attr_accessor :media

      # MMS subject line. Null on every other channel.
      sig { returns(T.nilable(String)) }
      attr_accessor :subject

      # Structured message body format for database storage. Preserves channel-specific
      # components (header, header media, body, footer, buttons, MMS subject and media).
      #
      # Persisted as the messageBody jsonb column on Messages. Every write path goes
      # through MessageUtils.MessageBodyJsonOptions, which writes nulls, so the envelope
      # shape is stable regardless of channel or status. Anything that rebuilds this
      # object field by field — the four IMessageBodyStrategy implementations and
      # MessageUtils.BuildSegmentBody — has to carry every member, or that member is
      # silently dropped on whichever path forgot it.
      sig do
        params(
          buttons: T.nilable(T::Array[Sentdm::MessageButton::OrHash]),
          card_count: T.nilable(Integer),
          card_media: T.nilable(T::Array[Sentdm::MessageMedia::OrHash]),
          content: String,
          flow_response: T.nilable(
            T.any(
              Sentdm::MessageBody::FlowResponse::SentDmServicesCommonEntitiesMessageFlowResponse::OrHash,
              T.anything
            )
          ),
          footer: T.nilable(String),
          header: T.nilable(String),
          header_media: T.nilable(T.any(Sentdm::MessageHeaderMedia::OrHash, T.anything)),
          media: T.nilable(T::Array[Sentdm::MessageMedia::OrHash]),
          subject: T.nilable(String)
        )
          .returns(T.attached_class)
      end
      def self.new(
        buttons: nil,
        # How many RCS rich cards the message sent in its card message: one is a
      # standalone card, more is a carousel. Null on every other message, and on a card
      # message recorded before it was kept (RcsBillingUnits then counts CardMedia).
      # CardMedia cannot say it, as a card needs no image.
      card_count: nil,
        # The images and videos of the RCS rich cards a message sent, in card order; null
      # on every other message. The cards' titles and descriptions are lines of Content
      # and their suggestions are in Buttons, so history and the inbox show them as they
      # show any message.
      #
      # Not Media: a replay resends that as the request's attachments
      # (MessageReplayCommandBuilder), which would turn a card's picture into an MMS
      # attachment or a WhatsApp header on the next attempt.
      card_media: nil,
        content: nil,
        # WhatsApp only: what a contact submitted in a Flow, on the inbound message that
      # carried it; null on every other message. Written once, when the inbound message
      # is stored, so the outbound rebuilds never meet it.
      flow_response: nil,
        footer: nil,
        header: nil,
        # The asset delivered on a media header, when the template has one.
      #
      # Deliberately a separate field rather than part of Header: that is rendered
      # _text_ which RcsChannelOrchestrator prepends as a line of the body, so putting a
      # URL there would leak a raw link into RCS and SMS transcripts. Keeping the asset
      # out of the text means display surfaces can show the image while every text path
      # stays clean.
      header_media: nil,
        # Media recorded with the message, including MMS attachments, RCS files and
      # template media, and captured inbound attachments.
      #
      # Persisted rather than derived because a resend and a curfew release rebuild the
      # send from the stored row — MessageReplayCommandBuilder reads templateId and
      # templateVariables and nothing else — so media that lives only on the original
      # request would silently turn a replayed MMS into a text message.
      media: nil,
        # MMS subject line. Null on every other channel.
      subject: nil
      ); end

      sig do
        override
          .returns(
            {
              buttons: T.nilable(T::Array[Sentdm::MessageButton]),
              card_count: T.nilable(Integer),
              card_media: T.nilable(T::Array[Sentdm::MessageMedia]),
              content: String,
              flow_response: T.nilable(Sentdm::MessageBody::FlowResponse::Variants),
              footer: T.nilable(String),
              header: T.nilable(String),
              header_media: T.nilable(Sentdm::MessageBody::HeaderMedia::Variants),
              media: T.nilable(T::Array[Sentdm::MessageMedia]),
              subject: T.nilable(String)
            }
          )
      end
      def to_hash; end

      # WhatsApp only: what a contact submitted in a Flow, on the inbound message that
      # carried it; null on every other message. Written once, when the inbound message
      # is stored, so the outbound rebuilds never meet it.
      module FlowResponse
        extend Sentdm::Internal::Type::Union

        Variants =
          T.type_alias do
            T.nilable(
              T.any(Sentdm::MessageBody::FlowResponse::SentDmServicesCommonEntitiesMessageFlowResponse, T.anything)
            )
          end

        class SentDmServicesCommonEntitiesMessageFlowResponse < Sentdm::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Sentdm::MessageBody::FlowResponse::SentDmServicesCommonEntitiesMessageFlowResponse,
                Sentdm::Internal::AnyHash
              )
            end

          sig { returns(T.nilable(T.anything)) }
          attr_reader :answers

          sig { params(answers: T.anything).void }
          attr_writer :answers

          # The Flow the message's button opened, as the message recorded it.
          sig { returns(T.nilable(String)) }
          attr_accessor :flow_id

          # The message whose Flow was submitted; null when the reply names none this
          # customer sent.
          sig { returns(T.nilable(String)) }
          attr_accessor :in_reply_to

          # The template that message was sent from.
          sig { returns(T.nilable(String)) }
          attr_accessor :template_id

          # The answers to a WhatsApp Flow, with the message the contact answered. The
          # answers are kept as WhatsApp returned them, keyed by the Flow's own field names,
          # which only the customer who built the Flow knows the meaning of.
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
            answers: nil,
            # The Flow the message's button opened, as the message recorded it.
          flow_id: nil,
            # The message whose Flow was submitted; null when the reply names none this
          # customer sent.
          in_reply_to: nil,
            # The template that message was sent from.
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

        sig { override.returns(T::Array[Sentdm::MessageBody::FlowResponse::Variants]) }
        def self.variants; end
      end

      # The asset delivered on a media header, when the template has one.
      #
      # Deliberately a separate field rather than part of Header: that is rendered
      # _text_ which RcsChannelOrchestrator prepends as a line of the body, so putting a
      # URL there would leak a raw link into RCS and SMS transcripts. Keeping the asset
      # out of the text means display surfaces can show the image while every text path
      # stays clean.
      module HeaderMedia
        extend Sentdm::Internal::Type::Union

        Variants = T.type_alias { T.nilable(T.any(Sentdm::MessageHeaderMedia, T.anything)) }

        sig { override.returns(T::Array[Sentdm::MessageBody::HeaderMedia::Variants]) }
        def self.variants; end
      end
    end
  end
end
