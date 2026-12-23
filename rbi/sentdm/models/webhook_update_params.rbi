# typed: strong

module Sentdm
  module Models
    class WebhookUpdateParams < Sentdm::Internal::Type::BaseModel
      extend Sentdm::Internal::Type::RequestParameters::Converter
      include Sentdm::Internal::Type::RequestParameters

      OrHash = T.type_alias { T.any(Sentdm::WebhookUpdateParams, Sentdm::Internal::AnyHash) }

      sig { returns(String) }
      attr_accessor :id

      sig { returns(T.nilable(String)) }
      attr_reader :display_name

      sig { params(display_name: String).void }
      attr_writer :display_name

      sig { returns(T.nilable(String)) }
      attr_reader :endpoint_url

      sig { params(endpoint_url: String).void }
      attr_writer :endpoint_url

      # Keys must be recognized customer event parents. Values are subtype lists.
      sig { returns(T.nilable(T::Hash[Symbol, T::Array[String]])) }
      attr_accessor :event_filters

      sig { returns(T.nilable(T::Array[Sentdm::WebhookUpdateParams::EventType::OrSymbol])) }
      attr_reader :event_types

      sig { params(event_types: T::Array[Sentdm::WebhookUpdateParams::EventType::OrSymbol]).void }
      attr_writer :event_types

      # Makes this webhook inheritable by the organization's sender profiles (see
      # create), or stops it being inheritable. Omit or pass null to keep it as it is.
      # Only a version 2 webhook can be inheritable, and never an agent's.
      sig { returns(T.nilable(T::Boolean)) }
      attr_accessor :is_inheritable

      sig { returns(T.nilable(Integer)) }
      attr_reader :retry_count

      sig { params(retry_count: Integer).void }
      attr_writer :retry_count

      # Set to true to simulate this change. Validation can read live data. Rate limits
      # and replay handling still apply.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :sandbox

      sig { params(sandbox: T::Boolean).void }
      attr_writer :sandbox

      # Accepted and ignored. A version 1 webhook keeps the sender profile selection and
      # the copies it already has, and other changes to it are still copied onto them.
      # To reach sender profiles, set is_inheritable.
      sig { returns(T.nilable(T.any(Sentdm::WebhookSenderProfileConfig, T.anything))) }
      attr_accessor :sender_profile

      sig { returns(T.nilable(Integer)) }
      attr_reader :timeout_seconds

      sig { params(timeout_seconds: Integer).void }
      attr_writer :timeout_seconds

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
          display_name: String,
          endpoint_url: String,
          event_filters: T.nilable(T::Hash[Symbol, T::Array[String]]),
          event_types: T::Array[Sentdm::WebhookUpdateParams::EventType::OrSymbol],
          is_inheritable: T.nilable(T::Boolean),
          retry_count: Integer,
          sandbox: T::Boolean,
          sender_profile: T.nilable(T.any(Sentdm::WebhookSenderProfileConfig::OrHash, T.anything)),
          timeout_seconds: Integer,
          idempotency_key: String,
          x_profile_id: String,
          request_options: Sentdm::RequestOptions::OrHash
        )
          .returns(T.attached_class)
      end
      def self.new(
        id:,
        display_name: nil,
        endpoint_url: nil,
        # Keys must be recognized customer event parents. Values are subtype lists.
      event_filters: nil,
        event_types: nil,
        # Makes this webhook inheritable by the organization's sender profiles (see
      # create), or stops it being inheritable. Omit or pass null to keep it as it is.
      # Only a version 2 webhook can be inheritable, and never an agent's.
      is_inheritable: nil,
        retry_count: nil,
        # Set to true to simulate this change. Validation can read live data. Rate limits
      # and replay handling still apply.
      sandbox: nil,
        # Accepted and ignored. A version 1 webhook keeps the sender profile selection and
      # the copies it already has, and other changes to it are still copied onto them.
      # To reach sender profiles, set is_inheritable.
      sender_profile: nil,
        timeout_seconds: nil,
        idempotency_key: nil,
        x_profile_id: nil,
        request_options: {}
      ); end

      sig do
        override
          .returns(
            {
              id: String,
              display_name: String,
              endpoint_url: String,
              event_filters: T.nilable(T::Hash[Symbol, T::Array[String]]),
              event_types: T::Array[Sentdm::WebhookUpdateParams::EventType::OrSymbol],
              is_inheritable: T.nilable(T::Boolean),
              retry_count: Integer,
              sandbox: T::Boolean,
              sender_profile: T.nilable(T.any(Sentdm::WebhookSenderProfileConfig, T.anything)),
              timeout_seconds: Integer,
              idempotency_key: String,
              x_profile_id: String,
              request_options: Sentdm::RequestOptions
            }
          )
      end
      def to_hash; end

      module EventType
        extend Sentdm::Internal::Type::Enum

        TaggedSymbol = T.type_alias { T.all(Symbol, Sentdm::WebhookUpdateParams::EventType) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        AGENT = T.let(:agent, Sentdm::WebhookUpdateParams::EventType::TaggedSymbol)
        CALL = T.let(:call, Sentdm::WebhookUpdateParams::EventType::TaggedSymbol)
        CHANNEL = T.let(:channel, Sentdm::WebhookUpdateParams::EventType::TaggedSymbol)
        CONTACT = T.let(:contact, Sentdm::WebhookUpdateParams::EventType::TaggedSymbol)
        LINK = T.let(:link, Sentdm::WebhookUpdateParams::EventType::TaggedSymbol)
        MESSAGE = T.let(:message, Sentdm::WebhookUpdateParams::EventType::TaggedSymbol)
        TEMPLATES = T.let(:templates, Sentdm::WebhookUpdateParams::EventType::TaggedSymbol)

        sig { override.returns(T::Array[Sentdm::WebhookUpdateParams::EventType::TaggedSymbol]) }
        def self.values; end
      end

      # Accepted and ignored. A version 1 webhook keeps the sender profile selection and
      # the copies it already has, and other changes to it are still copied onto them.
      # To reach sender profiles, set is_inheritable.
      module SenderProfile
        extend Sentdm::Internal::Type::Union

        Variants = T.type_alias { T.nilable(T.any(Sentdm::WebhookSenderProfileConfig, T.anything)) }

        sig { override.returns(T::Array[Sentdm::WebhookUpdateParams::SenderProfile::Variants]) }
        def self.variants; end
      end
    end
  end
end
