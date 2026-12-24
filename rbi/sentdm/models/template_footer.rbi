# typed: strong

module Sentdm
  module Models
    class TemplateFooter < Sentdm::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Sentdm::TemplateFooter, Sentdm::Internal::AnyHash)
        end

      # Nonblank literal footer text. Placeholders are rejected.
      sig { returns(String) }
      attr_accessor :template

      # The type of footer (typically "text")
      sig { returns(T.nilable(String)) }
      attr_accessor :type

      # Footer text cannot contain variables. Omit this list or leave it empty.
      sig { returns(T.nilable(T::Array[Sentdm::TemplateVariable])) }
      attr_accessor :variables

      # Footer section of a message template
      sig do
        params(
          template: String,
          type: T.nilable(String),
          variables: T.nilable(T::Array[Sentdm::TemplateVariable::OrHash])
        ).returns(T.attached_class)
      end
      def self.new(
        # Nonblank literal footer text. Placeholders are rejected.
        template:,
        # The type of footer (typically "text")
        type: nil,
        # Footer text cannot contain variables. Omit this list or leave it empty.
        variables: nil
      )
      end

      sig do
        override.returns(
          {
            template: String,
            type: T.nilable(String),
            variables: T.nilable(T::Array[Sentdm::TemplateVariable])
          }
        )
      end
      def to_hash
      end
    end
  end
end
