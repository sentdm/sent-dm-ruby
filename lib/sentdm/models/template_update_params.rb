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
      #   Template category: MARKETING, UTILITY, AUTHENTICATION When nonblank, use
      #   MARKETING, UTILITY or AUTHENTICATION.
      #
      #   @return [String, nil]
      optional :category, String, nil?: true

      # @!attribute channel_definitions
      #   STL documents of channels that send content of their own instead of definition,
      #   by channel name (for example sms). STL templates only; a null value takes that
      #   channel's own document away.
      #
      #   @return [Hash{Symbol=>Object, nil}, nil]
      optional :channel_definitions,
               Sentdm::Internal::Type::HashOf[Sentdm::Internal::Type::Unknown, nil?: true],
               nil?: true

      # @!attribute definition
      #   A legacy definition (header, body, footer, buttons), or an STL document (an
      #   object with `stlVersion`, see stl.schema.json). An STL document is accepted on
      #   an STL template only. Legacy definitions are deprecated and stop being accepted
      #   on 1 March 2027; write templates as STL (an object with `stlVersion`).
      #
      #   @return [Sentdm::Models::TemplateDefinition, Sentdm::Models::StlDocument, nil]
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

      # @!method initialize(id:, category: nil, channel_definitions: nil, definition: nil, language: nil, name: nil, sandbox: nil, submit_for_review: nil, idempotency_key: nil, x_profile_id: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Sentdm::Models::TemplateUpdateParams} for more details.
      #
      #   @param id [String]
      #
      #   @param category [String, nil] Template category: MARKETING, UTILITY, AUTHENTICATION When nonblank, use MARKETI
      #
      #   @param channel_definitions [Hash{Symbol=>Object, nil}, nil] STL documents of channels that send content of their own instead of definition,
      #
      #   @param definition [Sentdm::Models::TemplateDefinition, Sentdm::Models::StlDocument, nil] A legacy definition (header, body, footer, buttons), or an STL document (an obje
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

      # A legacy definition (header, body, footer, buttons), or an STL document (an
      # object with `stlVersion`, see stl.schema.json). An STL document is accepted on
      # an STL template only. Legacy definitions are deprecated and stop being accepted
      # on 1 March 2027; write templates as STL (an object with `stlVersion`).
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
