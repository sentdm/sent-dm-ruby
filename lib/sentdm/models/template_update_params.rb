# frozen_string_literal: true

module Sentdm
  module Models
    # @see Sentdm::Resources::Templates#update
    class TemplateUpdateParams < Sentdm::Internal::Type::BaseModel
      extend Sentdm::Internal::Type::RequestParameters::Converter
      include Sentdm::Internal::Type::RequestParameters

      # @!attribute id
      #
      #   @return [String]
      required :id, String

      # @!attribute category
      #   Template category: MARKETING, UTILITY, AUTHENTICATION
      #
      #   @return [Symbol, Sentdm::Models::TemplateUpdateParams::Category, nil]
      optional :category, enum: -> { Sentdm::TemplateUpdateParams::Category }, nil?: true

      # @!attribute definition
      #   Template definition including header, body, footer, and buttons
      #
      #   @return [Sentdm::Models::TemplateDefinition, Object, nil]
      optional :definition, union: -> { Sentdm::TemplateUpdateParams::Definition }, nil?: true

      # @!attribute language
      #   Template language code (e.g., en_US)
      #
      #   @return [String, nil]
      optional :language, String, nil?: true

      # @!attribute name
      #   Display name. Legacy templates reserve the sent\_ prefix, ignoring leading
      #   whitespace and case.
      #
      #   @return [String, nil]
      optional :name, String, nil?: true

      # @!attribute sandbox
      #   Set to true to simulate this change. Validation can read live data. Rate limits
      #   and replay handling still apply.
      #
      #   @return [Boolean, nil]
      optional :sandbox, Sentdm::Internal::Type::Boolean

      # @!attribute submit_for_review
      #   Whether to submit the template for review after updating (default: false)
      #
      #   @return [Boolean, nil]
      optional :submit_for_review, Sentdm::Internal::Type::Boolean

      # @!attribute idempotency_key
      #
      #   @return [String, nil]
      optional :idempotency_key, String

      # @!attribute x_profile_id
      #
      #   @return [String, nil]
      optional :x_profile_id, String

      # @!method initialize(id:, category: nil, definition: nil, language: nil, name: nil, sandbox: nil, submit_for_review: nil, idempotency_key: nil, x_profile_id: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Sentdm::Models::TemplateUpdateParams} for more details.
      #
      #   @param id [String]
      #
      #   @param category [Symbol, Sentdm::Models::TemplateUpdateParams::Category, nil] Template category: MARKETING, UTILITY, AUTHENTICATION
      #
      #   @param definition [Sentdm::Models::TemplateDefinition, Object, nil] Template definition including header, body, footer, and buttons
      #
      #   @param language [String, nil] Template language code (e.g., en_US)
      #
      #   @param name [String, nil] Display name. Legacy templates reserve the sent\_ prefix, ignoring leading
      #   whites
      #
      #   @param sandbox [Boolean] Set to true to simulate this change. Validation can read live data. Rate limits
      #
      #   @param submit_for_review [Boolean] Whether to submit the template for review after updating (default: false)
      #
      #   @param idempotency_key [String]
      #
      #   @param x_profile_id [String]
      #
      #   @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}]

      # Template category: MARKETING, UTILITY, AUTHENTICATION
      module Category
        extend Sentdm::Internal::Type::Enum

        MARKETING = :MARKETING
        UTILITY = :UTILITY
        AUTHENTICATION = :AUTHENTICATION

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # Template definition including header, body, footer, and buttons
      module Definition
        extend Sentdm::Internal::Type::Union

        # Complete definition of a message template including header, body, footer, and buttons
        variant -> { Sentdm::TemplateDefinition }

        variant Sentdm::Internal::Type::Unknown

        # @!method self.variants
        #   @return [Array(Sentdm::Models::TemplateDefinition, Object)]
      end
    end
  end
end
