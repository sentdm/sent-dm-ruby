# typed: strong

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
      # Creates a new webhook endpoint for the authenticated customer. Deliveries are
      # signed with the webhook-id, webhook-timestamp and webhook-signature headers and
      # retried on a fixed schedule. sender_profile, retry_count and timeout_seconds are
      # accepted and ignored; an organization's webhook reaches its sender profiles
      # through is_inheritable.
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
        ).returns(Sentdm::APIResponseWebhook)
      end
      def create(
        # Body param: One of your Sent agents: the webhook then receives only that agent's
        # events, its agent events and the messages it sent or received, and is never
        # inheritable: is_inheritable set with it is refused. Only the account the agent
        # runs on can set it, and only on a version 2 webhook.
        agent_id: nil,
        # Body param
        display_name: nil,
        # Body param: Supply an absolute HTTP or HTTPS URL.
        endpoint_url: nil,
        # Body param: Keys must be recognized customer event parents. Values are subtype
        # lists.
        event_filters: nil,
        # Body param
        event_types: nil,
        # Body param: Also delivers every sender profile's events to this webhook, at the
        # same URL and with the same signing secret, and lets each profile see the webhook
        # and read the events about itself. Off by default: the organization's own events
        # only. Only an organization's version 2 webhook can set it.
        is_inheritable: nil,
        # Body param: Accepted and ignored: a webhook is retried on a fixed schedule.
        retry_count: nil,
        # Body param: Set to true to simulate this change. Validation can read live data.
        # Rate limits and replay handling still apply.
        sandbox: nil,
        # Body param: Request-only, accepted and ignored: the selection sender profile
        # copies of a webhook once received.
        sender_profile: nil,
        # Body param: Accepted and ignored: the delivery timeout is fixed.
        timeout_seconds: nil,
        # Body param: Deprecated and ignored: every webhook is version 2.
        webhook_version: nil,
        # Header param: Use a fresh key per operation. Use 1–255 letters, decimal digits,
        # hyphens or underscores (ASCII recommended; the server also accepts Unicode
        # letters and decimal digits in a single UTF-16 unit). Other keys are ignored.
        # Eligible stored successes replay for 24 hours; see Idempotency.
        idempotency_key: nil,
        # Header param: An organization can select one of its profiles. The caller's own
        # UUID leaves scope unchanged. A profile key cannot select another account.
        x_profile_id: nil,
        request_options: {}
      )
      end

      # Retrieves a single webhook by ID for the authenticated customer.
      sig do
        params(
          id: String,
          x_profile_id: String,
          request_options: Sentdm::RequestOptions::OrHash
        ).returns(Sentdm::APIResponseWebhook)
      end
      def retrieve(
        id,
        # An organization can select one of its profiles. The caller's own UUID leaves
        # scope unchanged. A profile key cannot select another account.
        x_profile_id: nil,
        request_options: {}
      )
      end

      # Updates an existing webhook for the authenticated customer. sender_profile,
      # retry_count and timeout_seconds are accepted and ignored: a webhook reaches
      # sender profiles through is_inheritable, and deliveries are retried on a fixed
      # schedule.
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
        ).returns(Sentdm::APIResponseWebhook)
      end
      def update(
        # Path param
        id,
        # Body param
        display_name: nil,
        # Body param: Supply an absolute HTTP or HTTPS URL.
        endpoint_url: nil,
        # Body param: Keys must be recognized customer event parents. Values are subtype
        # lists.
        event_filters: nil,
        # Body param
        event_types: nil,
        # Body param: Makes this webhook inheritable by the organization's sender profiles
        # (see create), or stops it being inheritable. Omit or pass null to keep it as it
        # is. Only a version 2 webhook can be inheritable, and never an agent's.
        is_inheritable: nil,
        # Body param
        retry_count: nil,
        # Body param: Set to true to simulate this change. Validation can read live data.
        # Rate limits and replay handling still apply.
        sandbox: nil,
        # Body param: Request-only, accepted and ignored: the selection sender profile
        # copies of a webhook once received.
        sender_profile: nil,
        # Body param
        timeout_seconds: nil,
        # Header param: Use a fresh key per operation. Use 1–255 letters, decimal digits,
        # hyphens or underscores (ASCII recommended; the server also accepts Unicode
        # letters and decimal digits in a single UTF-16 unit). Other keys are ignored.
        # Eligible stored successes replay for 24 hours; see Idempotency.
        idempotency_key: nil,
        # Header param: An organization can select one of its profiles. The caller's own
        # UUID leaves scope unchanged. A profile key cannot select another account.
        x_profile_id: nil,
        request_options: {}
      )
      end

      # Retrieves a paginated list of webhooks for the authenticated customer.
      sig do
        params(
          agent_id: T.nilable(String),
          created_by_agent_id: T.nilable(String),
          is_active: T.nilable(T::Boolean),
          page: Integer,
          page_size: Integer,
          search: T.nilable(String),
          x_profile_id: String,
          request_options: Sentdm::RequestOptions::OrHash
        ).returns(Sentdm::Internal::WebhooksPage[Sentdm::WebhookResponse])
      end
      def list(
        # Query param: Only the webhooks of this Sent agent.
        agent_id: nil,
        # Query param: Only webhooks this agent created. Use `none` for webhooks no agent
        # created.
        created_by_agent_id: nil,
        # Query param
        is_active: nil,
        # Query param
        page: nil,
        # Query param
        page_size: nil,
        # Query param
        search: nil,
        # Header param: An organization can select one of its profiles. The caller's own
        # UUID leaves scope unchanged. A profile key cannot select another account.
        x_profile_id: nil,
        request_options: {}
      )
      end

      # Deletes a webhook you own. Omit the body for a live deletion. Set
      # `sandbox: true` in an application/json body or use `?sandbox=true` to simulate.
      # True in either place prevents deletion and returns 204 with `X-Sandbox: true`.
      # Malformed JSON, unsupported body types and invalid or repeated sandbox query
      # values are refused. Inherited webhooks return 409 CONFLICT_016. Use the owning
      # organization's credentials.
      sig do
        params(
          id: String,
          sandbox: T::Boolean,
          x_profile_id: String,
          request_options: Sentdm::RequestOptions::OrHash
        ).void
      end
      def delete(
        # Path param
        id,
        # Body param: Set to true to simulate this change. Validation can read live data.
        # Rate limits and replay handling still apply.
        sandbox: nil,
        # Header param: An organization can select one of its profiles. The caller's own
        # UUID leaves scope unchanged. A profile key cannot select another account.
        x_profile_id: nil,
        request_options: {}
      )
      end

      # Retrieves all available webhook event types that can be subscribed to.
      sig do
        params(
          x_profile_id: String,
          request_options: Sentdm::RequestOptions::OrHash
        ).returns(Sentdm::APIResponseOfWebhookEventTypesList)
      end
      def list_event_types(
        # An organization can select one of its profiles. The caller's own UUID leaves
        # scope unchanged. A profile key cannot select another account.
        x_profile_id: nil,
        request_options: {}
      )
      end

      # Pages through a window of up to 1,000 delivery events. Totals and `has_more`
      # refer to that window. `event_data` can be null if the payload is no longer
      # available. For an inheritable webhook, the organization can distinguish profiles
      # by `payload.account_id`. Each profile sees only its own events.
      sig do
        params(
          id: String,
          page: Integer,
          page_size: Integer,
          search: T.nilable(String),
          x_profile_id: String,
          request_options: Sentdm::RequestOptions::OrHash
        ).returns(Sentdm::Internal::WebhookEventsPage[Sentdm::WebhookDelivery])
      end
      def list_events(
        # Path param
        id,
        # Query param
        page: nil,
        # Query param
        page_size: nil,
        # Query param
        search: nil,
        # Header param: An organization can select one of its profiles. The caller's own
        # UUID leaves scope unchanged. A profile key cannot select another account.
        x_profile_id: nil,
        request_options: {}
      )
      end

      # Generates a new signing secret for a webhook you own. Update your receiver
      # promptly and allow both secrets during the transition. Inherited webhooks return
      # 409 CONFLICT_016. Use the owning organization's credentials.
      sig do
        params(
          id: String,
          sandbox: T::Boolean,
          idempotency_key: String,
          x_profile_id: String,
          request_options: Sentdm::RequestOptions::OrHash
        ).returns(Sentdm::APIResponseOfWebhookSecret)
      end
      def rotate_secret(
        # Path param
        id,
        # Body param: Set to true to simulate this change. Validation can read live data.
        # Rate limits and replay handling still apply.
        sandbox: nil,
        # Header param: Use a fresh key per operation. Use 1–255 letters, decimal digits,
        # hyphens or underscores (ASCII recommended; the server also accepts Unicode
        # letters and decimal digits in a single UTF-16 unit). Other keys are ignored.
        # Eligible stored successes replay for 24 hours; see Idempotency.
        idempotency_key: nil,
        # Header param: An organization can select one of its profiles. The caller's own
        # UUID leaves scope unchanged. A profile key cannot select another account.
        x_profile_id: nil,
        request_options: {}
      )
      end

      # Sends a test event to the specified webhook endpoint to verify connectivity. A
      # version 1 webhook is tested at once and the answer says whether it was
      # delivered; a version 2 webhook's test is queued and delivered right after, and
      # the answer says it was queued.
      sig do
        params(
          id: String,
          event_type: String,
          sandbox: T::Boolean,
          idempotency_key: String,
          x_profile_id: String,
          request_options: Sentdm::RequestOptions::OrHash
        ).returns(Sentdm::APIResponseOfWebhookTest)
      end
      def test_(
        # Path param
        id,
        # Body param
        event_type: nil,
        # Body param: Set to true to simulate this change. Validation can read live data.
        # Rate limits and replay handling still apply.
        sandbox: nil,
        # Header param: Use a fresh key per operation. Use 1–255 letters, decimal digits,
        # hyphens or underscores (ASCII recommended; the server also accepts Unicode
        # letters and decimal digits in a single UTF-16 unit). Other keys are ignored.
        # Eligible stored successes replay for 24 hours; see Idempotency.
        idempotency_key: nil,
        # Header param: An organization can select one of its profiles. The caller's own
        # UUID leaves scope unchanged. A profile key cannot select another account.
        x_profile_id: nil,
        request_options: {}
      )
      end

      # Activates or deactivates a webhook you own. Inherited webhooks return 409
      # CONFLICT_016. Use the owning organization's credentials.
      sig do
        params(
          id: String,
          is_active: T::Boolean,
          sandbox: T::Boolean,
          idempotency_key: String,
          x_profile_id: String,
          request_options: Sentdm::RequestOptions::OrHash
        ).returns(Sentdm::APIResponseWebhook)
      end
      def toggle_status(
        # Path param
        id,
        # Body param
        is_active: nil,
        # Body param: Set to true to simulate this change. Validation can read live data.
        # Rate limits and replay handling still apply.
        sandbox: nil,
        # Header param: Use a fresh key per operation. Use 1–255 letters, decimal digits,
        # hyphens or underscores (ASCII recommended; the server also accepts Unicode
        # letters and decimal digits in a single UTF-16 unit). Other keys are ignored.
        # Eligible stored successes replay for 24 hours; see Idempotency.
        idempotency_key: nil,
        # Header param: An organization can select one of its profiles. The caller's own
        # UUID leaves scope unchanged. A profile key cannot select another account.
        x_profile_id: nil,
        request_options: {}
      )
      end

      # @api private
      sig { params(client: Sentdm::Client).returns(T.attached_class) }
      def self.new(client:)
      end
    end
  end
end
