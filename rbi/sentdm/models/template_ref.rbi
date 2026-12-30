# typed: strong

module Sentdm
  module Models
    class TemplateRef < Sentdm::Internal::Type::BaseModel
      OrHash =
        T.type_alias { T.any(Sentdm::TemplateRef, Sentdm::Internal::AnyHash) }

      # Template ID (mutually exclusive with slug and name)
      sig { returns(T.nilable(String)) }
      attr_accessor :id

      # Template name (mutually exclusive with id and slug)
      sig { returns(T.nilable(String)) }
      attr_accessor :name

      # Values by variable name. Omit or leave blank to use a configured default.
      # Missing media slots are required only when all resolved channels are WhatsApp.
      # At most 100 values of up to 4,096 characters each, and 32,768 characters over
      # all names and values. A value is inserted as it is: a placeholder written inside
      # one is sent as text.
      sig { returns(T.nilable(T::Hash[Symbol, String])) }
      attr_accessor :parameters

      # Trimmed and lowercased. If nonblank, use up to 100 letters, digits and
      # underscores, starting with a letter or digit. A UUID must be supplied as id.
      sig { returns(T.nilable(String)) }
      attr_accessor :slug

      # SDK-style template reference: resolve by id, by slug or by name (exactly one),
      # with optional parameters.
      sig do
        params(
          id: T.nilable(String),
          name: T.nilable(String),
          parameters: T.nilable(T::Hash[Symbol, String]),
          slug: T.nilable(String)
        ).returns(T.attached_class)
      end
      def self.new(
        # Template ID (mutually exclusive with slug and name)
        id: nil,
        # Template name (mutually exclusive with id and slug)
        name: nil,
        # Values by variable name. Omit or leave blank to use a configured default.
        # Missing media slots are required only when all resolved channels are WhatsApp.
        # At most 100 values of up to 4,096 characters each, and 32,768 characters over
        # all names and values. A value is inserted as it is: a placeholder written inside
        # one is sent as text.
        parameters: nil,
        # Trimmed and lowercased. If nonblank, use up to 100 letters, digits and
        # underscores, starting with a letter or digit. A UUID must be supplied as id.
        slug: nil
      )
      end

      sig do
        override.returns(
          {
            id: T.nilable(String),
            name: T.nilable(String),
            parameters: T.nilable(T::Hash[Symbol, String]),
            slug: T.nilable(String)
          }
        )
      end
      def to_hash
      end
    end
  end
end
