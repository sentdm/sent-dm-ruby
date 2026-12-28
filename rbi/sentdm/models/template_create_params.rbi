# typed: strong

module Sentdm
  module Models
    class TemplateCreateParams < Sentdm::Internal::Type::BaseModel
      extend Sentdm::Internal::Type::RequestParameters::Converter
      include Sentdm::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(Sentdm::TemplateCreateParams, Sentdm::Internal::AnyHash)
        end

      # Create this template automatically on every sender profile of the organization,
      # now and in future (default: false). Accepted only from an organization that has
      # been enabled for it, and only at creation — it cannot be changed afterwards.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :auto_create_for_sp

      sig { params(auto_create_for_sp: T::Boolean).void }
      attr_writer :auto_create_for_sp

      # Template category: MARKETING, UTILITY, AUTHENTICATION (optional, auto-detected
      # if not provided) When nonblank, use MARKETING, UTILITY or AUTHENTICATION.
      sig { returns(T.nilable(String)) }
      attr_accessor :category

      # STL documents of channels that send content of their own instead of definition,
      # by channel name (for example sms). Only with an STL definition; a null value
      # gives that channel nothing of its own.
      sig { returns(T.nilable(T::Hash[Symbol, T.nilable(T.anything)])) }
      attr_accessor :channel_definitions

      # Reserved after trimming, ignoring case: from-org-template,
      # from-inherited-template, from-agent and from-mcp.
      sig { returns(T.nilable(String)) }
      attr_accessor :creation_source

      # A legacy definition, or an STL document (an object with `stlVersion`, see
      # stl.schema.json). Legacy definitions are deprecated and stop being accepted on 1
      # March 2027; write templates as STL (an object with `stlVersion`).
      sig do
        returns(
          T.nilable(T.any(Sentdm::TemplateDefinition, Sentdm::StlDocument))
        )
      end
      attr_reader :definition

      sig do
        params(
          definition:
            T.any(
              Sentdm::TemplateDefinition::OrHash,
              Sentdm::StlDocument::OrHash
            )
        ).void
      end
      attr_writer :definition

      # Template language code (e.g., en_US) (optional, auto-detected if not provided)
      sig { returns(T.nilable(String)) }
      attr_accessor :language

      # Template display name (optional). When omitted or blank, a name is generated
      # from the template's content. It can be changed afterwards with PUT
      # /v3/templates/{id}. Up to 255 characters after trimming.
      sig { returns(T.nilable(String)) }
      attr_accessor :name

      # Set to true to simulate this change. Validation can read live data. Rate limits
      # and replay handling still apply.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :sandbox

      sig { params(sandbox: T::Boolean).void }
      attr_writer :sandbox

      # Whether to submit the template for review after creation (default: false)
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :submit_for_review

      sig { params(submit_for_review: T::Boolean).void }
      attr_writer :submit_for_review

      sig { returns(T.nilable(String)) }
      attr_reader :idempotency_key

      sig { params(idempotency_key: String).void }
      attr_writer :idempotency_key

      sig { returns(T.nilable(String)) }
      attr_reader :x_profile_id

      sig { params(x_profile_id: String).void }
      attr_writer :x_profile_id

      sig do
        params(
          auto_create_for_sp: T::Boolean,
          category: T.nilable(String),
          channel_definitions:
            T.nilable(T::Hash[Symbol, T.nilable(T.anything)]),
          creation_source: T.nilable(String),
          definition:
            T.any(
              Sentdm::TemplateDefinition::OrHash,
              Sentdm::StlDocument::OrHash
            ),
          language: T.nilable(String),
          name: T.nilable(String),
          sandbox: T::Boolean,
          submit_for_review: T::Boolean,
          idempotency_key: String,
          x_profile_id: String,
          request_options: Sentdm::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # Create this template automatically on every sender profile of the organization,
        # now and in future (default: false). Accepted only from an organization that has
        # been enabled for it, and only at creation — it cannot be changed afterwards.
        auto_create_for_sp: nil,
        # Template category: MARKETING, UTILITY, AUTHENTICATION (optional, auto-detected
        # if not provided) When nonblank, use MARKETING, UTILITY or AUTHENTICATION.
        category: nil,
        # STL documents of channels that send content of their own instead of definition,
        # by channel name (for example sms). Only with an STL definition; a null value
        # gives that channel nothing of its own.
        channel_definitions: nil,
        # Reserved after trimming, ignoring case: from-org-template,
        # from-inherited-template, from-agent and from-mcp.
        creation_source: nil,
        # A legacy definition, or an STL document (an object with `stlVersion`, see
        # stl.schema.json). Legacy definitions are deprecated and stop being accepted on 1
        # March 2027; write templates as STL (an object with `stlVersion`).
        definition: nil,
        # Template language code (e.g., en_US) (optional, auto-detected if not provided)
        language: nil,
        # Template display name (optional). When omitted or blank, a name is generated
        # from the template's content. It can be changed afterwards with PUT
        # /v3/templates/{id}. Up to 255 characters after trimming.
        name: nil,
        # Set to true to simulate this change. Validation can read live data. Rate limits
        # and replay handling still apply.
        sandbox: nil,
        # Whether to submit the template for review after creation (default: false)
        submit_for_review: nil,
        idempotency_key: nil,
        x_profile_id: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            auto_create_for_sp: T::Boolean,
            category: T.nilable(String),
            channel_definitions:
              T.nilable(T::Hash[Symbol, T.nilable(T.anything)]),
            creation_source: T.nilable(String),
            definition: T.any(Sentdm::TemplateDefinition, Sentdm::StlDocument),
            language: T.nilable(String),
            name: T.nilable(String),
            sandbox: T::Boolean,
            submit_for_review: T::Boolean,
            idempotency_key: String,
            x_profile_id: String,
            request_options: Sentdm::RequestOptions
          }
        )
      end
      def to_hash
      end

      # A legacy definition, or an STL document (an object with `stlVersion`, see
      # stl.schema.json). Legacy definitions are deprecated and stop being accepted on 1
      # March 2027; write templates as STL (an object with `stlVersion`).
      module Definition
        extend Sentdm::Internal::Type::Union

        Variants =
          T.type_alias do
            T.any(Sentdm::TemplateDefinition, Sentdm::StlDocument)
          end

        sig do
          override.returns(
            T::Array[Sentdm::TemplateCreateParams::Definition::Variants]
          )
        end
        def self.variants
        end
      end
    end
  end
end
