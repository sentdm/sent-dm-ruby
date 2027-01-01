# typed: strong

module Sentdm
  module Models
    class WebhookResponse < Sentdm::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Sentdm::WebhookResponse, Sentdm::Internal::AnyHash)
        end

      sig { returns(T.nilable(String)) }
      attr_reader :id

      sig { params(id: String).void }
      attr_writer :id

      # The Sent agent whose events alone this webhook receives; absent on a webhook of
      # the whole account.
      sig { returns(T.nilable(String)) }
      attr_accessor :agent_id

      # Always 0: a webhook's deliveries are in its events (GET
      # /v3/webhooks/{id}/events).
      sig { returns(T.nilable(Integer)) }
      attr_reader :consecutive_failures

      sig { params(consecutive_failures: Integer).void }
      attr_writer :consecutive_failures

      sig { returns(T.nilable(Time)) }
      attr_reader :created_at

      sig { params(created_at: Time).void }
      attr_writer :created_at

      # The agent that created this webhook, or null when no agent did, which includes
      # every webhook from before this was recorded. Read-only, and only a label: it
      # does not limit the events the webhook receives.
      sig { returns(T.nilable(String)) }
      attr_accessor :created_by_agent_id

      # Customer that owns the webhook. An inherited webhook belongs to the
      # organization, even when a sender profile reads it.
      sig { returns(T.nilable(String)) }
      attr_reader :customer_id

      sig { params(customer_id: String).void }
      attr_writer :customer_id

      sig { returns(T.nilable(String)) }
      attr_reader :display_name

      sig { params(display_name: String).void }
      attr_writer :display_name

      sig { returns(T.nilable(String)) }
      attr_reader :endpoint_url

      sig { params(endpoint_url: String).void }
      attr_writer :endpoint_url

      sig { returns(T.nilable(T::Hash[Symbol, T::Array[String]])) }
      attr_accessor :event_filters

      sig { returns(T.nilable(T::Array[String])) }
      attr_reader :event_types

      sig { params(event_types: T::Array[String]).void }
      attr_writer :event_types

      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :is_active

      sig { params(is_active: T::Boolean).void }
      attr_writer :is_active

      # Whether the webhook also receives its organization's sender profiles' events,
      # and each profile sees it and reads the events about itself.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :is_inheritable

      sig { params(is_inheritable: T::Boolean).void }
      attr_writer :is_inheritable

      # Always null: a webhook's deliveries are in its events (GET
      # /v3/webhooks/{id}/events).
      sig { returns(T.nilable(Time)) }
      attr_accessor :last_delivery_attempt_at

      # Always null: a webhook's deliveries are in its events (GET
      # /v3/webhooks/{id}/events).
      sig { returns(T.nilable(Time)) }
      attr_accessor :last_successful_delivery_at

      sig { returns(T.nilable(Integer)) }
      attr_reader :retry_count

      sig { params(retry_count: Integer).void }
      attr_writer :retry_count

      # Deprecated: no longer returned. The events a version 1 webhook's sender profile
      # copies received.
      sig { returns(T.nilable(Sentdm::WebhookSenderProfile)) }
      attr_reader :sender_profile

      sig do
        params(
          sender_profile: T.nilable(Sentdm::WebhookSenderProfile::OrHash)
        ).void
      end
      attr_writer :sender_profile

      sig { returns(T.nilable(String)) }
      attr_accessor :signing_secret

      sig { returns(T.nilable(Integer)) }
      attr_reader :timeout_seconds

      sig { params(timeout_seconds: Integer).void }
      attr_writer :timeout_seconds

      sig { returns(T.nilable(Time)) }
      attr_accessor :updated_at

      # Always 2.
      sig { returns(T.nilable(Integer)) }
      attr_reader :webhook_version

      sig { params(webhook_version: Integer).void }
      attr_writer :webhook_version

      sig do
        params(
          id: String,
          agent_id: T.nilable(String),
          consecutive_failures: Integer,
          created_at: Time,
          created_by_agent_id: T.nilable(String),
          customer_id: String,
          display_name: String,
          endpoint_url: String,
          event_filters: T.nilable(T::Hash[Symbol, T::Array[String]]),
          event_types: T::Array[String],
          is_active: T::Boolean,
          is_inheritable: T::Boolean,
          last_delivery_attempt_at: T.nilable(Time),
          last_successful_delivery_at: T.nilable(Time),
          retry_count: Integer,
          sender_profile: T.nilable(Sentdm::WebhookSenderProfile::OrHash),
          signing_secret: T.nilable(String),
          timeout_seconds: Integer,
          updated_at: T.nilable(Time),
          webhook_version: Integer
        ).returns(T.attached_class)
      end
      def self.new(
        id: nil,
        # The Sent agent whose events alone this webhook receives; absent on a webhook of
        # the whole account.
        agent_id: nil,
        # Always 0: a webhook's deliveries are in its events (GET
        # /v3/webhooks/{id}/events).
        consecutive_failures: nil,
        created_at: nil,
        # The agent that created this webhook, or null when no agent did, which includes
        # every webhook from before this was recorded. Read-only, and only a label: it
        # does not limit the events the webhook receives.
        created_by_agent_id: nil,
        # Customer that owns the webhook. An inherited webhook belongs to the
        # organization, even when a sender profile reads it.
        customer_id: nil,
        display_name: nil,
        endpoint_url: nil,
        event_filters: nil,
        event_types: nil,
        is_active: nil,
        # Whether the webhook also receives its organization's sender profiles' events,
        # and each profile sees it and reads the events about itself.
        is_inheritable: nil,
        # Always null: a webhook's deliveries are in its events (GET
        # /v3/webhooks/{id}/events).
        last_delivery_attempt_at: nil,
        # Always null: a webhook's deliveries are in its events (GET
        # /v3/webhooks/{id}/events).
        last_successful_delivery_at: nil,
        retry_count: nil,
        # Deprecated: no longer returned. The events a version 1 webhook's sender profile
        # copies received.
        sender_profile: nil,
        signing_secret: nil,
        timeout_seconds: nil,
        updated_at: nil,
        # Always 2.
        webhook_version: nil
      )
      end

      sig do
        override.returns(
          {
            id: String,
            agent_id: T.nilable(String),
            consecutive_failures: Integer,
            created_at: Time,
            created_by_agent_id: T.nilable(String),
            customer_id: String,
            display_name: String,
            endpoint_url: String,
            event_filters: T.nilable(T::Hash[Symbol, T::Array[String]]),
            event_types: T::Array[String],
            is_active: T::Boolean,
            is_inheritable: T::Boolean,
            last_delivery_attempt_at: T.nilable(Time),
            last_successful_delivery_at: T.nilable(Time),
            retry_count: Integer,
            sender_profile: T.nilable(Sentdm::WebhookSenderProfile),
            signing_secret: T.nilable(String),
            timeout_seconds: Integer,
            updated_at: T.nilable(Time),
            webhook_version: Integer
          }
        )
      end
      def to_hash
      end
    end
  end
end
