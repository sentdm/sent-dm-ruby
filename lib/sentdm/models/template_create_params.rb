# frozen_string_literal: true

module Sentdm
  module Models
    # @see Sentdm::Resources::Templates#create
    class TemplateCreateParams < Sentdm::Internal::Type::BaseModel
      extend Sentdm::Internal::Type::RequestParameters::Converter
      include Sentdm::Internal::Type::RequestParameters

      # @!attribute auto_create_for_sp
      #   Create this template automatically on every sender profile of the organization,
      #   now and in future (default: false). Accepted only from an organization that has
      #   been enabled for it, and only at creation — it cannot be changed afterwards.
      #
      #   @return [Boolean, nil]
      optional :auto_create_for_sp, Sentdm::Internal::Type::Boolean

      # @!attribute category
      #   Template category: MARKETING, UTILITY, AUTHENTICATION (optional, auto-detected
      #   if not provided)
      #
      #   @return [Symbol, Sentdm::Models::TemplateCreateParams::Category, nil]
      optional :category, enum: -> { Sentdm::TemplateCreateParams::Category }, nil?: true

      # @!attribute creation_source
      #   Reserved after trimming, ignoring case: from-org-template,
      #   from-inherited-template, from-agent and from-mcp.
      #
      #   @return [String, nil]
      optional :creation_source, String, nil?: true

      # @!attribute definition
      #   Complete definition of a message template including header, body, footer, and
      #   buttons
      #
      #   @return [Sentdm::Models::TemplateDefinition, nil]
      optional :definition, -> { Sentdm::TemplateDefinition }

      # @!attribute language
      #   Template language code (e.g., en_US) (optional, auto-detected if not provided)
      #
      #   @return [String, nil]
      optional :language, String, nil?: true

      # @!attribute name
      #   Template display name (optional). When omitted or blank, a name is generated
      #   from the template's content. It can be changed afterwards with PUT
      #   /v3/templates/{id}.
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
      #   Whether to submit the template for review after creation (default: false)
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

      # @!method initialize(auto_create_for_sp: nil, category: nil, creation_source: nil, definition: nil, language: nil, name: nil, sandbox: nil, submit_for_review: nil, idempotency_key: nil, x_profile_id: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Sentdm::Models::TemplateCreateParams} for more details.
      #
      #   @param auto_create_for_sp [Boolean] Create this template automatically on every sender profile of the organization,
      #
      #   @param category [Symbol, Sentdm::Models::TemplateCreateParams::Category, nil] Template category: MARKETING, UTILITY, AUTHENTICATION (optional, auto-detected i
      #
      #   @param creation_source [String, nil] Reserved after trimming, ignoring case: from-org-template, from-inherited-templa
      #
      #   @param definition [Sentdm::Models::TemplateDefinition] Complete definition of a message template including header, body, footer, and bu
      #
      #   @param language [String, nil] Template language code (e.g., en_US) (optional, auto-detected if not provided)
      #
      #   @param name [String, nil] Template display name (optional). When omitted or blank, a name is generated fro
      #
      #   @param sandbox [Boolean] Set to true to simulate this change. Validation can read live data. Rate limits
      #
      #   @param submit_for_review [Boolean] Whether to submit the template for review after creation (default: false)
      #
      #   @param idempotency_key [String]
      #
      #   @param x_profile_id [String]
      #
      #   @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}]

      # Template category: MARKETING, UTILITY, AUTHENTICATION (optional, auto-detected
      # if not provided)
      module Category
        extend Sentdm::Internal::Type::Enum

        MARKETING = :MARKETING
        UTILITY = :UTILITY
        AUTHENTICATION = :AUTHENTICATION

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
