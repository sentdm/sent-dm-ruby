# frozen_string_literal: true

module Sentdm
  module Resources
    # Delivery reports and inbound messages, pushed to you.
    #
    # Subscribe an endpoint to the event types you care about —
    # `GET /v3/webhooks/event-types` lists them — and we POST each one as it happens,
    # retrying on failure. Polling `GET /v3/messages/{id}` works and does not scale.
    #
    # **Verify the signature.** Every delivery is signed with your endpoint's secret;
    # an unverified endpoint is one anybody can post to. `rotate-secret` replaces it,
    # `test` sends a specimen event, and `GET /v3/webhooks/{id}/events` shows what we
    # tried to deliver and what your endpoint answered — which is the first place to
    # look when something appears to be missing.
    class Webhooks
      # Some parameter documentations has been truncated, see
      # {Sentdm::Models::WebhookCreateParams} for more details.
      #
      # Creates a new webhook endpoint for the authenticated customer. Deliveries are
      # signed with the webhook-id, webhook-timestamp and webhook-signature headers and
      # retried on a fixed schedule. sender_profile, retry_count and timeout_seconds are
      # accepted and ignored; an organization's webhook reaches its sender profiles
      # through is_inheritable.
      #
      # @overload create(agent_id: nil, display_name: nil, endpoint_url: nil, event_filters: nil, event_types: nil, is_inheritable: nil, retry_count: nil, sandbox: nil, sender_profile: nil, timeout_seconds: nil, webhook_version: nil, idempotency_key: nil, x_profile_id: nil, request_options: {})
      #
      # @param agent_id [String, nil] Body param: One of your Sent agents: the webhook then receives only that agent's
      #
      # @param display_name [String] Body param
      #
      # @param endpoint_url [String] Body param: Supply an absolute HTTP or HTTPS URL.
      #
      # @param event_filters [Hash{Symbol=>Array<String>}, nil] Body param: Keys must be recognized customer event parents. Values are subtype l
      #
      # @param event_types [Array<String>] Body param
      #
      # @param is_inheritable [Boolean] Body param: Also delivers every sender profile's events to this webhook, at the
      #
      # @param retry_count [Integer] Body param: Accepted and ignored: a webhook is retried on a fixed schedule.
      #
      # @param sandbox [Boolean] Body param: Set to true to simulate this change. Validation can read live data.
      #
      # @param sender_profile [Sentdm::Models::WebhookSenderProfileConfig, nil] Body param: Request-only, accepted and ignored: the selection sender profile cop
      #
      # @param timeout_seconds [Integer] Body param: Accepted and ignored: the delivery timeout is fixed.
      #
      # @param webhook_version [Integer, nil] Body param: Deprecated and ignored: every webhook is version 2.
      #
      # @param idempotency_key [String] Header param: Use a fresh key per operation. Use 1–255 letters, decimal digits,
      #
      # @param x_profile_id [String] Header param: An organization can select one of its profiles. The caller's own U
      #
      # @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Sentdm::Models::APIResponseWebhook]
      #
      # @see Sentdm::Models::WebhookCreateParams
      def create(params = {})
        parsed, options = Sentdm::WebhookCreateParams.dump_request(params)
        header_params = {idempotency_key: "idempotency-key", x_profile_id: "x-profile-id"}
        @client.request(
          method: :post,
          path: "v3/webhooks",
          headers: parsed.slice(*header_params.keys).transform_keys(header_params),
          body: parsed.except(*header_params.keys),
          model: Sentdm::APIResponseWebhook,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Sentdm::Models::WebhookRetrieveParams} for more details.
      #
      # Retrieves a single webhook by ID for the authenticated customer.
      #
      # @overload retrieve(id, x_profile_id: nil, request_options: {})
      #
      # @param id [String]
      #
      # @param x_profile_id [String] An organization can select one of its profiles. The caller's own UUID leaves sco
      #
      # @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Sentdm::Models::APIResponseWebhook]
      #
      # @see Sentdm::Models::WebhookRetrieveParams
      def retrieve(id, params = {})
        parsed, options = Sentdm::WebhookRetrieveParams.dump_request(params)
        @client.request(
          method: :get,
          path: ["v3/webhooks/%1$s", id],
          headers: parsed.transform_keys(x_profile_id: "x-profile-id"),
          model: Sentdm::APIResponseWebhook,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Sentdm::Models::WebhookUpdateParams} for more details.
      #
      # Updates an existing webhook for the authenticated customer. sender_profile,
      # retry_count and timeout_seconds are accepted and ignored: a webhook reaches
      # sender profiles through is_inheritable, and deliveries are retried on a fixed
      # schedule.
      #
      # @overload update(id, display_name: nil, endpoint_url: nil, event_filters: nil, event_types: nil, is_inheritable: nil, retry_count: nil, sandbox: nil, sender_profile: nil, timeout_seconds: nil, idempotency_key: nil, x_profile_id: nil, request_options: {})
      #
      # @param id [String] Path param
      #
      # @param display_name [String] Body param
      #
      # @param endpoint_url [String] Body param: Supply an absolute HTTP or HTTPS URL.
      #
      # @param event_filters [Hash{Symbol=>Array<String>}, nil] Body param: Keys must be recognized customer event parents. Values are subtype l
      #
      # @param event_types [Array<String>] Body param
      #
      # @param is_inheritable [Boolean, nil] Body param: Makes this webhook inheritable by the organization's sender profiles
      #
      # @param retry_count [Integer] Body param
      #
      # @param sandbox [Boolean] Body param: Set to true to simulate this change. Validation can read live data.
      #
      # @param sender_profile [Sentdm::Models::WebhookSenderProfileConfig, nil] Body param: Request-only, accepted and ignored: the selection sender profile cop
      #
      # @param timeout_seconds [Integer] Body param
      #
      # @param idempotency_key [String] Header param: Use a fresh key per operation. Use 1–255 letters, decimal digits,
      #
      # @param x_profile_id [String] Header param: An organization can select one of its profiles. The caller's own U
      #
      # @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Sentdm::Models::APIResponseWebhook]
      #
      # @see Sentdm::Models::WebhookUpdateParams
      def update(id, params = {})
        parsed, options = Sentdm::WebhookUpdateParams.dump_request(params)
        header_params = {idempotency_key: "idempotency-key", x_profile_id: "x-profile-id"}
        @client.request(
          method: :put,
          path: ["v3/webhooks/%1$s", id],
          headers: parsed.slice(*header_params.keys).transform_keys(header_params),
          body: parsed.except(*header_params.keys),
          model: Sentdm::APIResponseWebhook,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Sentdm::Models::WebhookListParams} for more details.
      #
      # Retrieves a paginated list of webhooks for the authenticated customer.
      #
      # @overload list(agent_id: nil, created_by_agent_id: nil, is_active: nil, page: nil, page_size: nil, search: nil, x_profile_id: nil, request_options: {})
      #
      # @param agent_id [String, nil] Query param: Only the webhooks of this Sent agent.
      #
      # @param created_by_agent_id [String, nil] Query param: Only webhooks this agent created. Use `none` for webhooks no agent
      #
      # @param is_active [Boolean, nil] Query param
      #
      # @param page [Integer] Query param
      #
      # @param page_size [Integer] Query param
      #
      # @param search [String, nil] Query param
      #
      # @param x_profile_id [String] Header param: An organization can select one of its profiles. The caller's own U
      #
      # @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Sentdm::Internal::WebhooksPage<Sentdm::Models::WebhookResponse>]
      #
      # @see Sentdm::Models::WebhookListParams
      def list(params = {})
        query_params = [:agent_id, :created_by_agent_id, :is_active, :page, :page_size, :search]
        parsed, options = Sentdm::WebhookListParams.dump_request(params)
        query = Sentdm::Internal::Util.encode_query_params(parsed.slice(*query_params))
        @client.request(
          method: :get,
          path: "v3/webhooks",
          query: query,
          headers: parsed.except(*query_params).transform_keys(x_profile_id: "x-profile-id"),
          page: Sentdm::Internal::WebhooksPage,
          model: Sentdm::WebhookResponse,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Sentdm::Models::WebhookDeleteParams} for more details.
      #
      # Deletes a webhook you own. Omit the body for a live deletion. Set
      # `sandbox: true` in an application/json body or use `?sandbox=true` to simulate.
      # True in either place prevents deletion and returns 204 with `X-Sandbox: true`.
      # Malformed JSON, unsupported body types and invalid or repeated sandbox query
      # values are refused. Inherited webhooks return 409 CONFLICT_016. Use the owning
      # organization's credentials.
      #
      # @overload delete(id, sandbox: nil, x_profile_id: nil, request_options: {})
      #
      # @param id [String] Path param
      #
      # @param sandbox [Boolean] Body param: Set to true to simulate this change. Validation can read live data.
      #
      # @param x_profile_id [String] Header param: An organization can select one of its profiles. The caller's own U
      #
      # @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [nil]
      #
      # @see Sentdm::Models::WebhookDeleteParams
      def delete(id, params = {})
        parsed, options = Sentdm::WebhookDeleteParams.dump_request(params)
        header_params = {x_profile_id: "x-profile-id"}
        @client.request(
          method: :delete,
          path: ["v3/webhooks/%1$s", id],
          headers: parsed.slice(*header_params.keys).transform_keys(header_params),
          body: parsed.except(*header_params.keys),
          model: NilClass,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Sentdm::Models::WebhookListEventTypesParams} for more details.
      #
      # Retrieves all available webhook event types that can be subscribed to.
      #
      # @overload list_event_types(x_profile_id: nil, request_options: {})
      #
      # @param x_profile_id [String] An organization can select one of its profiles. The caller's own UUID leaves sco
      #
      # @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Sentdm::Models::APIResponseOfWebhookEventTypesList]
      #
      # @see Sentdm::Models::WebhookListEventTypesParams
      def list_event_types(params = {})
        parsed, options = Sentdm::WebhookListEventTypesParams.dump_request(params)
        @client.request(
          method: :get,
          path: "v3/webhooks/event-types",
          headers: parsed.transform_keys(x_profile_id: "x-profile-id"),
          model: Sentdm::APIResponseOfWebhookEventTypesList,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Sentdm::Models::WebhookListEventsParams} for more details.
      #
      # Pages through a window of up to 1,000 delivery events. Totals and `has_more`
      # refer to that window. `event_data` can be null if the payload is no longer
      # available. For an inheritable webhook, the organization can distinguish profiles
      # by `payload.account_id`. Each profile sees only its own events.
      #
      # @overload list_events(id, page: nil, page_size: nil, search: nil, x_profile_id: nil, request_options: {})
      #
      # @param id [String] Path param
      #
      # @param page [Integer] Query param
      #
      # @param page_size [Integer] Query param
      #
      # @param search [String, nil] Query param
      #
      # @param x_profile_id [String] Header param: An organization can select one of its profiles. The caller's own U
      #
      # @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Sentdm::Internal::WebhookEventsPage<Sentdm::Models::WebhookDelivery>]
      #
      # @see Sentdm::Models::WebhookListEventsParams
      def list_events(id, params = {})
        query_params = [:page, :page_size, :search]
        parsed, options = Sentdm::WebhookListEventsParams.dump_request(params)
        query = Sentdm::Internal::Util.encode_query_params(parsed.slice(*query_params))
        @client.request(
          method: :get,
          path: ["v3/webhooks/%1$s/events", id],
          query: query,
          headers: parsed.except(*query_params).transform_keys(x_profile_id: "x-profile-id"),
          page: Sentdm::Internal::WebhookEventsPage,
          model: Sentdm::WebhookDelivery,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Sentdm::Models::WebhookRotateSecretParams} for more details.
      #
      # Generates a new signing secret for a webhook you own. Update your receiver
      # promptly and allow both secrets during the transition. Inherited webhooks return
      # 409 CONFLICT_016. Use the owning organization's credentials.
      #
      # @overload rotate_secret(id, sandbox: nil, idempotency_key: nil, x_profile_id: nil, request_options: {})
      #
      # @param id [String] Path param
      #
      # @param sandbox [Boolean] Body param: Set to true to simulate this change. Validation can read live data.
      #
      # @param idempotency_key [String] Header param: Use a fresh key per operation. Use 1–255 letters, decimal digits,
      #
      # @param x_profile_id [String] Header param: An organization can select one of its profiles. The caller's own U
      #
      # @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Sentdm::Models::APIResponseOfWebhookSecret]
      #
      # @see Sentdm::Models::WebhookRotateSecretParams
      def rotate_secret(id, params = {})
        parsed, options = Sentdm::WebhookRotateSecretParams.dump_request(params)
        header_params = {idempotency_key: "idempotency-key", x_profile_id: "x-profile-id"}
        @client.request(
          method: :post,
          path: ["v3/webhooks/%1$s/rotate-secret", id],
          headers: parsed.slice(*header_params.keys).transform_keys(header_params),
          body: parsed.except(*header_params.keys),
          model: Sentdm::APIResponseOfWebhookSecret,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Sentdm::Models::WebhookTestParams} for more details.
      #
      # Sends a test event to the specified webhook endpoint to verify connectivity. A
      # version 1 webhook is tested at once and the answer says whether it was
      # delivered; a version 2 webhook's test is queued and delivered right after, and
      # the answer says it was queued.
      #
      # @overload test_(id, event_type: nil, sandbox: nil, idempotency_key: nil, x_profile_id: nil, request_options: {})
      #
      # @param id [String] Path param
      #
      # @param event_type [String] Body param
      #
      # @param sandbox [Boolean] Body param: Set to true to simulate this change. Validation can read live data.
      #
      # @param idempotency_key [String] Header param: Use a fresh key per operation. Use 1–255 letters, decimal digits,
      #
      # @param x_profile_id [String] Header param: An organization can select one of its profiles. The caller's own U
      #
      # @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Sentdm::Models::APIResponseOfWebhookTest]
      #
      # @see Sentdm::Models::WebhookTestParams
      def test_(id, params = {})
        parsed, options = Sentdm::WebhookTestParams.dump_request(params)
        header_params = {idempotency_key: "idempotency-key", x_profile_id: "x-profile-id"}
        @client.request(
          method: :post,
          path: ["v3/webhooks/%1$s/test", id],
          headers: parsed.slice(*header_params.keys).transform_keys(header_params),
          body: parsed.except(*header_params.keys),
          model: Sentdm::APIResponseOfWebhookTest,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Sentdm::Models::WebhookToggleStatusParams} for more details.
      #
      # Activates or deactivates a webhook you own. Inherited webhooks return 409
      # CONFLICT_016. Use the owning organization's credentials.
      #
      # @overload toggle_status(id, is_active: nil, sandbox: nil, idempotency_key: nil, x_profile_id: nil, request_options: {})
      #
      # @param id [String] Path param
      #
      # @param is_active [Boolean] Body param
      #
      # @param sandbox [Boolean] Body param: Set to true to simulate this change. Validation can read live data.
      #
      # @param idempotency_key [String] Header param: Use a fresh key per operation. Use 1–255 letters, decimal digits,
      #
      # @param x_profile_id [String] Header param: An organization can select one of its profiles. The caller's own U
      #
      # @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Sentdm::Models::APIResponseWebhook]
      #
      # @see Sentdm::Models::WebhookToggleStatusParams
      def toggle_status(id, params = {})
        parsed, options = Sentdm::WebhookToggleStatusParams.dump_request(params)
        header_params = {idempotency_key: "idempotency-key", x_profile_id: "x-profile-id"}
        @client.request(
          method: :patch,
          path: ["v3/webhooks/%1$s/toggle-status", id],
          headers: parsed.slice(*header_params.keys).transform_keys(header_params),
          body: parsed.except(*header_params.keys),
          model: Sentdm::APIResponseWebhook,
          options: options
        )
      end

      # @api private
      #
      # @param client [Sentdm::Client]
      def initialize(client:)
        @client = client
      end
    end
  end
end
