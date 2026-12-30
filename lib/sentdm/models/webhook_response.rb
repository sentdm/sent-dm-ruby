# frozen_string_literal: true

module Sentdm
  module Models
    # @see Sentdm::Resources::Webhooks#list
    class WebhookResponse < Sentdm::Internal::Type::BaseModel
      # @!attribute id
      #
      #   @return [String, nil]
      optional :id, String

      # @!attribute agent_id
      #   The Sent agent whose events alone this webhook receives; absent on a webhook of
      #   the whole account.
      #
      #   @return [String, nil]
      optional :agent_id, String, nil?: true

      # @!attribute consecutive_failures
      #   Always 0: a webhook's deliveries are in its events (GET
      #   /v3/webhooks/{id}/events).
      #
      #   @return [Integer, nil]
      optional :consecutive_failures, Integer

      # @!attribute created_at
      #
      #   @return [Time, nil]
      optional :created_at, Time

      # @!attribute created_by_agent_id
      #   The agent that created this webhook, or null when no agent did, which includes
      #   every webhook from before this was recorded. Read-only, and only a label: it
      #   does not limit the events the webhook receives.
      #
      #   @return [String, nil]
      optional :created_by_agent_id, String, nil?: true

      # @!attribute customer_id
      #   Customer that owns the webhook. An inherited webhook belongs to the
      #   organization, even when a sender profile reads it.
      #
      #   @return [String, nil]
      optional :customer_id, String

      # @!attribute display_name
      #
      #   @return [String, nil]
      optional :display_name, String

      # @!attribute endpoint_url
      #
      #   @return [String, nil]
      optional :endpoint_url, String

      # @!attribute event_filters
      #
      #   @return [Hash{Symbol=>Array<String>}, nil]
      optional :event_filters,
               Sentdm::Internal::Type::HashOf[Sentdm::Internal::Type::ArrayOf[String]],
               nil?: true

      # @!attribute event_types
      #
      #   @return [Array<String>, nil]
      optional :event_types, Sentdm::Internal::Type::ArrayOf[String]

      # @!attribute is_active
      #
      #   @return [Boolean, nil]
      optional :is_active, Sentdm::Internal::Type::Boolean

      # @!attribute is_inheritable
      #   Whether the webhook also receives its organization's sender profiles' events,
      #   and each profile sees it and reads the events about itself.
      #
      #   @return [Boolean, nil]
      optional :is_inheritable, Sentdm::Internal::Type::Boolean

      # @!attribute last_delivery_attempt_at
      #   Always null: a webhook's deliveries are in its events (GET
      #   /v3/webhooks/{id}/events).
      #
      #   @return [Time, nil]
      optional :last_delivery_attempt_at, Time, nil?: true

      # @!attribute last_successful_delivery_at
      #   Always null: a webhook's deliveries are in its events (GET
      #   /v3/webhooks/{id}/events).
      #
      #   @return [Time, nil]
      optional :last_successful_delivery_at, Time, nil?: true

      # @!attribute retry_count
      #
      #   @return [Integer, nil]
      optional :retry_count, Integer

      # @!attribute sender_profile
      #   @deprecated
      #
      #   Deprecated: no longer returned. The events a version 1 webhook's sender profile
      #   copies received.
      #
      #   @return [Sentdm::Models::WebhookSenderProfile, nil]
      optional :sender_profile, -> { Sentdm::WebhookSenderProfile }, nil?: true

      # @!attribute signing_secret
      #
      #   @return [String, nil]
      optional :signing_secret, String, nil?: true

      # @!attribute timeout_seconds
      #
      #   @return [Integer, nil]
      optional :timeout_seconds, Integer

      # @!attribute updated_at
      #
      #   @return [Time, nil]
      optional :updated_at, Time, nil?: true

      # @!attribute webhook_version
      #   Always 2.
      #
      #   @return [Integer, nil]
      optional :webhook_version, Integer

      # @!method initialize(id: nil, agent_id: nil, consecutive_failures: nil, created_at: nil, created_by_agent_id: nil, customer_id: nil, display_name: nil, endpoint_url: nil, event_filters: nil, event_types: nil, is_active: nil, is_inheritable: nil, last_delivery_attempt_at: nil, last_successful_delivery_at: nil, retry_count: nil, sender_profile: nil, signing_secret: nil, timeout_seconds: nil, updated_at: nil, webhook_version: nil)
      #   Some parameter documentations has been truncated, see
      #   {Sentdm::Models::WebhookResponse} for more details.
      #
      #   @param id [String]
      #
      #   @param agent_id [String, nil] The Sent agent whose events alone this webhook receives; absent on a webhook of
      #
      #   @param consecutive_failures [Integer] Always 0: a webhook's deliveries are in its events (GET /v3/webhooks/{id}/events
      #
      #   @param created_at [Time]
      #
      #   @param created_by_agent_id [String, nil] The agent that created this webhook, or null when no agent did, which includes e
      #
      #   @param customer_id [String] Customer that owns the webhook. An inherited webhook belongs to the organization
      #
      #   @param display_name [String]
      #
      #   @param endpoint_url [String]
      #
      #   @param event_filters [Hash{Symbol=>Array<String>}, nil]
      #
      #   @param event_types [Array<String>]
      #
      #   @param is_active [Boolean]
      #
      #   @param is_inheritable [Boolean] Whether the webhook also receives its organization's sender profiles' events, an
      #
      #   @param last_delivery_attempt_at [Time, nil] Always null: a webhook's deliveries are in its events (GET /v3/webhooks/{id}/eve
      #
      #   @param last_successful_delivery_at [Time, nil] Always null: a webhook's deliveries are in its events (GET /v3/webhooks/{id}/eve
      #
      #   @param retry_count [Integer]
      #
      #   @param sender_profile [Sentdm::Models::WebhookSenderProfile, nil] Deprecated: no longer returned. The events a version 1 webhook's sender profile
      #
      #   @param signing_secret [String, nil]
      #
      #   @param timeout_seconds [Integer]
      #
      #   @param updated_at [Time, nil]
      #
      #   @param webhook_version [Integer] Always 2.
    end
  end
end
