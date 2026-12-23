# frozen_string_literal: true

module Sentdm
  module Models
    # @see Sentdm::Resources::Webhooks#create
    class WebhookCreateParams < Sentdm::Internal::Type::BaseModel
      extend Sentdm::Internal::Type::RequestParameters::Converter
      include Sentdm::Internal::Type::RequestParameters

      # @!attribute agent_id
      #   One of your Sent agents: the webhook then receives only that agent's events, its
      #   agent events and the messages it sent or received, and is never inheritable:
      #   is_inheritable set with it is refused. Only the account the agent runs on can
      #   set it, and only on a version 2 webhook.
      #
      #   @return [String, nil]
      optional :agent_id, String, nil?: true

      # @!attribute display_name
      #
      #   @return [String, nil]
      optional :display_name, String

      # @!attribute endpoint_url
      #   Supply an absolute HTTP or HTTPS URL.
      #
      #   @return [String, nil]
      optional :endpoint_url, String

      # @!attribute event_filters
      #   Keys must be recognized customer event parents. Values are subtype lists.
      #
      #   @return [Hash{Symbol=>Array<String>}, nil]
      optional :event_filters,
               Sentdm::Internal::Type::HashOf[Sentdm::Internal::Type::ArrayOf[String]],
               nil?: true

      # @!attribute event_types
      #
      #   @return [Array<String>, nil]
      optional :event_types, Sentdm::Internal::Type::ArrayOf[String]

      # @!attribute is_inheritable
      #   Also delivers every sender profile's events to this webhook, at the same URL and
      #   with the same signing secret, and lets each profile see the webhook and read the
      #   events about itself. Off by default: the organization's own events only. Only an
      #   organization's version 2 webhook can set it.
      #
      #   @return [Boolean, nil]
      optional :is_inheritable, Sentdm::Internal::Type::Boolean

      # @!attribute retry_count
      #   Accepted and ignored: a webhook is retried on a fixed schedule.
      #
      #   @return [Integer, nil]
      optional :retry_count, Integer

      # @!attribute sandbox
      #   Set to true to simulate this change. Validation can read live data. Rate limits
      #   and replay handling still apply.
      #
      #   @return [Boolean, nil]
      optional :sandbox, Sentdm::Internal::Type::Boolean

      # @!attribute sender_profile
      #   Request-only, accepted and ignored: the selection sender profile copies of a
      #   webhook once received.
      #
      #   @return [Sentdm::Models::WebhookSenderProfileConfig, nil]
      optional :sender_profile, -> { Sentdm::WebhookSenderProfileConfig }, nil?: true

      # @!attribute timeout_seconds
      #   Accepted and ignored: the delivery timeout is fixed.
      #
      #   @return [Integer, nil]
      optional :timeout_seconds, Integer

      # @!attribute webhook_version
      #   @deprecated
      #
      #   Deprecated and ignored: every webhook is version 2.
      #
      #   @return [Integer, nil]
      optional :webhook_version, Integer, nil?: true

      # @!attribute idempotency_key
      #
      #   @return [String, nil]
      optional :idempotency_key, String

      # @!attribute x_profile_id
      #
      #   @return [String, nil]
      optional :x_profile_id, String

      # @!method initialize(agent_id: nil, display_name: nil, endpoint_url: nil, event_filters: nil, event_types: nil, is_inheritable: nil, retry_count: nil, sandbox: nil, sender_profile: nil, timeout_seconds: nil, webhook_version: nil, idempotency_key: nil, x_profile_id: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Sentdm::Models::WebhookCreateParams} for more details.
      #
      #   @param agent_id [String, nil] One of your Sent agents: the webhook then receives only that agent's events, its
      #
      #   @param display_name [String]
      #
      #   @param endpoint_url [String] Supply an absolute HTTP or HTTPS URL.
      #
      #   @param event_filters [Hash{Symbol=>Array<String>}, nil] Keys must be recognized customer event parents. Values are subtype lists.
      #
      #   @param event_types [Array<String>]
      #
      #   @param is_inheritable [Boolean] Also delivers every sender profile's events to this webhook, at the same URL and
      #
      #   @param retry_count [Integer] Accepted and ignored: a webhook is retried on a fixed schedule.
      #
      #   @param sandbox [Boolean] Set to true to simulate this change. Validation can read live data. Rate limits
      #
      #   @param sender_profile [Sentdm::Models::WebhookSenderProfileConfig, nil] Request-only, accepted and ignored: the selection sender profile copies of a web
      #
      #   @param timeout_seconds [Integer] Accepted and ignored: the delivery timeout is fixed.
      #
      #   @param webhook_version [Integer, nil] Deprecated and ignored: every webhook is version 2.
      #
      #   @param idempotency_key [String]
      #
      #   @param x_profile_id [String]
      #
      #   @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}]
    end
  end
end
