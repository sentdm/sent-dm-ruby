# typed: strong

module Sentdm
  module Models
    class TemplateUpdateParams < Sentdm::Internal::Type::BaseModel
      extend Sentdm::Internal::Type::RequestParameters::Converter
      include Sentdm::Internal::Type::RequestParameters

      OrHash = T.type_alias { T.any(Sentdm::TemplateUpdateParams, Sentdm::Internal::AnyHash) }

      sig { returns(String) }
      attr_accessor :id

      # Template category: MARKETING, UTILITY, AUTHENTICATION
      sig { returns(T.nilable(Sentdm::TemplateUpdateParams::Category::OrSymbol)) }
      attr_accessor :category

      # Template definition including header, body, footer, and buttons
      sig { returns(T.nilable(T.any(Sentdm::TemplateDefinition, T.anything))) }
      attr_accessor :definition

      # Template language code (e.g., en_US)
      sig { returns(T.nilable(String)) }
      attr_accessor :language

      # Display name. Legacy templates reserve the sent\_ prefix, ignoring leading
      # whitespace and case.
      sig { returns(T.nilable(String)) }
      attr_accessor :name

      # Set to true to simulate this change. Validation can read live data. Rate limits
      # and replay handling still apply.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :sandbox

      sig { params(sandbox: T::Boolean).void }
      attr_writer :sandbox

      # Whether to submit the template for review after updating (default: false)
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
          id: String,
          category: T.nilable(Sentdm::TemplateUpdateParams::Category::OrSymbol),
          definition: T.nilable(T.any(Sentdm::TemplateDefinition::OrHash, T.anything)),
          language: T.nilable(String),
          name: T.nilable(String),
          sandbox: T::Boolean,
          submit_for_review: T::Boolean,
          idempotency_key: String,
          x_profile_id: String,
          request_options: Sentdm::RequestOptions::OrHash
        )
          .returns(T.attached_class)
      end
      def self.new(
        id:,
        # Template category: MARKETING, UTILITY, AUTHENTICATION
      category: nil,
        # Template definition including header, body, footer, and buttons
      definition: nil,
        # Template language code (e.g., en_US)
      language: nil,
        # Display name. Legacy templates reserve the sent\_ prefix, ignoring leading
      # whitespace and case.
      name: nil,
        # Set to true to simulate this change. Validation can read live data. Rate limits
      # and replay handling still apply.
      sandbox: nil,
        # Whether to submit the template for review after updating (default: false)
      submit_for_review: nil,
        idempotency_key: nil,
        x_profile_id: nil,
        request_options: {}
      ); end

      sig do
        override
          .returns(
            {
              id: String,
              category: T.nilable(Sentdm::TemplateUpdateParams::Category::OrSymbol),
              definition: T.nilable(T.any(Sentdm::TemplateDefinition, T.anything)),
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
      def to_hash; end

      # Template category: MARKETING, UTILITY, AUTHENTICATION
      module Category
        extend Sentdm::Internal::Type::Enum

        TaggedSymbol = T.type_alias { T.all(Symbol, Sentdm::TemplateUpdateParams::Category) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        MARKETING = T.let(:MARKETING, Sentdm::TemplateUpdateParams::Category::TaggedSymbol)
        UTILITY = T.let(:UTILITY, Sentdm::TemplateUpdateParams::Category::TaggedSymbol)
        AUTHENTICATION = T.let(:AUTHENTICATION, Sentdm::TemplateUpdateParams::Category::TaggedSymbol)

        sig { override.returns(T::Array[Sentdm::TemplateUpdateParams::Category::TaggedSymbol]) }
        def self.values; end
      end

      # Template definition including header, body, footer, and buttons
      module Definition
        extend Sentdm::Internal::Type::Union

        Variants = T.type_alias { T.nilable(T.any(Sentdm::TemplateDefinition, T.anything)) }

        sig { override.returns(T::Array[Sentdm::TemplateUpdateParams::Definition::Variants]) }
        def self.variants; end
      end
    end
  end
end
