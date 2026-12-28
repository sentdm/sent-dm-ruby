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
      #   if not provided) When nonblank, use MARKETING, UTILITY or AUTHENTICATION.
      #
      #   @return [String, nil]
      optional :category, String, nil?: true

      # @!attribute channel_definitions
      #   STL documents of channels that send content of their own instead of definition,
      #   by channel name (for example sms). Only with an STL definition; a null value
      #   gives that channel nothing of its own.
      #
      #   @return [Hash{Symbol=>Object, nil}, nil]
      optional :channel_definitions,
               Sentdm::Internal::Type::HashOf[Sentdm::Internal::Type::Unknown, nil?: true],
               nil?: true

      # @!attribute creation_source
      #   Reserved after trimming, ignoring case: from-org-template,
      #   from-inherited-template, from-agent and from-mcp.
      #
      #   @return [String, nil]
      optional :creation_source, String, nil?: true

      # @!attribute definition
      #   A legacy definition, or an STL document (an object with `stlVersion`, see
      #   stl.schema.json). Legacy definitions are deprecated and stop being accepted on 1
      #   March 2027; write templates as STL (an object with `stlVersion`).
      #
      #   @return [Sentdm::Models::TemplateDefinition, Sentdm::Models::StlDocument, nil]
      optional :definition, union: -> { Sentdm::TemplateCreateParams::Definition }

      # @!attribute language
      #   Template language code (e.g., en_US) (optional, auto-detected if not provided)
      #
      #   @return [String, nil]
      optional :language, String, nil?: true

      # @!attribute name
      #   Template display name (optional). When omitted or blank, a name is generated
      #   from the template's content. It can be changed afterwards with PUT
      #   /v3/templates/{id}. Up to 255 characters after trimming.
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

      # @!method initialize(auto_create_for_sp: nil, category: nil, channel_definitions: nil, creation_source: nil, definition: nil, language: nil, name: nil, sandbox: nil, submit_for_review: nil, idempotency_key: nil, x_profile_id: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Sentdm::Models::TemplateCreateParams} for more details.
      #
      #   @param auto_create_for_sp [Boolean] Create this template automatically on every sender profile of the organization,
      #
      #   @param category [String, nil] Template category: MARKETING, UTILITY, AUTHENTICATION (optional, auto-detected i
      #
      #   @param channel_definitions [Hash{Symbol=>Object, nil}, nil] STL documents of channels that send content of their own instead of definition,
      #
      #   @param creation_source [String, nil] Reserved after trimming, ignoring case: from-org-template, from-inherited-templa
      #
      #   @param definition [Sentdm::Models::TemplateDefinition, Sentdm::Models::StlDocument] A legacy definition, or an STL document (an object with `stlVersion`, see stl.sc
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

      # A legacy definition, or an STL document (an object with `stlVersion`, see
      # stl.schema.json). Legacy definitions are deprecated and stop being accepted on 1
      # March 2027; write templates as STL (an object with `stlVersion`).
      module Definition
        extend Sentdm::Internal::Type::Union

        # Complete definition of a message template including header, body, footer, and buttons (the legacy definition).
        # Legacy definitions are deprecated and stop being accepted on 1 March 2027; write templates as STL (an object with `stlVersion`).
        variant -> { Sentdm::TemplateDefinition }

        # One message written in STL. Shared properties work on every channel that has the feature; x_<channel> blocks hold features only one channel has. Channel limits live in the descriptions, not in the shared properties, because they differ per channel. Extension blocks do encode their channel's limits.
        variant -> { Sentdm::StlDocument }

        # @!method self.variants
        #   @return [Array(Sentdm::Models::TemplateDefinition, Sentdm::Models::StlDocument)]
      end
    end
  end
end
