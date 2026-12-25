# typed: strong

module Sentdm
  module Models
    class WebhookUpdateParams < Sentdm::Internal::Type::BaseModel
      extend Sentdm::Internal::Type::RequestParameters::Converter
      include Sentdm::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(Sentdm::WebhookUpdateParams, Sentdm::Internal::AnyHash)
        end

      sig { returns(String) }
      attr_accessor :id

      sig { returns(T.nilable(String)) }
      attr_reader :display_name

      sig { params(display_name: String).void }
      attr_writer :display_name

      # Supply an absolute HTTP or HTTPS URL.
      sig { returns(T.nilable(String)) }
      attr_reader :endpoint_url

      sig { params(endpoint_url: String).void }
      attr_writer :endpoint_url

      # Keys must be recognized customer event parents. Values are subtype lists.
      sig { returns(T.nilable(T::Hash[Symbol, T::Array[String]])) }
      attr_accessor :event_filters

      sig { returns(T.nilable(T::Array[String])) }
      attr_reader :event_types

      sig { params(event_types: T::Array[String]).void }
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

      # Request-only, accepted and ignored: the selection sender profile copies of a
      # webhook once received.
      sig { returns(T.nilable(Sentdm::WebhookSenderProfileConfig)) }
      attr_reader :sender_profile

      sig do
        params(
          sender_profile: T.nilable(Sentdm::WebhookSenderProfileConfig::OrHash)
        ).void
      end
      attr_writer :sender_profile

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
          event_types: T::Array[String],
          is_inheritable: T.nilable(T::Boolean),
          retry_count: Integer,
          sandbox: T::Boolean,
          sender_profile: T.nilable(Sentdm::WebhookSenderProfileConfig::OrHash),
          timeout_seconds: Integer,
          idempotency_key: String,
          x_profile_id: String,
          request_options: Sentdm::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        id:,
        display_name: nil,
        # Supply an absolute HTTP or HTTPS URL.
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
        # Request-only, accepted and ignored: the selection sender profile copies of a
        # webhook once received.
        sender_profile: nil,
        timeout_seconds: nil,
        idempotency_key: nil,
        x_profile_id: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            id: String,
            display_name: String,
            endpoint_url: String,
            event_filters: T.nilable(T::Hash[Symbol, T::Array[String]]),
            event_types: T::Array[String],
            is_inheritable: T.nilable(T::Boolean),
            retry_count: Integer,
            sandbox: T::Boolean,
            sender_profile: T.nilable(Sentdm::WebhookSenderProfileConfig),
            timeout_seconds: Integer,
            idempotency_key: String,
            x_profile_id: String,
            request_options: Sentdm::RequestOptions
          }
        )
      end
      def to_hash
      end
    end
  end
end
