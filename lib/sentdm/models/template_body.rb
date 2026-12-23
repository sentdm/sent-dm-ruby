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
      #   @return [Sentdm::Models::TemplateMmsBodyContent, nil]
      optional :mms, -> { Sentdm::TemplateMmsBodyContent }, nil?: true

      # @!attribute multi_channel
      #   The shared body, used for every channel. One half of the choice described above.
      #
      #   @return [Sentdm::Models::TemplateBody::MultiChannel, nil]
      optional :multi_channel, -> { Sentdm::TemplateBody::MultiChannel }, api_name: :multiChannel, nil?: true

      # @!attribute rcs
      #   RCS-specific copy that overrides the chosen strategy for RCS only. The one true
      #   override: optional on top of either strategy, but it cannot be the only body
      #   present. Its length cap is the higher one described on Template.
      #
      #   @return [Sentdm::Models::TemplateBody::Rcs, nil]
      optional :rcs, -> { Sentdm::TemplateBody::Rcs }, nil?: true

      # @!attribute sms
      #   The SMS body. It does not override multiChannel, it replaces it.
      #
      #   @return [Sentdm::Models::TemplateBody::SMS, nil]
      optional :sms, -> { Sentdm::TemplateBody::SMS }, nil?: true

      # @!attribute whatsapp
      #   The WhatsApp body. It does not override multiChannel, it replaces it.
      #
      #   @return [Sentdm::Models::TemplateBody::Whatsapp, nil]
      optional :whatsapp, -> { Sentdm::TemplateBody::Whatsapp }, nil?: true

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
      #   @param mms [Sentdm::Models::TemplateMmsBodyContent, nil] MMS-specific content — subject, text and attachments.
      #
      #   @param multi_channel [Sentdm::Models::TemplateBody::MultiChannel, nil] The shared body, used for every channel. One half of the choice described above.
      #
      #   @param rcs [Sentdm::Models::TemplateBody::Rcs, nil] RCS-specific copy that overrides the chosen strategy for RCS only. The one true
      #
      #   @param sms [Sentdm::Models::TemplateBody::SMS, nil] The SMS body. It does not override multiChannel, it replaces it.
      #
      #   @param whatsapp [Sentdm::Models::TemplateBody::Whatsapp, nil] The WhatsApp body. It does not override multiChannel, it replaces it.

      # @see Sentdm::Models::TemplateBody#multi_channel
      class MultiChannel < Sentdm::Models::TemplateBodyContent
        # @!attribute template
        #
        #   @return [String]
        required :template, String

        # @!method initialize(template:)
        #   The shared body, used for every channel. One half of the choice described above.
        #
        #   @param template [String]
      end

      # @see Sentdm::Models::TemplateBody#rcs
      class Rcs < Sentdm::Models::TemplateBodyContent
        # @!attribute template
        #
        #   @return [String]
        required :template, String

        # @!method initialize(template:)
        #   RCS-specific copy that overrides the chosen strategy for RCS only. The one true
        #   override: optional on top of either strategy, but it cannot be the only body
        #   present. Its length cap is the higher one described on Template.
        #
        #   @param template [String]
      end

      # @see Sentdm::Models::TemplateBody#sms
      class SMS < Sentdm::Models::TemplateBodyContent
        # @!attribute template
        #
        #   @return [String]
        required :template, String

        # @!method initialize(template:)
        #   The SMS body. It does not override multiChannel, it replaces it.
        #
        #   @param template [String]
      end

      # @see Sentdm::Models::TemplateBody#whatsapp
      class Whatsapp < Sentdm::Models::TemplateBodyContent
        # @!attribute template
        #
        #   @return [String]
        required :template, String

        # @!method initialize(template:)
        #   The WhatsApp body. It does not override multiChannel, it replaces it.
        #
        #   @param template [String]
      end
    end
  end
end
