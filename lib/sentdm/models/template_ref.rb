# frozen_string_literal: true

module Sentdm
  module Models
    # SDK-style template reference: resolve by id, by slug or by name (exactly one),
    # with optional parameters.
    module TemplateRef
      extend Sentdm::Internal::Type::Union

      variant -> { Sentdm::TemplateRef::UnionMember0 }

      variant -> { Sentdm::TemplateRef::UnionMember1 }

      variant -> { Sentdm::TemplateRef::UnionMember2 }

      class UnionMember0 < Sentdm::Internal::Type::BaseModel
        # @!attribute id
        #
        #   @return [String]
        required :id, String

        # @!attribute name
        #   Template name (mutually exclusive with id and slug)
        #
        #   @return [String, nil]
        optional :name, String, nil?: true

        # @!attribute parameters
        #   Values by variable name. Omit or leave blank to use a configured default.
        #   Missing media slots are required only when all resolved channels are WhatsApp.
        #
        #   @return [Hash{Symbol=>String}, nil]
        optional :parameters, Sentdm::Internal::Type::HashOf[String], nil?: true

        # @!attribute slug
        #   Trimmed and lowercased. If nonblank, use up to 100 letters, digits and
        #   underscores, starting with a letter or digit. A UUID must be supplied as id.
        #
        #   @return [String, nil]
        optional :slug, String, nil?: true

        # @!method initialize(id:, name: nil, parameters: nil, slug: nil)
        #   Some parameter documentations has been truncated, see
        #   {Sentdm::Models::TemplateRef::UnionMember0} for more details.
        #
        #   @param id [String]
        #
        #   @param name [String, nil] Template name (mutually exclusive with id and slug)
        #
        #   @param parameters [Hash{Symbol=>String}, nil] Values by variable name. Omit or leave blank to use a configured default. Missin
        #
        #   @param slug [String, nil] Trimmed and lowercased. If nonblank, use up to 100 letters, digits and underscor
      end

      class UnionMember1 < Sentdm::Internal::Type::BaseModel
        # @!attribute slug
        #
        #   @return [String]
        required :slug, String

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
        #
        #   @return [Hash{Symbol=>String}, nil]
        optional :parameters, Sentdm::Internal::Type::HashOf[String], nil?: true

        # @!method initialize(slug:, id: nil, name: nil, parameters: nil)
        #   Some parameter documentations has been truncated, see
        #   {Sentdm::Models::TemplateRef::UnionMember1} for more details.
        #
        #   @param slug [String]
        #
        #   @param id [String, nil] Template ID (mutually exclusive with slug and name)
        #
        #   @param name [String, nil] Template name (mutually exclusive with id and slug)
        #
        #   @param parameters [Hash{Symbol=>String}, nil] Values by variable name. Omit or leave blank to use a configured default. Missin
      end

      class UnionMember2 < Sentdm::Internal::Type::BaseModel
        # @!attribute name
        #
        #   @return [String]
        required :name, String

        # @!attribute id
        #   Template ID (mutually exclusive with slug and name)
        #
        #   @return [String, nil]
        optional :id, String, nil?: true

        # @!attribute parameters
        #   Values by variable name. Omit or leave blank to use a configured default.
        #   Missing media slots are required only when all resolved channels are WhatsApp.
        #
        #   @return [Hash{Symbol=>String}, nil]
        optional :parameters, Sentdm::Internal::Type::HashOf[String], nil?: true

        # @!attribute slug
        #   Trimmed and lowercased. If nonblank, use up to 100 letters, digits and
        #   underscores, starting with a letter or digit. A UUID must be supplied as id.
        #
        #   @return [String, nil]
        optional :slug, String, nil?: true

        # @!method initialize(name:, id: nil, parameters: nil, slug: nil)
        #   Some parameter documentations has been truncated, see
        #   {Sentdm::Models::TemplateRef::UnionMember2} for more details.
        #
        #   @param name [String]
        #
        #   @param id [String, nil] Template ID (mutually exclusive with slug and name)
        #
        #   @param parameters [Hash{Symbol=>String}, nil] Values by variable name. Omit or leave blank to use a configured default. Missin
        #
        #   @param slug [String, nil] Trimmed and lowercased. If nonblank, use up to 100 letters, digits and underscor
      end

      # @!method self.variants
      #   @return [Array(Sentdm::Models::TemplateRef::UnionMember0, Sentdm::Models::TemplateRef::UnionMember1, Sentdm::Models::TemplateRef::UnionMember2)]
    end
  end
end
