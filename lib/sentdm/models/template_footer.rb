# frozen_string_literal: true

module Sentdm
  module Models
    class TemplateFooter < Sentdm::Internal::Type::BaseModel
      # @!attribute template
      #   Nonblank literal footer text. Placeholders are rejected.
      #
      #   @return [String]
      required :template, String

      # @!attribute type
      #   The type of footer (typically "text")
      #
      #   @return [String, nil]
      optional :type, String, nil?: true

      # @!attribute variables
      #   Omit or pass an empty list. Footers do not support variables.
      #
      #   @return [Array<Sentdm::Models::TemplateVariable::UnionMember0, Sentdm::Models::TemplateVariable::UnionMember1, Sentdm::Models::TemplateVariable::UnionMember2>, nil]
      optional :variables, -> { Sentdm::Internal::Type::ArrayOf[union: Sentdm::TemplateVariable] }, nil?: true

      # @!method initialize(template:, type: nil, variables: nil)
      #   Footer section of a message template
      #
      #   @param template [String] Nonblank literal footer text. Placeholders are rejected.
      #
      #   @param type [String, nil] The type of footer (typically "text")
      #
      #   @param variables [Array<Sentdm::Models::TemplateVariable::UnionMember0, Sentdm::Models::TemplateVariable::UnionMember1, Sentdm::Models::TemplateVariable::UnionMember2>, nil] Omit or pass an empty list. Footers do not support variables.
    end
  end
end
