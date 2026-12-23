# frozen_string_literal: true

module Sentdm
  module Models
    class TemplateBody < Sentdm::Internal::Type::BaseModel
      # @!attribute mms
      #   MMS-specific content — subject, text and attachments.
      #
      #   Like Rcs, an override that cannot stand on its own: a template still needs a
      #   MultiChannel body or the Sms + Whatsapp pair to be deliverable at all. Without
      #   this slot MMS renders the shared or SMS body, so it is only needed for
      #   MMS-specific copy, a subject or attachments. When present it replaces that body
      #   on MMS rather than adding to it.
      #
      #   @return [Sentdm::Models::TemplateBody::Mms::Template, Sentdm::Models::TemplateBody::Mms::Media, Object, nil]
      optional :mms, union: -> { Sentdm::TemplateBody::Mms }, nil?: true

      # @!attribute multi_channel
      #   The shared body, used for every channel. One half of the choice described above.
      #
      #   @return [Sentdm::Models::TemplateBody::MultiChannel::TemplatesTemplateBodyContent, Sentdm::Models::TemplateBody::MultiChannel::Template, nil]
      optional :multi_channel,
               union: -> { Sentdm::TemplateBody::MultiChannel },
               api_name: :multiChannel,
               nil?: true

      # @!attribute rcs
      #   RCS-specific copy that overrides the chosen strategy for RCS only. The one true
      #   override: optional on top of either strategy, but it cannot be the only body
      #   present. Its length cap is the higher one described on Template.
      #
      #   @return [Sentdm::Models::TemplateBody::Rcs::TemplatesTemplateBodyContent, Sentdm::Models::TemplateBody::Rcs::Template, nil]
      optional :rcs, union: -> { Sentdm::TemplateBody::Rcs }, nil?: true

      # @!attribute sms
      #   The SMS body. It does not override multiChannel, it replaces it.
      #
      #   @return [Sentdm::Models::TemplateBody::SMS::TemplatesTemplateBodyContent, Sentdm::Models::TemplateBody::SMS::Template, nil]
      optional :sms, union: -> { Sentdm::TemplateBody::SMS }, nil?: true

      # @!attribute whatsapp
      #   The WhatsApp body. It does not override multiChannel, it replaces it.
      #
      #   @return [Sentdm::Models::TemplateBody::Whatsapp::TemplatesTemplateBodyContent, Sentdm::Models::TemplateBody::Whatsapp::Template, nil]
      optional :whatsapp, union: -> { Sentdm::TemplateBody::Whatsapp }, nil?: true

      # @!method initialize(mms: nil, multi_channel: nil, rcs: nil, sms: nil, whatsapp: nil)
      #   Some parameter documentations has been truncated, see
      #   {Sentdm::Models::TemplateBody} for more details.
      #
      #   Body section of a message template.
      #
      #   A body picks one of two authoring strategies, and mixing them is refused
      #   (TemplateDefinitionValidator.HaveValidChannelConfiguration): a shared
      #   multiChannel body on its own, or an explicit sms + whatsapp pair, both present.
      #
      #   multiChannel together with sms or whatsapp is rejected, and so is sms or
      #   whatsapp on its own — every template is expected to be deliverable on every
      #   channel. rcs is the one true override: it may accompany either strategy to vary
      #   the copy, but cannot stand alone.
      #
      #   @param mms [Sentdm::Models::TemplateBody::Mms::Template, Sentdm::Models::TemplateBody::Mms::Media, Object, nil] MMS-specific content — subject, text and attachments.
      #
      #   @param multi_channel [Sentdm::Models::TemplateBody::MultiChannel::TemplatesTemplateBodyContent, Sentdm::Models::TemplateBody::MultiChannel::Template, nil] The shared body, used for every channel. One half of the choice described above.
      #
      #   @param rcs [Sentdm::Models::TemplateBody::Rcs::TemplatesTemplateBodyContent, Sentdm::Models::TemplateBody::Rcs::Template, nil] RCS-specific copy that overrides the chosen strategy for RCS only. The one true
      #
      #   @param sms [Sentdm::Models::TemplateBody::SMS::TemplatesTemplateBodyContent, Sentdm::Models::TemplateBody::SMS::Template, nil] The SMS body. It does not override multiChannel, it replaces it.
      #
      #   @param whatsapp [Sentdm::Models::TemplateBody::Whatsapp::TemplatesTemplateBodyContent, Sentdm::Models::TemplateBody::Whatsapp::Template, nil] The WhatsApp body. It does not override multiChannel, it replaces it.

      # MMS-specific content — subject, text and attachments.
      #
      # Like Rcs, an override that cannot stand on its own: a template still needs a
      # MultiChannel body or the Sms + Whatsapp pair to be deliverable at all. Without
      # this slot MMS renders the shared or SMS body, so it is only needed for
      # MMS-specific copy, a subject or attachments. When present it replaces that body
      # on MMS rather than adding to it.
      #
      # @see Sentdm::Models::TemplateBody#mms
      module Mms
        extend Sentdm::Internal::Type::Union

        variant -> { Sentdm::TemplateBody::Mms::Template }

        variant -> { Sentdm::TemplateBody::Mms::Media }

        variant Sentdm::Internal::Type::Unknown

        class Template < Sentdm::Internal::Type::BaseModel
          # @!attribute template
          #
          #   @return [String]
          required :template, String

          # @!method initialize(template:)
          #   @param template [String]
        end

        class Media < Sentdm::Internal::Type::BaseModel
          # @!attribute media
          #
          #   @return [Array<Object>]
          required :media, Sentdm::Internal::Type::ArrayOf[Sentdm::Internal::Type::Unknown]

          # @!method initialize(media:)
          #   @param media [Array<Object>]
        end

        # @!method self.variants
        #   @return [Array(Sentdm::Models::TemplateBody::Mms::Template, Sentdm::Models::TemplateBody::Mms::Media, Object)]
      end

      # The shared body, used for every channel. One half of the choice described above.
      #
      # @see Sentdm::Models::TemplateBody#multi_channel
      module MultiChannel
        extend Sentdm::Internal::Type::Union

        variant -> { Sentdm::TemplateBody::MultiChannel::TemplatesTemplateBodyContent }

        variant -> { Sentdm::TemplateBody::MultiChannel::Template }

        class TemplatesTemplateBodyContent < Sentdm::Models::TemplateBodyContent
          # @!attribute template
          #
          #   @return [String]
          required :template, String

          # @!method initialize(template:)
          #   @param template [String]
        end

        class Template < Sentdm::Internal::Type::BaseModel
          # @!attribute template
          #
          #   @return [String]
          required :template, String

          # @!method initialize(template:)
          #   @param template [String]
        end

        # @!method self.variants
        #   @return [Array(Sentdm::Models::TemplateBody::MultiChannel::TemplatesTemplateBodyContent, Sentdm::Models::TemplateBody::MultiChannel::Template)]
      end

      # RCS-specific copy that overrides the chosen strategy for RCS only. The one true
      # override: optional on top of either strategy, but it cannot be the only body
      # present. Its length cap is the higher one described on Template.
      #
      # @see Sentdm::Models::TemplateBody#rcs
      module Rcs
        extend Sentdm::Internal::Type::Union

        variant -> { Sentdm::TemplateBody::Rcs::TemplatesTemplateBodyContent }

        variant -> { Sentdm::TemplateBody::Rcs::Template }

        class TemplatesTemplateBodyContent < Sentdm::Models::TemplateBodyContent
          # @!attribute template
          #
          #   @return [String]
          required :template, String

          # @!method initialize(template:)
          #   @param template [String]
        end

        class Template < Sentdm::Internal::Type::BaseModel
          # @!attribute template
          #
          #   @return [String]
          required :template, String

          # @!method initialize(template:)
          #   @param template [String]
        end

        # @!method self.variants
        #   @return [Array(Sentdm::Models::TemplateBody::Rcs::TemplatesTemplateBodyContent, Sentdm::Models::TemplateBody::Rcs::Template)]
      end

      # The SMS body. It does not override multiChannel, it replaces it.
      #
      # @see Sentdm::Models::TemplateBody#sms
      module SMS
        extend Sentdm::Internal::Type::Union

        variant -> { Sentdm::TemplateBody::SMS::TemplatesTemplateBodyContent }

        variant -> { Sentdm::TemplateBody::SMS::Template }

        class TemplatesTemplateBodyContent < Sentdm::Models::TemplateBodyContent
          # @!attribute template
          #
          #   @return [String]
          required :template, String

          # @!method initialize(template:)
          #   @param template [String]
        end

        class Template < Sentdm::Internal::Type::BaseModel
          # @!attribute template
          #
          #   @return [String]
          required :template, String

          # @!method initialize(template:)
          #   @param template [String]
        end

        # @!method self.variants
        #   @return [Array(Sentdm::Models::TemplateBody::SMS::TemplatesTemplateBodyContent, Sentdm::Models::TemplateBody::SMS::Template)]
      end

      # The WhatsApp body. It does not override multiChannel, it replaces it.
      #
      # @see Sentdm::Models::TemplateBody#whatsapp
      module Whatsapp
        extend Sentdm::Internal::Type::Union

        variant -> { Sentdm::TemplateBody::Whatsapp::TemplatesTemplateBodyContent }

        variant -> { Sentdm::TemplateBody::Whatsapp::Template }

        class TemplatesTemplateBodyContent < Sentdm::Models::TemplateBodyContent
          # @!attribute template
          #
          #   @return [String]
          required :template, String

          # @!method initialize(template:)
          #   @param template [String]
        end

        class Template < Sentdm::Internal::Type::BaseModel
          # @!attribute template
          #
          #   @return [String]
          required :template, String

          # @!method initialize(template:)
          #   @param template [String]
        end

        # @!method self.variants
        #   @return [Array(Sentdm::Models::TemplateBody::Whatsapp::TemplatesTemplateBodyContent, Sentdm::Models::TemplateBody::Whatsapp::Template)]
      end
    end
  end
end
