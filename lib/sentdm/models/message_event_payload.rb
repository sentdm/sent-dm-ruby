# frozen_string_literal: true

module Sentdm
  module Models
    class MessageEventPayload < Sentdm::Internal::Type::BaseModel
      # @!attribute message_status
      #   The status the message just reached, for example SENT, DELIVERED, or FAILED.
      #   Sent means dispatched and delivered means confirmed, so treat them as distinct
      #   outcomes.
      #
      #   @return [String]
      required :message_status, String

      # @!attribute account_id
      #   The account the message belongs to.
      #
      #   @return [String, nil]
      optional :account_id, String

      # @!attribute agent_id
      #   The agent attributed to the send, when the send was attributed to one.
      #
      #   @return [String, nil]
      optional :agent_id, String, nil?: true

      # @!attribute body
      #   The rendered message body, as plain text. Sent as null when we aren't asserting
      #   a body for this event. The field is always present, so read it and check for
      #   null rather than checking whether the key exists. Truncated to 3072 characters.
      #
      #   @return [String, nil]
      optional :body, String, nil?: true

      # @!attribute channel
      #   The channel the message went out on, for example sms or whatsapp. A message that
      #   falls back to another channel reports the channel actually used.
      #
      #   @return [String, nil]
      optional :channel, String

      # @!attribute charge_id
      #   message.charged only: the charge this event reports, stable across a redelivery
      #   of it. A message can be charged more than once (a carrier-reported failure, then
      #   the delivery of the attempt it was rerouted to), and each charge is its own
      #   event with its own charge_id. Omitted on every other sub-type.
      #
      #   @return [String, nil]
      optional :charge_id, String, nil?: true

      # @!attribute currency
      #   The currency of price: always USD. Sent with price and omitted without it.
      #
      #   @return [String, nil]
      optional :currency, String, nil?: true

      # @!attribute message_id
      #   The message this event describes. Stable across every event in the message's
      #   lifecycle, so use it to correlate them.
      #
      #   @return [String, nil]
      optional :message_id, String

      # @!attribute outbound_number
      #   The recipient's number in E.164 format.
      #
      #   @return [String, nil]
      optional :outbound_number, String

      # @!attribute parent_message_id
      #   When this message is another send of a message you sent earlier, the id of that
      #   original message; omitted for every other message. The new send has its own
      #   message_id, so this ties its events back to the message you sent. Always the
      #   first message, however many sends lie between them.
      #
      #   @return [String, nil]
      optional :parent_message_id, String, nil?: true

      # @!attribute price
      #   message.charged only: what the message was charged, in USD, channel cost plus
      #   markup, for every segment. Omitted on every other sub-type, message.delivered
      #   and message.failed included.
      #
      #   @return [Float, nil]
      optional :price, Float, nil?: true

      # @!attribute reason
      #   A human-readable sentence for ReasonCode, for example "The recipient is not
      #   registered on this channel". Omitted whenever reason_code is.
      #
      #   @return [String, nil]
      optional :reason, String, nil?: true

      # @!attribute reason_code
      #   Why the message reached this status, as a stable platform code such as
      #   DELIVERY_007 or BUSINESS_003. Present on message.failed, message.filtered and
      #   message.blocked; omitted on every status that needs no explanation. Switch on
      #   this rather than on Reason: the code is stable, the wording may be improved. It
      #   is the platform's classification of the outcome and never a carrier or vendor
      #   code.
      #
      #   @return [String, nil]
      optional :reason_code, String, nil?: true

      # @!attribute schedule_reason
      #   message.scheduled only: why the message is held, either because you scheduled it
      #   or because the recipient is inside a protected quiet-hours window. Omitted on
      #   every other event, including message.cancelled — that is a property of the hold,
      #   not of the cancellation, and repeating it there would read as "why was this
      #   cancelled", which it does not answer.
      #
      #   @return [String, nil]
      optional :schedule_reason, String, nil?: true

      # @!attribute scheduled_at
      #   message.scheduled and message.cancelled only, in UTC (yyyy-MM-ddTHH:mm:ssZ): on
      #   message.scheduled it is when the held message will be released for delivery, on
      #   message.cancelled the release instant that was called off — the same instant,
      #   before and after. A consumer that recorded a future send from the first event
      #   has what it needs to un-record it from the second. Omitted on every other event.
      #
      #   @return [String, nil]
      optional :scheduled_at, String, nil?: true

      # @!attribute segments
      #   The units Price was charged for: SMS segments, the units of every content type
      #   of an outbound RCS message, 1 on every other channel. Sent with price and
      #   omitted with it or when not known.
      #
      #   @return [Integer, nil]
      optional :segments, Integer, nil?: true

      # @!attribute sent_agent_id
      #   The Sent agent (Sent Agents) that sent this message, when one did. Not the RCS
      #   agent_id above: that names the RCS sender agent, this names the autonomous agent
      #   running on the account.
      #
      #   @return [String, nil]
      optional :sent_agent_id, String, nil?: true

      # @!attribute sent_instance_id
      #   The conversation (agent × contact) the message belongs to, when a Sent agent
      #   sent it.
      #
      #   @return [String, nil]
      optional :sent_instance_id, String, nil?: true

      # @!attribute template_id
      #   The template the message was sent from, when it was sent from one.
      #
      #   @return [String, nil]
      optional :template_id, String, nil?: true

      # @!attribute template_name
      #   Name of the template the message was sent from. Omitted when the message wasn't
      #   template-based.
      #
      #   @return [String, nil]
      optional :template_name, String, nil?: true

      # @!attribute updated_at
      #   When the message reached the status this event reports, in UTC
      #   (yyyy-MM-ddTHH:mm:ssZ).
      #
      #   @return [String, nil]
      optional :updated_at, String

      # @!method initialize(message_status:, account_id: nil, agent_id: nil, body: nil, channel: nil, charge_id: nil, currency: nil, message_id: nil, outbound_number: nil, parent_message_id: nil, price: nil, reason: nil, reason_code: nil, schedule_reason: nil, scheduled_at: nil, segments: nil, sent_agent_id: nil, sent_instance_id: nil, template_id: nil, template_name: nil, updated_at: nil)
      #   Some parameter documentations has been truncated, see
      #   {Sentdm::Models::MessageEventPayload} for more details.
      #
      #   Outbound lifecycle event or message charge. A positive inbound charge also
      #   generates message.charged with status RECEIVED.
      #
      #   @param message_status [String] The status the message just reached, for example SENT, DELIVERED, or
      #
      #   @param account_id [String] The account the message belongs to.
      #
      #   @param agent_id [String, nil] The agent attributed to the send, when the send was attributed to one.
      #
      #   @param body [String, nil] The rendered message body, as plain text. Sent as null when we aren't asserting
      #
      #   @param channel [String] The channel the message went out on, for example sms or whatsapp. A message
      #
      #   @param charge_id [String, nil] message.charged only: the charge this event reports, stable across a redelivery
      #
      #   @param currency [String, nil] The currency of price: always USD. Sent with price and omitted without it.
      #
      #   @param message_id [String] The message this event describes. Stable across every event in the message's lif
      #
      #   @param outbound_number [String] The recipient's number in E.164 format.
      #
      #   @param parent_message_id [String, nil] When this message is another send of a message you sent earlier, the id of that
      #
      #   @param price [Float, nil] message.charged only: what the message was charged, in USD, channel cost plus ma
      #
      #   @param reason [String, nil] A human-readable sentence for ReasonCode, for example "The recipient is not regi
      #
      #   @param reason_code [String, nil] Why the message reached this status, as a stable platform code such as
      #
      #   @param schedule_reason [String, nil] message.scheduled only: why the message is held, either because you scheduled it
      #
      #   @param scheduled_at [String, nil] message.scheduled and message.cancelled only, in UTC (yyyy-MM-ddTHH:mm:ssZ): on
      #
      #   @param segments [Integer, nil] The units Price was charged for: SMS segments, the units of every content type o
      #
      #   @param sent_agent_id [String, nil] The Sent agent (Sent Agents) that sent this message, when one did. Not the RCS a
      #
      #   @param sent_instance_id [String, nil] The conversation (agent × contact) the message belongs to, when a Sent agent sen
      #
      #   @param template_id [String, nil] The template the message was sent from, when it was sent from one.
      #
      #   @param template_name [String, nil] Name of the template the message was sent from. Omitted when the message wasn't
      #
      #   @param updated_at [String] When the message reached the status this event reports, in UTC
    end
  end
end
