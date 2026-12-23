# frozen_string_literal: true

module Sentdm
  module Models
    class TemplateBodyContent < Sentdm::Internal::Type::BaseModel
      # @!attribute template
      #   The body copy, with variables written as {{index:variable}}.
      #
      #   Up to 1,024 characters for multiChannel, sms and whatsapp, 1,600 for mms and
      #   3,072 for rcs. MMS may omit text when it supplies an attachment.
      #
      #   Meta requires every variable to carry surrounding context, so a body is refused
      #   unless it also satisfies all of the following (enforced by
      #   TemplateDefinitionValidator): At least one letter before the first variable and
      #   after the last — trailing punctuation such as "... {{1:variable}}." does not
      #   count. At least (2 × variable count) + 1 words once the placeholders are
      #   removed. No two variables adjacent with only whitespace between them. No leading
      #   or trailing newline, no more than two consecutive line breaks, and no more than
      #   four consecutive spaces.
      #
      #   Example: "Hello {{0:variable}}! Welcome to {{1:variable}}. We are glad to have
      #   you on board." — two variables, so at least five words are required, and the
      #   copy after the final variable contains letters.
      #
      #   @return [String, nil]
      optional :template, String

      # @!attribute type
      #   The type of body content. Defaults to "text" when omitted, which also fills it
      #   in when reading stored bodies saved without it; the template editor refuses to
      #   load a body with no type.
      #
      #   @return [String, nil]
      optional :type, String, nil?: true

      # @!attribute variables
      #   The variables referenced by the body copy, one entry per {{index:variable}}
      #   placeholder.
      #
      #   @return [Array<Sentdm::Models::TemplateVariable::UnionMember0, Sentdm::Models::TemplateVariable::UnionMember1, Sentdm::Models::TemplateVariable::UnionMember2>, nil]
      optional :variables, -> { Sentdm::Internal::Type::ArrayOf[union: Sentdm::TemplateVariable] }, nil?: true

      # @!method initialize(template: nil, type: nil, variables: nil)
      #   Some parameter documentations has been truncated, see
      #   {Sentdm::Models::TemplateBodyContent} for more details.
      #
      #   @param template [String] The body copy, with variables written as {{index:variable}}.
      #
      #   @param type [String, nil] The type of body content. Defaults to "text" when omitted, which also fills it i
      #
      #   @param variables [Array<Sentdm::Models::TemplateVariable::UnionMember0, Sentdm::Models::TemplateVariable::UnionMember1, Sentdm::Models::TemplateVariable::UnionMember2>, nil] The variables referenced by the body copy, one entry per {{index:variable}} plac
    end
  end
end
