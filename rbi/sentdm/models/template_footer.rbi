# typed: strong

module Sentdm
  module Models
    class TemplateFooter < Sentdm::Internal::Type::BaseModel
      OrHash = T.type_alias { T.any(Sentdm::TemplateFooter, Sentdm::Internal::AnyHash) }

      # Nonblank literal footer text. Placeholders are rejected.
      sig { returns(String) }
      attr_accessor :template

      # The type of footer (typically "text")
      sig { returns(T.nilable(String)) }
      attr_accessor :type

      # Omit or pass an empty list. Footers do not support variables.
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

      # Footer section of a message template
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
        # Nonblank literal footer text. Placeholders are rejected.
      template:,
        # The type of footer (typically "text")
      type: nil,
        # Omit or pass an empty list. Footers do not support variables.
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
