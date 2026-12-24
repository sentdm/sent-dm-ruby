# typed: strong

module Sentdm
  module Models
    # SDK-style template reference: resolve by id, by slug or by name (exactly one),
    # with optional parameters.
    module TemplateRef
      extend Sentdm::Internal::Type::Union

      Variants =
        T.type_alias do
          T.any(
            Sentdm::TemplateRef::UnionMember0,
            Sentdm::TemplateRef::UnionMember1,
            Sentdm::TemplateRef::UnionMember2
          )
        end

      class UnionMember0 < Sentdm::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(Sentdm::TemplateRef::UnionMember0, Sentdm::Internal::AnyHash)
          end

        sig { returns(String) }
        attr_accessor :id

        # Template name (mutually exclusive with id and slug)
        sig { returns(T.nilable(String)) }
        attr_accessor :name

        # Values by variable name. Omit or leave blank to use a configured default.
        # Missing media slots are required only when all resolved channels are WhatsApp.
        sig { returns(T.nilable(T::Hash[Symbol, String])) }
        attr_accessor :parameters

        # Trimmed and lowercased. If nonblank, use up to 100 letters, digits and
        # underscores, starting with a letter or digit. A UUID must be supplied as id.
        sig { returns(T.nilable(String)) }
        attr_accessor :slug

        sig do
          params(
            id: String,
            name: T.nilable(String),
            parameters: T.nilable(T::Hash[Symbol, String]),
            slug: T.nilable(String)
          ).returns(T.attached_class)
        end
        def self.new(
          id:,
          # Template name (mutually exclusive with id and slug)
          name: nil,
          # Values by variable name. Omit or leave blank to use a configured default.
          # Missing media slots are required only when all resolved channels are WhatsApp.
          parameters: nil,
          # Trimmed and lowercased. If nonblank, use up to 100 letters, digits and
          # underscores, starting with a letter or digit. A UUID must be supplied as id.
          slug: nil
        )
        end

        sig do
          override.returns(
            {
              id: String,
              name: T.nilable(String),
              parameters: T.nilable(T::Hash[Symbol, String]),
              slug: T.nilable(String)
            }
          )
        end
        def to_hash
        end
      end

      class UnionMember1 < Sentdm::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(Sentdm::TemplateRef::UnionMember1, Sentdm::Internal::AnyHash)
          end

        sig { returns(String) }
        attr_accessor :slug

        # Template ID (mutually exclusive with slug and name)
        sig { returns(T.nilable(String)) }
        attr_accessor :id

        # Template name (mutually exclusive with id and slug)
        sig { returns(T.nilable(String)) }
        attr_accessor :name

        # Values by variable name. Omit or leave blank to use a configured default.
        # Missing media slots are required only when all resolved channels are WhatsApp.
        sig { returns(T.nilable(T::Hash[Symbol, String])) }
        attr_accessor :parameters

        sig do
          params(
            slug: String,
            id: T.nilable(String),
            name: T.nilable(String),
            parameters: T.nilable(T::Hash[Symbol, String])
          ).returns(T.attached_class)
        end
        def self.new(
          slug:,
          # Template ID (mutually exclusive with slug and name)
          id: nil,
          # Template name (mutually exclusive with id and slug)
          name: nil,
          # Values by variable name. Omit or leave blank to use a configured default.
          # Missing media slots are required only when all resolved channels are WhatsApp.
          parameters: nil
        )
        end

        sig do
          override.returns(
            {
              slug: String,
              id: T.nilable(String),
              name: T.nilable(String),
              parameters: T.nilable(T::Hash[Symbol, String])
            }
          )
        end
        def to_hash
        end
      end

      class UnionMember2 < Sentdm::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(Sentdm::TemplateRef::UnionMember2, Sentdm::Internal::AnyHash)
          end

        sig { returns(String) }
        attr_accessor :name

        # Template ID (mutually exclusive with slug and name)
        sig { returns(T.nilable(String)) }
        attr_accessor :id

        # Values by variable name. Omit or leave blank to use a configured default.
        # Missing media slots are required only when all resolved channels are WhatsApp.
        sig { returns(T.nilable(T::Hash[Symbol, String])) }
        attr_accessor :parameters

        # Trimmed and lowercased. If nonblank, use up to 100 letters, digits and
        # underscores, starting with a letter or digit. A UUID must be supplied as id.
        sig { returns(T.nilable(String)) }
        attr_accessor :slug

        sig do
          params(
            name: String,
            id: T.nilable(String),
            parameters: T.nilable(T::Hash[Symbol, String]),
            slug: T.nilable(String)
          ).returns(T.attached_class)
        end
        def self.new(
          name:,
          # Template ID (mutually exclusive with slug and name)
          id: nil,
          # Values by variable name. Omit or leave blank to use a configured default.
          # Missing media slots are required only when all resolved channels are WhatsApp.
          parameters: nil,
          # Trimmed and lowercased. If nonblank, use up to 100 letters, digits and
          # underscores, starting with a letter or digit. A UUID must be supplied as id.
          slug: nil
        )
        end

        sig do
          override.returns(
            {
              name: String,
              id: T.nilable(String),
              parameters: T.nilable(T::Hash[Symbol, String]),
              slug: T.nilable(String)
            }
          )
        end
        def to_hash
        end
      end

      sig { override.returns(T::Array[Sentdm::TemplateRef::Variants]) }
      def self.variants
      end
    end
  end
end
