# typed: strong

module Sentdm
  module Models
    class TemplateBody < Sentdm::Internal::Type::BaseModel
      OrHash = T.type_alias { T.any(Sentdm::TemplateBody, Sentdm::Internal::AnyHash) }

      # MMS-specific content — subject, text and attachments.
      #
      # Like Rcs, an override that cannot stand on its own: a template still needs a
      # MultiChannel body or the Sms + Whatsapp pair to be deliverable at all. Without
      # this slot MMS renders the shared or SMS body, so it is only needed for
      # MMS-specific copy, a subject or attachments. When present it replaces that body
      # on MMS rather than adding to it.
      sig { returns(T.nilable(Sentdm::TemplateMmsBodyContent)) }
      attr_reader :mms

      sig { params(mms: T.nilable(Sentdm::TemplateMmsBodyContent::OrHash)).void }
      attr_writer :mms

      # The shared body, used for every channel. One half of the choice described above.
      sig { returns(T.nilable(Sentdm::TemplateBody::MultiChannel)) }
      attr_reader :multi_channel

      sig { params(multi_channel: T.nilable(Sentdm::TemplateBody::MultiChannel::OrHash)).void }
      attr_writer :multi_channel

      # RCS-specific copy that overrides the chosen strategy for RCS only. The one true
      # override: optional on top of either strategy, but it cannot be the only body
      # present. Its length cap is the higher one described on Template.
      sig { returns(T.nilable(Sentdm::TemplateBody::Rcs)) }
      attr_reader :rcs

      sig { params(rcs: T.nilable(Sentdm::TemplateBody::Rcs::OrHash)).void }
      attr_writer :rcs

      # The SMS body. It does not override multiChannel, it replaces it.
      sig { returns(T.nilable(Sentdm::TemplateBody::SMS)) }
      attr_reader :sms

      sig { params(sms: T.nilable(Sentdm::TemplateBody::SMS::OrHash)).void }
      attr_writer :sms

      # The WhatsApp body. It does not override multiChannel, it replaces it.
      sig { returns(T.nilable(Sentdm::TemplateBody::Whatsapp)) }
      attr_reader :whatsapp

      sig { params(whatsapp: T.nilable(Sentdm::TemplateBody::Whatsapp::OrHash)).void }
      attr_writer :whatsapp

      # Body section of a message template.
      #
      # A body picks one of two authoring strategies, and mixing them is refused
      # (TemplateDefinitionValidator.HaveValidChannelConfiguration): a shared
      # multiChannel body on its own, or an explicit sms + whatsapp pair, both present.
      #
      # multiChannel together with sms or whatsapp is rejected, and so is sms or
      # whatsapp on its own — every template is expected to be deliverable on every
      # channel. rcs is the one true override: it may accompany either strategy to vary
      # the copy, but cannot stand alone.
      sig do
        params(
          mms: T.nilable(Sentdm::TemplateMmsBodyContent::OrHash),
          multi_channel: T.nilable(Sentdm::TemplateBody::MultiChannel::OrHash),
          rcs: T.nilable(Sentdm::TemplateBody::Rcs::OrHash),
          sms: T.nilable(Sentdm::TemplateBody::SMS::OrHash),
          whatsapp: T.nilable(Sentdm::TemplateBody::Whatsapp::OrHash)
        )
          .returns(T.attached_class)
      end
      def self.new(
        # MMS-specific content — subject, text and attachments.
      #
      # Like Rcs, an override that cannot stand on its own: a template still needs a
      # MultiChannel body or the Sms + Whatsapp pair to be deliverable at all. Without
      # this slot MMS renders the shared or SMS body, so it is only needed for
      # MMS-specific copy, a subject or attachments. When present it replaces that body
      # on MMS rather than adding to it.
      mms: nil,
        # The shared body, used for every channel. One half of the choice described above.
      multi_channel: nil,
        # RCS-specific copy that overrides the chosen strategy for RCS only. The one true
      # override: optional on top of either strategy, but it cannot be the only body
      # present. Its length cap is the higher one described on Template.
      rcs: nil,
        # The SMS body. It does not override multiChannel, it replaces it.
      sms: nil,
        # The WhatsApp body. It does not override multiChannel, it replaces it.
      whatsapp: nil
      ); end

      sig do
        override
          .returns(
            {
              mms: T.nilable(Sentdm::TemplateMmsBodyContent),
              multi_channel: T.nilable(Sentdm::TemplateBody::MultiChannel),
              rcs: T.nilable(Sentdm::TemplateBody::Rcs),
              sms: T.nilable(Sentdm::TemplateBody::SMS),
              whatsapp: T.nilable(Sentdm::TemplateBody::Whatsapp)
            }
          )
      end
      def to_hash; end

      class MultiChannel < Sentdm::Models::TemplateBodyContent
        OrHash = T.type_alias { T.any(Sentdm::TemplateBody::MultiChannel, Sentdm::Internal::AnyHash) }

        sig { returns(String) }
        attr_accessor :template

        # The shared body, used for every channel. One half of the choice described above.
        sig { params(template: String).returns(T.attached_class) }
        def self.new(template:); end

        sig { override.returns({template: String}) }
        def to_hash; end
      end

      class Rcs < Sentdm::Models::TemplateBodyContent
        OrHash = T.type_alias { T.any(Sentdm::TemplateBody::Rcs, Sentdm::Internal::AnyHash) }

        sig { returns(String) }
        attr_accessor :template

        # RCS-specific copy that overrides the chosen strategy for RCS only. The one true
        # override: optional on top of either strategy, but it cannot be the only body
        # present. Its length cap is the higher one described on Template.
        sig { params(template: String).returns(T.attached_class) }
        def self.new(template:); end

        sig { override.returns({template: String}) }
        def to_hash; end
      end

      class SMS < Sentdm::Models::TemplateBodyContent
        OrHash = T.type_alias { T.any(Sentdm::TemplateBody::SMS, Sentdm::Internal::AnyHash) }

        sig { returns(String) }
        attr_accessor :template

        # The SMS body. It does not override multiChannel, it replaces it.
        sig { params(template: String).returns(T.attached_class) }
        def self.new(template:); end

        sig { override.returns({template: String}) }
        def to_hash; end
      end

      class Whatsapp < Sentdm::Models::TemplateBodyContent
        OrHash = T.type_alias { T.any(Sentdm::TemplateBody::Whatsapp, Sentdm::Internal::AnyHash) }

        sig { returns(String) }
        attr_accessor :template

        # The WhatsApp body. It does not override multiChannel, it replaces it.
        sig { params(template: String).returns(T.attached_class) }
        def self.new(template:); end

        sig { override.returns({template: String}) }
        def to_hash; end
      end
    end
  end
end
