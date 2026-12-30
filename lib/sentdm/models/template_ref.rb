# frozen_string_literal: true

module Sentdm
  module Models
    class TemplateRef < Sentdm::Internal::Type::BaseModel
      # @!attribute id
      #   Template ID (mutually exclusive with slug and name)
      #
      #   @return [String, nil]
      optional :id, String, nil?: true

      # @!attribute name
      #   Template name (mutually exclusive with id and slug)
      #
      #   @return [String, nil]
      optional :name, String, nil?: true

      # @!attribute parameters
      #   Values by variable name. Omit or leave blank to use a configured default.
      #   Missing media slots are required only when all resolved channels are WhatsApp.
      #   At most 100 values of up to 4,096 characters each, and 32,768 characters over
      #   all names and values. A value is inserted as it is: a placeholder written inside
      #   one is sent as text.
      #
      #   @return [Hash{Symbol=>String}, nil]
      optional :parameters, Sentdm::Internal::Type::HashOf[String], nil?: true

      # @!attribute slug
      #   Trimmed and lowercased. If nonblank, use up to 100 letters, digits and
      #   underscores, starting with a letter or digit. A UUID must be supplied as id.
      #
      #   @return [String, nil]
      optional :slug, String, nil?: true

      # @!method initialize(id: nil, name: nil, parameters: nil, slug: nil)
      #   Some parameter documentations has been truncated, see
      #   {Sentdm::Models::TemplateRef} for more details.
      #
      #   SDK-style template reference: resolve by id, by slug or by name (exactly one),
      #   with optional parameters.
      #
      #   @param id [String, nil] Template ID (mutually exclusive with slug and name)
      #
      #   @param name [String, nil] Template name (mutually exclusive with id and slug)
      #
      #   @param parameters [Hash{Symbol=>String}, nil] Values by variable name. Omit or leave blank to use a configured default. Missin
      #
      #   @param slug [String, nil] Trimmed and lowercased. If nonblank, use up to 100 letters, digits and underscor
    end
  end
end
