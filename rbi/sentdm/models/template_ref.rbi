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

        # Template variable parameters for personalization, keyed by variable name.
        #
        # Every variable the template declares is required; GET /v3/templates/{id} lists
        # them. Supplying a key the template does not declare is ignored.
        #
        # Media headers. A template whose header is an image (designed in WhatsApp Manager
        # and imported into Sent) declares a reserved header_image key. Its value is a
        # publicly reachable https URL that Meta fetches at send time — Sent does not host
        # the asset, and the sample approved with the template is not reused. The key is
        # derived from the header's media type, so header_video and header_document follow
        # the same shape when those formats ship.
        #
        # "parameters": { "header_image": "https://cdn.example.com/banner.jpg", "name":
        # "John Doe" }
        sig { returns(T.nilable(T::Hash[Symbol, String])) }
        attr_accessor :parameters

        # Template slug (mutually exclusive with id and name): the stable name every
        # template on this account carries (GET /v3/templates lists them). Compared
        # case-insensitively.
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
          # Template variable parameters for personalization, keyed by variable name.
          #
          # Every variable the template declares is required; GET /v3/templates/{id} lists
          # them. Supplying a key the template does not declare is ignored.
          #
          # Media headers. A template whose header is an image (designed in WhatsApp Manager
          # and imported into Sent) declares a reserved header_image key. Its value is a
          # publicly reachable https URL that Meta fetches at send time — Sent does not host
          # the asset, and the sample approved with the template is not reused. The key is
          # derived from the header's media type, so header_video and header_document follow
          # the same shape when those formats ship.
          #
          # "parameters": { "header_image": "https://cdn.example.com/banner.jpg", "name":
          # "John Doe" }
          parameters: nil,
          # Template slug (mutually exclusive with id and name): the stable name every
          # template on this account carries (GET /v3/templates lists them). Compared
          # case-insensitively.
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

        # Template variable parameters for personalization, keyed by variable name.
        #
        # Every variable the template declares is required; GET /v3/templates/{id} lists
        # them. Supplying a key the template does not declare is ignored.
        #
        # Media headers. A template whose header is an image (designed in WhatsApp Manager
        # and imported into Sent) declares a reserved header_image key. Its value is a
        # publicly reachable https URL that Meta fetches at send time — Sent does not host
        # the asset, and the sample approved with the template is not reused. The key is
        # derived from the header's media type, so header_video and header_document follow
        # the same shape when those formats ship.
        #
        # "parameters": { "header_image": "https://cdn.example.com/banner.jpg", "name":
        # "John Doe" }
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
          # Template variable parameters for personalization, keyed by variable name.
          #
          # Every variable the template declares is required; GET /v3/templates/{id} lists
          # them. Supplying a key the template does not declare is ignored.
          #
          # Media headers. A template whose header is an image (designed in WhatsApp Manager
          # and imported into Sent) declares a reserved header_image key. Its value is a
          # publicly reachable https URL that Meta fetches at send time — Sent does not host
          # the asset, and the sample approved with the template is not reused. The key is
          # derived from the header's media type, so header_video and header_document follow
          # the same shape when those formats ship.
          #
          # "parameters": { "header_image": "https://cdn.example.com/banner.jpg", "name":
          # "John Doe" }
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

        # Template variable parameters for personalization, keyed by variable name.
        #
        # Every variable the template declares is required; GET /v3/templates/{id} lists
        # them. Supplying a key the template does not declare is ignored.
        #
        # Media headers. A template whose header is an image (designed in WhatsApp Manager
        # and imported into Sent) declares a reserved header_image key. Its value is a
        # publicly reachable https URL that Meta fetches at send time — Sent does not host
        # the asset, and the sample approved with the template is not reused. The key is
        # derived from the header's media type, so header_video and header_document follow
        # the same shape when those formats ship.
        #
        # "parameters": { "header_image": "https://cdn.example.com/banner.jpg", "name":
        # "John Doe" }
        sig { returns(T.nilable(T::Hash[Symbol, String])) }
        attr_accessor :parameters

        # Template slug (mutually exclusive with id and name): the stable name every
        # template on this account carries (GET /v3/templates lists them). Compared
        # case-insensitively.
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
          # Template variable parameters for personalization, keyed by variable name.
          #
          # Every variable the template declares is required; GET /v3/templates/{id} lists
          # them. Supplying a key the template does not declare is ignored.
          #
          # Media headers. A template whose header is an image (designed in WhatsApp Manager
          # and imported into Sent) declares a reserved header_image key. Its value is a
          # publicly reachable https URL that Meta fetches at send time — Sent does not host
          # the asset, and the sample approved with the template is not reused. The key is
          # derived from the header's media type, so header_video and header_document follow
          # the same shape when those formats ship.
          #
          # "parameters": { "header_image": "https://cdn.example.com/banner.jpg", "name":
          # "John Doe" }
          parameters: nil,
          # Template slug (mutually exclusive with id and name): the stable name every
          # template on this account carries (GET /v3/templates lists them). Compared
          # case-insensitively.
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
