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
      sig do
        returns(
          T.nilable(T.any(Sentdm::TemplateBody::Mms::Template, Sentdm::TemplateBody::Mms::Media, T.anything))
        )
      end
      attr_accessor :mms

      # The shared body, used for every channel. One half of the choice described above.
      sig do
        returns(
          T.nilable(
            T.any(
              Sentdm::TemplateBody::MultiChannel::TemplatesTemplateBodyContent,
              Sentdm::TemplateBody::MultiChannel::Template
            )
          )
        )
      end
      attr_accessor :multi_channel

      # RCS-specific copy that overrides the chosen strategy for RCS only. The one true
      # override: optional on top of either strategy, but it cannot be the only body
      # present. Its length cap is the higher one described on Template.
      sig do
        returns(
          T.nilable(
            T.any(Sentdm::TemplateBody::Rcs::TemplatesTemplateBodyContent, Sentdm::TemplateBody::Rcs::Template)
          )
        )
      end
      attr_accessor :rcs

      # The SMS body. It does not override multiChannel, it replaces it.
      sig do
        returns(
          T.nilable(
            T.any(Sentdm::TemplateBody::SMS::TemplatesTemplateBodyContent, Sentdm::TemplateBody::SMS::Template)
          )
        )
      end
      attr_accessor :sms

      # The WhatsApp body. It does not override multiChannel, it replaces it.
      sig do
        returns(
          T.nilable(
            T.any(
              Sentdm::TemplateBody::Whatsapp::TemplatesTemplateBodyContent,
              Sentdm::TemplateBody::Whatsapp::Template
            )
          )
        )
      end
      attr_accessor :whatsapp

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
          mms: T.nilable(
            T.any(Sentdm::TemplateBody::Mms::Template::OrHash, Sentdm::TemplateBody::Mms::Media::OrHash, T.anything)
          ),
          multi_channel: T.nilable(
            T.any(
              Sentdm::TemplateBody::MultiChannel::TemplatesTemplateBodyContent::OrHash,
              Sentdm::TemplateBody::MultiChannel::Template::OrHash
            )
          ),
          rcs: T.nilable(
            T.any(
              Sentdm::TemplateBody::Rcs::TemplatesTemplateBodyContent::OrHash,
              Sentdm::TemplateBody::Rcs::Template::OrHash
            )
          ),
          sms: T.nilable(
            T.any(
              Sentdm::TemplateBody::SMS::TemplatesTemplateBodyContent::OrHash,
              Sentdm::TemplateBody::SMS::Template::OrHash
            )
          ),
          whatsapp: T.nilable(
            T.any(
              Sentdm::TemplateBody::Whatsapp::TemplatesTemplateBodyContent::OrHash,
              Sentdm::TemplateBody::Whatsapp::Template::OrHash
            )
          )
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
              mms: T.nilable(T.any(Sentdm::TemplateBody::Mms::Template, Sentdm::TemplateBody::Mms::Media, T.anything)),
              multi_channel: T.nilable(
                T.any(
                  Sentdm::TemplateBody::MultiChannel::TemplatesTemplateBodyContent,
                  Sentdm::TemplateBody::MultiChannel::Template
                )
              ),
              rcs: T.nilable(
                T.any(Sentdm::TemplateBody::Rcs::TemplatesTemplateBodyContent, Sentdm::TemplateBody::Rcs::Template)
              ),
              sms: T.nilable(
                T.any(Sentdm::TemplateBody::SMS::TemplatesTemplateBodyContent, Sentdm::TemplateBody::SMS::Template)
              ),
              whatsapp: T.nilable(
                T.any(
                  Sentdm::TemplateBody::Whatsapp::TemplatesTemplateBodyContent,
                  Sentdm::TemplateBody::Whatsapp::Template
                )
              )
            }
          )
      end
      def to_hash; end

      # MMS-specific content — subject, text and attachments.
      #
      # Like Rcs, an override that cannot stand on its own: a template still needs a
      # MultiChannel body or the Sms + Whatsapp pair to be deliverable at all. Without
      # this slot MMS renders the shared or SMS body, so it is only needed for
      # MMS-specific copy, a subject or attachments. When present it replaces that body
      # on MMS rather than adding to it.
      module Mms
        extend Sentdm::Internal::Type::Union

        Variants =
          T.type_alias { T.nilable(T.any(Sentdm::TemplateBody::Mms::Template, Sentdm::TemplateBody::Mms::Media, T.anything)) }

        class Template < Sentdm::Internal::Type::BaseModel
          OrHash = T.type_alias { T.any(Sentdm::TemplateBody::Mms::Template, Sentdm::Internal::AnyHash) }

          sig { returns(String) }
          attr_accessor :template

          sig { params(template: String).returns(T.attached_class) }
          def self.new(template:); end

          sig { override.returns({template: String}) }
          def to_hash; end
        end

        class Media < Sentdm::Internal::Type::BaseModel
          OrHash = T.type_alias { T.any(Sentdm::TemplateBody::Mms::Media, Sentdm::Internal::AnyHash) }

          sig { returns(T::Array[T.anything]) }
          attr_accessor :media

          sig { params(media: T::Array[T.anything]).returns(T.attached_class) }
          def self.new(media:); end

          sig { override.returns({media: T::Array[T.anything]}) }
          def to_hash; end
        end

        sig { override.returns(T::Array[Sentdm::TemplateBody::Mms::Variants]) }
        def self.variants; end
      end

      # The shared body, used for every channel. One half of the choice described above.
      module MultiChannel
        extend Sentdm::Internal::Type::Union

        Variants =
          T.type_alias do
            T.nilable(
              T.any(
                Sentdm::TemplateBody::MultiChannel::TemplatesTemplateBodyContent,
                Sentdm::TemplateBody::MultiChannel::Template
              )
            )
          end

        class TemplatesTemplateBodyContent < Sentdm::Models::TemplateBodyContent
          OrHash =
            T.type_alias { T.any(Sentdm::TemplateBody::MultiChannel::TemplatesTemplateBodyContent, Sentdm::Internal::AnyHash) }

          sig { returns(String) }
          attr_accessor :template

          sig { params(template: String).returns(T.attached_class) }
          def self.new(template:); end

          sig { override.returns({template: String}) }
          def to_hash; end
        end

        class Template < Sentdm::Internal::Type::BaseModel
          OrHash = T.type_alias { T.any(Sentdm::TemplateBody::MultiChannel::Template, Sentdm::Internal::AnyHash) }

          sig { returns(String) }
          attr_accessor :template

          sig { params(template: String).returns(T.attached_class) }
          def self.new(template:); end

          sig { override.returns({template: String}) }
          def to_hash; end
        end

        sig { override.returns(T::Array[Sentdm::TemplateBody::MultiChannel::Variants]) }
        def self.variants; end
      end

      # RCS-specific copy that overrides the chosen strategy for RCS only. The one true
      # override: optional on top of either strategy, but it cannot be the only body
      # present. Its length cap is the higher one described on Template.
      module Rcs
        extend Sentdm::Internal::Type::Union

        Variants =
          T.type_alias do
            T.nilable(
              T.any(Sentdm::TemplateBody::Rcs::TemplatesTemplateBodyContent, Sentdm::TemplateBody::Rcs::Template)
            )
          end

        class TemplatesTemplateBodyContent < Sentdm::Models::TemplateBodyContent
          OrHash =
            T.type_alias { T.any(Sentdm::TemplateBody::Rcs::TemplatesTemplateBodyContent, Sentdm::Internal::AnyHash) }

          sig { returns(String) }
          attr_accessor :template

          sig { params(template: String).returns(T.attached_class) }
          def self.new(template:); end

          sig { override.returns({template: String}) }
          def to_hash; end
        end

        class Template < Sentdm::Internal::Type::BaseModel
          OrHash = T.type_alias { T.any(Sentdm::TemplateBody::Rcs::Template, Sentdm::Internal::AnyHash) }

          sig { returns(String) }
          attr_accessor :template

          sig { params(template: String).returns(T.attached_class) }
          def self.new(template:); end

          sig { override.returns({template: String}) }
          def to_hash; end
        end

        sig { override.returns(T::Array[Sentdm::TemplateBody::Rcs::Variants]) }
        def self.variants; end
      end

      # The SMS body. It does not override multiChannel, it replaces it.
      module SMS
        extend Sentdm::Internal::Type::Union

        Variants =
          T.type_alias do
            T.nilable(
              T.any(Sentdm::TemplateBody::SMS::TemplatesTemplateBodyContent, Sentdm::TemplateBody::SMS::Template)
            )
          end

        class TemplatesTemplateBodyContent < Sentdm::Models::TemplateBodyContent
          OrHash =
            T.type_alias { T.any(Sentdm::TemplateBody::SMS::TemplatesTemplateBodyContent, Sentdm::Internal::AnyHash) }

          sig { returns(String) }
          attr_accessor :template

          sig { params(template: String).returns(T.attached_class) }
          def self.new(template:); end

          sig { override.returns({template: String}) }
          def to_hash; end
        end

        class Template < Sentdm::Internal::Type::BaseModel
          OrHash = T.type_alias { T.any(Sentdm::TemplateBody::SMS::Template, Sentdm::Internal::AnyHash) }

          sig { returns(String) }
          attr_accessor :template

          sig { params(template: String).returns(T.attached_class) }
          def self.new(template:); end

          sig { override.returns({template: String}) }
          def to_hash; end
        end

        sig { override.returns(T::Array[Sentdm::TemplateBody::SMS::Variants]) }
        def self.variants; end
      end

      # The WhatsApp body. It does not override multiChannel, it replaces it.
      module Whatsapp
        extend Sentdm::Internal::Type::Union

        Variants =
          T.type_alias do
            T.nilable(
              T.any(
                Sentdm::TemplateBody::Whatsapp::TemplatesTemplateBodyContent,
                Sentdm::TemplateBody::Whatsapp::Template
              )
            )
          end

        class TemplatesTemplateBodyContent < Sentdm::Models::TemplateBodyContent
          OrHash =
            T.type_alias { T.any(Sentdm::TemplateBody::Whatsapp::TemplatesTemplateBodyContent, Sentdm::Internal::AnyHash) }

          sig { returns(String) }
          attr_accessor :template

          sig { params(template: String).returns(T.attached_class) }
          def self.new(template:); end

          sig { override.returns({template: String}) }
          def to_hash; end
        end

        class Template < Sentdm::Internal::Type::BaseModel
          OrHash = T.type_alias { T.any(Sentdm::TemplateBody::Whatsapp::Template, Sentdm::Internal::AnyHash) }

          sig { returns(String) }
          attr_accessor :template

          sig { params(template: String).returns(T.attached_class) }
          def self.new(template:); end

          sig { override.returns({template: String}) }
          def to_hash; end
        end

        sig { override.returns(T::Array[Sentdm::TemplateBody::Whatsapp::Variants]) }
        def self.variants; end
      end
    end
  end
end
