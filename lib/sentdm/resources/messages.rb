# frozen_string_literal: true

module Sentdm
  module Resources
    # Send a message and follow what happened to it.
    #
    # One endpoint sends on any channel: pass `channel: "sent"` and we pick between
    # SMS, WhatsApp and RCS per recipient using your routing rules, or name a channel
    # to pin it. A send is accepted asynchronously — `POST /v3/messages` returns an
    # id, and delivery is reported through `GET /v3/messages/{id}`, its activities, or
    # a webhook.
    #
    # **A message needs a sender.** What you can send, where, and at what cost is
    # decided by the markets under **Channels** — so a recipient in a country you hold
    # no sender for is refused here rather than queued.
    #
    # **A message can be resent.** `POST /v3/messages/{id}/resend` sends a finished
    # message — typically one BLOCKED for insufficient balance — again, as a new
    # message with its own id. It is a new send, not a free retry: every policy runs
    # again, the new message is billed, and its status webhooks fire for its own id. A
    # FILTERED message is never resendable.
    #
    # **A scheduled message can be called off.** `POST /v3/messages/{id}/cancel`
    # cancels a send you scheduled with `scheduled_at`, as long as it has not been
    # released yet. Cancelling is free, fires `message.cancelled`, and is final — a
    # cancelled message cannot be resent.
    class Messages
      # Some parameter documentations has been truncated, see
      # {Sentdm::Models::MessageCancelParams} for more details.
      #
      # Calls off a message you scheduled with `scheduled_at`, before it is released for
      # sending. The message moves to `CANCELLED`, which is terminal, and it is never
      # sent.
      #
      # **Only a SCHEDULED message can be cancelled.** A message that has already been
      # released — queued, in flight, or finished — returns 409. The release sweeper
      # runs continuously, so a cancellation sent within about a minute of the scheduled
      # instant can lose that race and be refused; cancel with time to spare.
      #
      # **One message per call.** A send to many recipients, or on several channels,
      # becomes one message per recipient × channel, each with its own id; cancel the
      # ones you want stopped. There is no bulk cancellation.
      #
      # **Cancelling is free**, and nothing was charged for the hold in the first place
      # — a scheduled message is only priced and billed at release.
      #
      # **A cancellation fires `message.cancelled`** on your webhook, exactly once,
      # carrying the `scheduled_at` that was called off so a consumer can un-record the
      # send it was expecting. Cancelling the same message again returns this same
      # response and fires no second event. `Idempotency-Key` is honoured.
      #
      # A cancelled message cannot be resent — send a new one.
      #
      # The response is the message itself, in the same shape `GET /v3/messages/{id}`
      # returns, so the `status` you read back is the one now stored on the row, and
      # `scheduled_at` is the time it would have gone out. `GET /v3/messages/{id}` keeps
      # reporting both afterwards.
      #
      # `events` is the message lifecycle as it stood immediately before the
      # cancellation: the CANCELLED entry is written asynchronously and lands a moment
      # later, so read `status` for the outcome. If you need the entry itself, re-fetch
      # the message after a few seconds — `GET /v3/messages/{id}` is cached briefly, so
      # an immediate re-fetch can still show the pre-cancellation state.
      #
      # @overload cancel(id, sandbox: nil, idempotency_key: nil, x_profile_id: nil, request_options: {})
      #
      # @param id [String] Path param: Message ID
      #
      # @param sandbox [Boolean] Body param: Sandbox flag - when true, the operation is simulated without side ef
      #
      # @param idempotency_key [String] Header param: Unique key to ensure idempotent request processing. Must be 1-255
      #
      # @param x_profile_id [String] Header param: Profile UUID to scope the request to a child profile. Only organiz
      #
      # @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Sentdm::Models::APIResponseOfCancelledMessage]
      #
      # @see Sentdm::Models::MessageCancelParams
      def cancel(id, params = {})
        parsed, options = Sentdm::MessageCancelParams.dump_request(params)
        header_params = {idempotency_key: "idempotency-key", x_profile_id: "x-profile-id"}
        @client.request(
          method: :post,
          path: ["v3/messages/%1$s/cancel", id],
          headers: parsed.slice(*header_params.keys).transform_keys(header_params),
          body: parsed.except(*header_params.keys),
          model: Sentdm::APIResponseOfCancelledMessage,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Sentdm::Models::MessageResendParams} for more details.
      #
      # Resends a message you already sent, as a new message, without rebuilding the
      # request. The typical use is recovering a BLOCKED message — for example one
      # refused for insufficient balance — after the account has been topped up.
      #
      # **A resend is a new message.** It gets its own message id, returned in
      # `recipients[0].message_id`, with its own status, delivery attempts and charge.
      # The message you resent is left exactly as it was. Each accepted resend is
      # billed; a client that resends on every failure is charged on every loop.
      #
      # **Every policy runs again.** The resend goes back through the full send pipeline
      # — consent, balance, KYC and channel quota, template approval, quiet hours and
      # channel health — so it can land on BLOCKED, FILTERED or SCHEDULED again rather
      # than being sent, exactly as a fresh send would. Status webhooks (message.queued,
      # message.sent, message.delivered, message.blocked, message.filtered,
      # message.failed) fire for the new message id.
      #
      # **What can be resent.** A message in a terminal state — DELIVERED, FAILED, READ
      # or BLOCKED — or one stuck at SENT for more than 15 minutes. A FILTERED message
      # can never be resent: the recipient opted out or a routing rule refused the send.
      # A message still in flight (QUEUED, PROCESSED, ROUTED), held for quiet hours
      # (SCHEDULED), or SENT less than 15 minutes ago returns 409. A message can be
      # resent more than once, one resend at a time: while an earlier resend of it is
      # still in flight, a new resend returns 409, so a double click or a retried
      # request does not send it twice. Each accepted resend is another new message. A
      # resend can itself be resent; the new message's parent is still the original.
      #
      # The resend keeps the channel the message was originally requested on; the
      # channel cannot be changed on a resend — send a new message instead.
      # `Idempotency-Key` is honoured, so a retried request replays the first accepted
      # response instead of resending twice.
      #
      # The response has the same shape as `POST /v3/messages`: `recipients` has a
      # single entry whose `message_id` is the new message's id.
      #
      # @overload resend(id, sandbox: nil, idempotency_key: nil, x_profile_id: nil, request_options: {})
      #
      # @param id [String] Path param: Message ID
      #
      # @param sandbox [Boolean] Body param: Sandbox flag - when true, the operation is simulated without side ef
      #
      # @param idempotency_key [String] Header param: Unique key to ensure idempotent request processing. Must be 1-255
      #
      # @param x_profile_id [String] Header param: Profile UUID to scope the request to a child profile. Only organiz
      #
      # @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Sentdm::Models::MessageSendResponse]
      #
      # @see Sentdm::Models::MessageResendParams
      def resend(id, params = {})
        parsed, options = Sentdm::MessageResendParams.dump_request(params)
        header_params = {idempotency_key: "idempotency-key", x_profile_id: "x-profile-id"}
        @client.request(
          method: :post,
          path: ["v3/messages/%1$s/resend", id],
          headers: parsed.slice(*header_params.keys).transform_keys(header_params),
          body: parsed.except(*header_params.keys),
          model: Sentdm::MessageSendResponse,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Sentdm::Models::MessageRetrieveActivitiesParams} for more details.
      #
      # Retrieves the activity log for a specific message. Activities track the message
      # lifecycle including acceptance, processing, sending, delivery, and any errors. A
      # SCHEDULED entry carries scheduled_at, the release instant in UTC as it stood at
      # that moment. Other entries have no scheduled_at key.
      #
      # @overload retrieve_activities(id, x_profile_id: nil, request_options: {})
      #
      # @param id [String] Message ID from route parameter
      #
      # @param x_profile_id [String] Profile UUID to scope the request to a child profile. Only organization API keys
      #
      # @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Sentdm::Models::APIResponseOfMessageActivities]
      #
      # @see Sentdm::Models::MessageRetrieveActivitiesParams
      def retrieve_activities(id, params = {})
        parsed, options = Sentdm::MessageRetrieveActivitiesParams.dump_request(params)
        @client.request(
          method: :get,
          path: ["v3/messages/%1$s/activities", id],
          headers: parsed.transform_keys(x_profile_id: "x-profile-id"),
          model: Sentdm::APIResponseOfMessageActivities,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Sentdm::Models::MessageRetrieveStatusParams} for more details.
      #
      # Retrieves the current status and details of a message by ID. Includes delivery
      # status, timestamps, and error information if applicable. A message that is or
      # was held for a later time (a send you scheduled with scheduled_at, a quiet-hours
      # hold, or a message you cancelled while it was held) is returned as a
      # ScheduledMessageResponse: the same fields plus scheduled_at, the instant it is
      # held for in UTC — or, on a CANCELLED message, the instant that was called off. A
      # message sent immediately has no scheduled_at key.
      #
      # @overload retrieve_status(id, x_profile_id: nil, request_options: {})
      #
      # @param id [String] Message ID
      #
      # @param x_profile_id [String] Profile UUID to scope the request to a child profile. Only organization API keys
      #
      # @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Sentdm::Models::APIResponseOfMessage]
      #
      # @see Sentdm::Models::MessageRetrieveStatusParams
      def retrieve_status(id, params = {})
        parsed, options = Sentdm::MessageRetrieveStatusParams.dump_request(params)
        @client.request(
          method: :get,
          path: ["v3/messages/%1$s", id],
          headers: parsed.transform_keys(x_profile_id: "x-profile-id"),
          model: Sentdm::APIResponseOfMessage,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Sentdm::Models::MessageSendParams} for more details.
      #
      # Sends a message to one or more recipients using a template. Supports
      # multi-channel broadcast — when multiple channels are specified (e.g. ["sms",
      # "whatsapp"]), a separate message is created for each (recipient, channel) pair.
      # To choose which of your own numbers a send goes out from, use 'channels':
      # {"sms": [{"from": ["+12125550000", "+14155550000"]}]}. Each channel holds a list
      # of entries, each with 'from' and optionally 'country' and 'strategy'; 'country'
      # and 'strategy' are stored but not acted on yet, so every entry's numbers apply
      # to every recipient on that channel. Every number listed must be an active sender
      # on your account. Like the other account-level preconditions below, that is
      # checked per message rather than when the request is received: the request is
      # still accepted with 202, and each affected message is reported as BLOCKED with
      # error code BUSINESS_029 on GET /messages/{id} and the message.blocked webhook.
      # Each channel's numbers restrict which numbers that channel may use; it does not
      # choose channels — 'channel' does, and the two can be combined. With 'channel'
      # left at auto-detect, a recipient best served by a channel you listed no numbers
      # for still goes out on it. Where several of the listed numbers could serve a
      # recipient, routing prefers the one whose area code matches theirs. Keys: sms,
      # whatsapp, rcs, mms. Returns immediately with per-recipient message IDs for async
      # tracking via webhooks or the GET /messages/{id} endpoint. Sends gated before any
      # delivery attempt do not reject the request — an account-level precondition such
      # as insufficient balance, a template not approved for sending, or free-form
      # content with no open conversation with the contact. The send is accepted with
      # 202 and the affected messages are reported as BLOCKED on GET /messages/{id} and
      # the message.blocked webhook. To send later, set scheduled_at (ISO-8601 with an
      # explicit UTC offset; a value without one is rejected) between 1 minute and 30
      # days ahead: the response is a ScheduledSendMessageResponse (the same fields plus
      # scheduled_at; status is still QUEUED), each message then moves to SCHEDULED, is
      # held and released at that time (within a few minutes), and a message.scheduled
      # webhook fires once it is held. Balance and template approval are evaluated at
      # release, not at acceptance. Quiet hours are not checked when the request is
      # accepted: if the time falls inside a legally protected quiet-hours window for a
      # recipient, that message is moved to the next allowed time at release and a
      # second message.scheduled webhook reports the new scheduled_at. An account may
      # hold at most 1,000,000 scheduled messages at once: a message scheduled past that
      # is reported as BLOCKED (LIMIT_001) instead of being held. Pass an optional
      # agent_id (UUID of one of your non-retired Sent Agents) to hand off each
      # recipient to that agent once their message is accepted by the provider (SENT).
      # For scheduled messages, enrollment runs after release when the message is sent;
      # cancelled, blocked, or failed sends (including carrier failures received before
      # enrollment runs) are not enrolled, and a carrier failure arriving after
      # enrollment ends the newly created instance if no turn has started yet. The
      # agent's configured mode governs routing and wakes, and the transactional send
      # does not count against the agent's spend cap.
      #
      # @overload send_(agent_id: nil, channel: nil, channels: nil, media_urls: nil, sandbox: nil, scheduled_at: nil, subject: nil, template: nil, text: nil, to: nil, idempotency_key: nil, x_profile_id: nil, request_options: {})
      #
      # @param agent_id [String, nil] Body param: Optional Sent Agent ID to hand this conversation off to. The agent m
      #
      # @param channel [Array<String>, nil] Body param: Channels to broadcast on, e.g. ["whatsapp", "sms"].
      #
      # @param channels [Hash{Symbol=>Array<Sentdm::Models::MessageChannelOptions>}, nil] Body param: Which of your own numbers to send from, keyed by channel, each chann
      #
      # @param media_urls [Array<String>, nil] Body param: Attachments for this send, as publicly fetchable https URLs. Used by
      #
      # @param sandbox [Boolean] Body param: Sandbox flag - when true, the operation is simulated without side ef
      #
      # @param scheduled_at [Time, nil] Body param: Optional future send time as an ISO-8601 timestamp with an explicit
      #
      # @param subject [String, nil] Body param: Subject line for this send, overriding the template's. MMS only; ign
      #
      # @param template [Sentdm::Models::TemplateRef, nil] Body param: SDK-style template reference: resolve by id, by slug or by name (exa
      #
      # @param text [String, nil] Body param: Plain-text (free-form) message body. Provide either Template or this
      #
      # @param to [Array<String>] Body param: List of recipient phone numbers in E.164 format (multi-recipient fan
      #
      # @param idempotency_key [String] Header param: Unique key to ensure idempotent request processing. Must be 1-255
      #
      # @param x_profile_id [String] Header param: Profile UUID to scope the request to a child profile. Only organiz
      #
      # @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Sentdm::Models::MessageSendResponse]
      #
      # @see Sentdm::Models::MessageSendParams
      def send_(params = {})
        parsed, options = Sentdm::MessageSendParams.dump_request(params)
        header_params = {idempotency_key: "idempotency-key", x_profile_id: "x-profile-id"}
        @client.request(
          method: :post,
          path: "v3/messages",
          headers: parsed.slice(*header_params.keys).transform_keys(header_params),
          body: parsed.except(*header_params.keys),
          model: Sentdm::MessageSendResponse,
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
