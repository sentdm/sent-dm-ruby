# typed: strong

module Sentdm
  module Models
    class TemplateDefinition < Sentdm::Internal::Type::BaseModel
      OrHash = T.type_alias { T.any(Sentdm::TemplateDefinition, Sentdm::Internal::AnyHash) }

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
      sig { returns(Sentdm::TemplateBody) }
      attr_reader :body

      sig { params(body: Sentdm::TemplateBody::OrHash).void }
      attr_writer :body

      # Configuration specific to AUTHENTICATION category templates (optional)
      sig { returns(T.nilable(T.any(Sentdm::AuthenticationConfig, T.anything))) }
      attr_accessor :authentication_config

      # Optional list of interactive buttons (e.g., quick replies, URLs, phone numbers)
      sig do
        returns(
          T.nilable(
            T::Array[
              T.any(
                Sentdm::TemplateButton::UnionMember0,
                Sentdm::TemplateButton::UnionMember1,
                Sentdm::TemplateButton::UnionMember2,
                Sentdm::TemplateButton::UnionMember3,
                Sentdm::TemplateButton::UnionMember4,
                Sentdm::TemplateButton::UnionMember5
              )
            ]
          )
        )
      end
      attr_accessor :buttons

      # The version of the template definition format
      sig { returns(T.nilable(String)) }
      attr_accessor :definition_version

      # Optional template footer with optional variables
      sig { returns(T.nilable(T.any(Sentdm::TemplateFooter, T.anything))) }
      attr_accessor :footer

      # Optional template header with optional variables
      sig { returns(T.nilable(T.any(Sentdm::TemplateHeader, T.anything))) }
      attr_accessor :header

      # Complete definition of a message template including header, body, footer, and
      # buttons
      sig do
        params(
          body: Sentdm::TemplateBody::OrHash,
          authentication_config: T.nilable(T.any(Sentdm::AuthenticationConfig::OrHash, T.anything)),
          buttons: T.nilable(
            T::Array[
              T.any(
                Sentdm::TemplateButton::UnionMember0::OrHash,
                Sentdm::TemplateButton::UnionMember1::OrHash,
                Sentdm::TemplateButton::UnionMember2::OrHash,
                Sentdm::TemplateButton::UnionMember3::OrHash,
                Sentdm::TemplateButton::UnionMember4::OrHash,
                Sentdm::TemplateButton::UnionMember5::OrHash
              )
            ]
          ),
          definition_version: T.nilable(String),
          footer: T.nilable(T.any(Sentdm::TemplateFooter::OrHash, T.anything)),
          header: T.nilable(T.any(Sentdm::TemplateHeader::OrHash, T.anything))
        )
          .returns(T.attached_class)
      end
      def self.new(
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
      body:,
        # Configuration specific to AUTHENTICATION category templates (optional)
      authentication_config: nil,
        # Optional list of interactive buttons (e.g., quick replies, URLs, phone numbers)
      buttons: nil,
        # The version of the template definition format
      definition_version: nil,
        # Optional template footer with optional variables
      footer: nil,
        # Optional template header with optional variables
      header: nil
      ); end

      sig do
        override
          .returns(
            {
              body: Sentdm::TemplateBody,
              authentication_config: T.nilable(T.any(Sentdm::AuthenticationConfig, T.anything)),
              buttons: T.nilable(
                T::Array[
                  T.any(
                    Sentdm::TemplateButton::UnionMember0,
                    Sentdm::TemplateButton::UnionMember1,
                    Sentdm::TemplateButton::UnionMember2,
                    Sentdm::TemplateButton::UnionMember3,
                    Sentdm::TemplateButton::UnionMember4,
                    Sentdm::TemplateButton::UnionMember5
                  )
                ]
              ),
              definition_version: T.nilable(String),
              footer: T.nilable(T.any(Sentdm::TemplateFooter, T.anything)),
              header: T.nilable(T.any(Sentdm::TemplateHeader, T.anything))
            }
          )
      end
      def to_hash; end

      # Configuration specific to AUTHENTICATION category templates (optional)
      module AuthenticationConfig
        extend Sentdm::Internal::Type::Union

        Variants = T.type_alias { T.nilable(T.any(Sentdm::AuthenticationConfig, T.anything)) }

        sig { override.returns(T::Array[Sentdm::TemplateDefinition::AuthenticationConfig::Variants]) }
        def self.variants; end
      end

      # Optional template footer with optional variables
      module Footer
        extend Sentdm::Internal::Type::Union

        Variants = T.type_alias { T.nilable(T.any(Sentdm::TemplateFooter, T.anything)) }

        sig { override.returns(T::Array[Sentdm::TemplateDefinition::Footer::Variants]) }
        def self.variants; end
      end

      # Optional template header with optional variables
      module Header
        extend Sentdm::Internal::Type::Union

        Variants = T.type_alias { T.nilable(T.any(Sentdm::TemplateHeader, T.anything)) }

        sig { override.returns(T::Array[Sentdm::TemplateDefinition::Header::Variants]) }
        def self.variants; end
      end
    end
  end
end
