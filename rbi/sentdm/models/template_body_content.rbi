# typed: strong

module Sentdm
  module Models
    class TemplateBodyContent < Sentdm::Internal::Type::BaseModel
      OrHash = T.type_alias { T.any(Sentdm::TemplateBodyContent, Sentdm::Internal::AnyHash) }

      # The body copy, with variables written as {{index:variable}}.
      #
      # Up to 1,024 characters for multiChannel, sms and whatsapp, 1,600 for mms and
      # 3,072 for rcs. MMS may omit text when it supplies an attachment.
      #
      # Meta requires every variable to carry surrounding context, so a body is refused
      # unless it also satisfies all of the following (enforced by
      # TemplateDefinitionValidator): At least one letter before the first variable and
      # after the last — trailing punctuation such as "... {{1:variable}}." does not
      # count. At least (2 × variable count) + 1 words once the placeholders are
      # removed. No two variables adjacent with only whitespace between them. No leading
      # or trailing newline, no more than two consecutive line breaks, and no more than
      # four consecutive spaces.
      #
      # Example: "Hello {{0:variable}}! Welcome to {{1:variable}}. We are glad to have
      # you on board." — two variables, so at least five words are required, and the
      # copy after the final variable contains letters.
      sig { returns(T.nilable(String)) }
      attr_reader :template

      sig { params(template: String).void }
      attr_writer :template

      # The type of body content. Defaults to "text" when omitted, which also fills it
      # in when reading stored bodies saved without it; the template editor refuses to
      # load a body with no type.
      sig { returns(T.nilable(String)) }
      attr_accessor :type

      # The variables referenced by the body copy, one entry per {{index:variable}}
      # placeholder.
      sig do
        returns(
          T.nilable(
            T::Array[
              T.any(
                Sentdm::TemplateVariable::UnionMember0,
                Sentdm::TemplateVariable::UnionMember1,
                Sentdm::TemplateVariable::UnionMember2
              )
            ]
          )
        )
      end
      attr_accessor :variables

      sig do
        params(
          template: String,
          type: T.nilable(String),
          variables: T.nilable(
            T::Array[
              T.any(
                Sentdm::TemplateVariable::UnionMember0::OrHash,
                Sentdm::TemplateVariable::UnionMember1::OrHash,
                Sentdm::TemplateVariable::UnionMember2::OrHash
              )
            ]
          )
        )
          .returns(T.attached_class)
      end
      def self.new(
        # The body copy, with variables written as {{index:variable}}.
      #
      # Up to 1,024 characters for multiChannel, sms and whatsapp, 1,600 for mms and
      # 3,072 for rcs. MMS may omit text when it supplies an attachment.
      #
      # Meta requires every variable to carry surrounding context, so a body is refused
      # unless it also satisfies all of the following (enforced by
      # TemplateDefinitionValidator): At least one letter before the first variable and
      # after the last — trailing punctuation such as "... {{1:variable}}." does not
      # count. At least (2 × variable count) + 1 words once the placeholders are
      # removed. No two variables adjacent with only whitespace between them. No leading
      # or trailing newline, no more than two consecutive line breaks, and no more than
      # four consecutive spaces.
      #
      # Example: "Hello {{0:variable}}! Welcome to {{1:variable}}. We are glad to have
      # you on board." — two variables, so at least five words are required, and the
      # copy after the final variable contains letters.
      template: nil,
        # The type of body content. Defaults to "text" when omitted, which also fills it
      # in when reading stored bodies saved without it; the template editor refuses to
      # load a body with no type.
      type: nil,
        # The variables referenced by the body copy, one entry per {{index:variable}}
      # placeholder.
      variables: nil
      ); end

      sig do
        override
          .returns(
            {
              template: String,
              type: T.nilable(String),
              variables: T.nilable(
                T::Array[
                  T.any(
                    Sentdm::TemplateVariable::UnionMember0,
                    Sentdm::TemplateVariable::UnionMember1,
                    Sentdm::TemplateVariable::UnionMember2
                  )
                ]
              )
            }
          )
      end
      def to_hash; end
    end
  end
end
