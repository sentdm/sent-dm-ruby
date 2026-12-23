# typed: strong

module Sentdm
  module Models
    class WebhookCreateParams < Sentdm::Internal::Type::BaseModel
      extend Sentdm::Internal::Type::RequestParameters::Converter
      include Sentdm::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(Sentdm::WebhookCreateParams, Sentdm::Internal::AnyHash)
        end

      # One of your Sent agents: the webhook then receives only that agent's events, its
      # agent events and the messages it sent or received, and is never inheritable:
      # is_inheritable set with it is refused. Only the account the agent runs on can
      # set it, and only on a version 2 webhook.
      sig { returns(T.nilable(String)) }
      attr_accessor :agent_id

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

      # Also delivers every sender profile's events to this webhook, at the same URL and
      # with the same signing secret, and lets each profile see the webhook and read the
      # events about itself. Off by default: the organization's own events only. Only an
      # organization's version 2 webhook can set it.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :is_inheritable

      sig { params(is_inheritable: T::Boolean).void }
      attr_writer :is_inheritable

      # Accepted and ignored: a webhook is retried on a fixed schedule.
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

      # Accepted and ignored: the delivery timeout is fixed.
      sig { returns(T.nilable(Integer)) }
      attr_reader :timeout_seconds

      sig { params(timeout_seconds: Integer).void }
      attr_writer :timeout_seconds

      # Deprecated and ignored: every webhook is version 2.
      sig { returns(T.nilable(Integer)) }
      attr_accessor :webhook_version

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
          agent_id: T.nilable(String),
          display_name: String,
          endpoint_url: String,
          event_filters: T.nilable(T::Hash[Symbol, T::Array[String]]),
          event_types: T::Array[String],
          is_inheritable: T::Boolean,
          retry_count: Integer,
          sandbox: T::Boolean,
          sender_profile: T.nilable(Sentdm::WebhookSenderProfileConfig::OrHash),
          timeout_seconds: Integer,
          webhook_version: T.nilable(Integer),
          idempotency_key: String,
          x_profile_id: String,
          request_options: Sentdm::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # One of your Sent agents: the webhook then receives only that agent's events, its
        # agent events and the messages it sent or received, and is never inheritable:
        # is_inheritable set with it is refused. Only the account the agent runs on can
        # set it, and only on a version 2 webhook.
        agent_id: nil,
        display_name: nil,
        # Supply an absolute HTTP or HTTPS URL.
        endpoint_url: nil,
        # Keys must be recognized customer event parents. Values are subtype lists.
        event_filters: nil,
        event_types: nil,
        # Also delivers every sender profile's events to this webhook, at the same URL and
        # with the same signing secret, and lets each profile see the webhook and read the
        # events about itself. Off by default: the organization's own events only. Only an
        # organization's version 2 webhook can set it.
        is_inheritable: nil,
        # Accepted and ignored: a webhook is retried on a fixed schedule.
        retry_count: nil,
        # Set to true to simulate this change. Validation can read live data. Rate limits
        # and replay handling still apply.
        sandbox: nil,
        # Request-only, accepted and ignored: the selection sender profile copies of a
        # webhook once received.
        sender_profile: nil,
        # Accepted and ignored: the delivery timeout is fixed.
        timeout_seconds: nil,
        # Deprecated and ignored: every webhook is version 2.
        webhook_version: nil,
        idempotency_key: nil,
        x_profile_id: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            agent_id: T.nilable(String),
            display_name: String,
            endpoint_url: String,
            event_filters: T.nilable(T::Hash[Symbol, T::Array[String]]),
            event_types: T::Array[String],
            is_inheritable: T::Boolean,
            retry_count: Integer,
            sandbox: T::Boolean,
            sender_profile: T.nilable(Sentdm::WebhookSenderProfileConfig),
            timeout_seconds: Integer,
            webhook_version: T.nilable(Integer),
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
