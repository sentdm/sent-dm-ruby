# frozen_string_literal: true

module Sentdm
  module Models
    class TemplateDefinition < Sentdm::Internal::Type::BaseModel
      # @!attribute body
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
      #   @return [Sentdm::Models::TemplateBody]
      required :body, -> { Sentdm::TemplateBody }

      # @!attribute authentication_config
      #   Configuration specific to AUTHENTICATION category templates (optional)
      #
      #   @return [Sentdm::Models::AuthenticationConfig, Object, nil]
      optional :authentication_config,
               union: -> { Sentdm::TemplateDefinition::AuthenticationConfig },
               api_name: :authenticationConfig,
               nil?: true

      # @!attribute buttons
      #   Optional list of interactive buttons (e.g., quick replies, URLs, phone numbers)
      #
      #   @return [Array<Sentdm::Models::TemplateButton::UnionMember0, Sentdm::Models::TemplateButton::UnionMember1, Sentdm::Models::TemplateButton::UnionMember2, Sentdm::Models::TemplateButton::UnionMember3, Sentdm::Models::TemplateButton::UnionMember4, Sentdm::Models::TemplateButton::UnionMember5>, nil]
      optional :buttons, -> { Sentdm::Internal::Type::ArrayOf[union: Sentdm::TemplateButton] }, nil?: true

      # @!attribute definition_version
      #   The version of the template definition format
      #
      #   @return [String, nil]
      optional :definition_version, String, api_name: :definitionVersion, nil?: true

      # @!attribute footer
      #   Optional template footer with optional variables
      #
      #   @return [Sentdm::Models::TemplateFooter, Object, nil]
      optional :footer, union: -> { Sentdm::TemplateDefinition::Footer }, nil?: true

      # @!attribute header
      #   Optional template header with optional variables
      #
      #   @return [Sentdm::Models::TemplateHeader, Object, nil]
      optional :header, union: -> { Sentdm::TemplateDefinition::Header }, nil?: true

      # @!method initialize(body:, authentication_config: nil, buttons: nil, definition_version: nil, footer: nil, header: nil)
      #   Some parameter documentations has been truncated, see
      #   {Sentdm::Models::TemplateDefinition} for more details.
      #
      #   Complete definition of a message template including header, body, footer, and
      #   buttons
      #
      #   @param body [Sentdm::Models::TemplateBody] Body section of a message template.
      #
      #   @param authentication_config [Sentdm::Models::AuthenticationConfig, Object, nil] Configuration specific to AUTHENTICATION category templates (optional)
      #
      #   @param buttons [Array<Sentdm::Models::TemplateButton::UnionMember0, Sentdm::Models::TemplateButton::UnionMember1, Sentdm::Models::TemplateButton::UnionMember2, Sentdm::Models::TemplateButton::UnionMember3, Sentdm::Models::TemplateButton::UnionMember4, Sentdm::Models::TemplateButton::UnionMember5>, nil] Optional list of interactive buttons (e.g., quick replies, URLs, phone numbers)
      #
      #   @param definition_version [String, nil] The version of the template definition format
      #
      #   @param footer [Sentdm::Models::TemplateFooter, Object, nil] Optional template footer with optional variables
      #
      #   @param header [Sentdm::Models::TemplateHeader, Object, nil] Optional template header with optional variables

      # Configuration specific to AUTHENTICATION category templates (optional)
      #
      # @see Sentdm::Models::TemplateDefinition#authentication_config
      module AuthenticationConfig
        extend Sentdm::Internal::Type::Union

        # Configuration for AUTHENTICATION category templates
        variant -> { Sentdm::AuthenticationConfig }

        variant Sentdm::Internal::Type::Unknown

        # @!method self.variants
        #   @return [Array(Sentdm::Models::AuthenticationConfig, Object)]
      end

      # Optional template footer with optional variables
      #
      # @see Sentdm::Models::TemplateDefinition#footer
      module Footer
        extend Sentdm::Internal::Type::Union

        # Footer section of a message template
        variant -> { Sentdm::TemplateFooter }

        variant Sentdm::Internal::Type::Unknown

        # @!method self.variants
        #   @return [Array(Sentdm::Models::TemplateFooter, Object)]
      end

      # Optional template header with optional variables
      #
      # @see Sentdm::Models::TemplateDefinition#header
      module Header
        extend Sentdm::Internal::Type::Union

        # Header section of a message template
        variant -> { Sentdm::TemplateHeader }

        variant Sentdm::Internal::Type::Unknown

        # @!method self.variants
        #   @return [Array(Sentdm::Models::TemplateHeader, Object)]
      end
    end
  end
end
