# typed: strong

module Sentdm
  module Models
    class TemplateUpdateParams < Sentdm::Internal::Type::BaseModel
      extend Sentdm::Internal::Type::RequestParameters::Converter
      include Sentdm::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(Sentdm::TemplateUpdateParams, Sentdm::Internal::AnyHash)
        end

      sig { returns(String) }
      attr_accessor :id

      # Template category: MARKETING, UTILITY, AUTHENTICATION When nonblank, use
      # MARKETING, UTILITY or AUTHENTICATION.
      sig { returns(T.nilable(String)) }
      attr_accessor :category

      # STL documents of channels that send content of their own instead of definition,
      # by channel name (for example sms). STL templates only; a null value takes that
      # channel's own document away.
      sig { returns(T.nilable(T::Hash[Symbol, T.nilable(T.anything)])) }
      attr_accessor :channel_definitions

      # A legacy definition (header, body, footer, buttons), or an STL document (an
      # object with `stlVersion`, see stl.schema.json). An STL document is accepted on
      # an STL template only. Legacy definitions are deprecated and stop being accepted
      # on 1 March 2027; write templates as STL (an object with `stlVersion`).
      sig do
        returns(
          T.nilable(T.any(Sentdm::TemplateDefinition, Sentdm::StlDocument))
        )
      end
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
          category: T.nilable(String),
          channel_definitions:
            T.nilable(T::Hash[Symbol, T.nilable(T.anything)]),
          definition:
            T.nilable(
              T.any(
                Sentdm::TemplateDefinition::OrHash,
                Sentdm::StlDocument::OrHash
              )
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
        id:,
        # Template category: MARKETING, UTILITY, AUTHENTICATION When nonblank, use
        # MARKETING, UTILITY or AUTHENTICATION.
        category: nil,
        # STL documents of channels that send content of their own instead of definition,
        # by channel name (for example sms). STL templates only; a null value takes that
        # channel's own document away.
        channel_definitions: nil,
        # A legacy definition (header, body, footer, buttons), or an STL document (an
        # object with `stlVersion`, see stl.schema.json). An STL document is accepted on
        # an STL template only. Legacy definitions are deprecated and stop being accepted
        # on 1 March 2027; write templates as STL (an object with `stlVersion`).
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
      )
      end

      sig do
        override.returns(
          {
            id: String,
            category: T.nilable(String),
            channel_definitions:
              T.nilable(T::Hash[Symbol, T.nilable(T.anything)]),
            definition:
              T.nilable(T.any(Sentdm::TemplateDefinition, Sentdm::StlDocument)),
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

      # A legacy definition (header, body, footer, buttons), or an STL document (an
      # object with `stlVersion`, see stl.schema.json). An STL document is accepted on
      # an STL template only. Legacy definitions are deprecated and stop being accepted
      # on 1 March 2027; write templates as STL (an object with `stlVersion`).
      module Definition
        extend Sentdm::Internal::Type::Union

        Variants =
          T.type_alias do
            T.any(Sentdm::TemplateDefinition, Sentdm::StlDocument)
          end

        sig do
          override.returns(
            T::Array[Sentdm::TemplateUpdateParams::Definition::Variants]
          )
        end
        def self.variants
        end
      end
    end
  end
end
