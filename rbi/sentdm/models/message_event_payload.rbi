# typed: strong

module Sentdm
  module Models
    class MessageEventPayload < Sentdm::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Sentdm::MessageEventPayload, Sentdm::Internal::AnyHash)
        end

      # The status the message just reached, for example SENT, DELIVERED, or FAILED.
      # Sent means dispatched and delivered means confirmed, so treat them as distinct
      # outcomes.
      sig { returns(String) }
      attr_accessor :message_status

      # The account the message belongs to.
      sig { returns(T.nilable(String)) }
      attr_reader :account_id

      sig { params(account_id: String).void }
      attr_writer :account_id

      # The agent attributed to the send, when the send was attributed to one.
      sig { returns(T.nilable(String)) }
      attr_accessor :agent_id

      # The rendered message body, as plain text. Sent as null when we aren't asserting
      # a body for this event. The field is always present, so read it and check for
      # null rather than checking whether the key exists. Truncated to 3072 characters.
      sig { returns(T.nilable(String)) }
      attr_accessor :body

      # The channel the message went out on, for example sms or whatsapp. A message that
      # falls back to another channel reports the channel actually used.
      sig { returns(T.nilable(String)) }
      attr_reader :channel

      sig { params(channel: String).void }
      attr_writer :channel

      # message.charged only: the charge this event reports, stable across a redelivery
      # of it. A message can be charged more than once (a carrier-reported failure, then
      # the delivery of the attempt it was rerouted to), and each charge is its own
      # event with its own charge_id. Omitted on every other sub-type.
      sig { returns(T.nilable(String)) }
      attr_accessor :charge_id

      # The currency of price: always USD. Sent with price and omitted without it.
      sig { returns(T.nilable(String)) }
      attr_accessor :currency

      # The message this event describes. Stable across every event in the message's
      # lifecycle, so use it to correlate them.
      sig { returns(T.nilable(String)) }
      attr_reader :message_id

      sig { params(message_id: String).void }
      attr_writer :message_id

      # The recipient's number in E.164 format.
      sig { returns(T.nilable(String)) }
      attr_reader :outbound_number

      sig { params(outbound_number: String).void }
      attr_writer :outbound_number

      # When this message is another send of a message you sent earlier, the id of that
      # original message; omitted for every other message. The new send has its own
      # message_id, so this ties its events back to the message you sent. Always the
      # first message, however many sends lie between them.
      sig { returns(T.nilable(String)) }
      attr_accessor :parent_message_id

      # message.charged only: what the message was charged, in USD, channel cost plus
      # markup, for every segment. Omitted on every other sub-type, message.delivered
      # and message.failed included.
      sig { returns(T.nilable(Float)) }
      attr_accessor :price

      # A human-readable sentence for ReasonCode, for example "The recipient is not
      # registered on this channel". Omitted whenever reason_code is.
      sig { returns(T.nilable(String)) }
      attr_accessor :reason

      # Why the message reached this status, as a stable platform code such as
      # DELIVERY_007 or BUSINESS_003. Present on message.failed, message.filtered and
      # message.blocked; omitted on every status that needs no explanation. Switch on
      # this rather than on Reason: the code is stable, the wording may be improved. It
      # is the platform's classification of the outcome and never a carrier or vendor
      # code.
      sig { returns(T.nilable(String)) }
      attr_accessor :reason_code

      # message.scheduled only: why the message is held, either because you scheduled it
      # or because the recipient is inside a protected quiet-hours window. Omitted on
      # every other event, including message.cancelled — that is a property of the hold,
      # not of the cancellation, and repeating it there would read as "why was this
      # cancelled", which it does not answer.
      sig { returns(T.nilable(String)) }
      attr_accessor :schedule_reason

      # message.scheduled and message.cancelled only, in UTC (yyyy-MM-ddTHH:mm:ssZ): on
      # message.scheduled it is when the held message will be released for delivery, on
      # message.cancelled the release instant that was called off — the same instant,
      # before and after. A consumer that recorded a future send from the first event
      # has what it needs to un-record it from the second. Omitted on every other event.
      sig { returns(T.nilable(String)) }
      attr_accessor :scheduled_at

      # The units Price was charged for: SMS segments, the units of every content type
      # of an outbound RCS message, 1 on every other channel. Sent with price and
      # omitted with it or when not known.
      sig { returns(T.nilable(Integer)) }
      attr_accessor :segments

      # The Sent agent (Sent Agents) that sent this message, when one did. Not the RCS
      # agent_id above: that names the RCS sender agent, this names the autonomous agent
      # running on the account.
      sig { returns(T.nilable(String)) }
      attr_accessor :sent_agent_id

      # The conversation (agent × contact) the message belongs to, when a Sent agent
      # sent it.
      sig { returns(T.nilable(String)) }
      attr_accessor :sent_instance_id

      # The template the message was sent from, when it was sent from one.
      sig { returns(T.nilable(String)) }
      attr_accessor :template_id

      # Name of the template the message was sent from. Omitted when the message wasn't
      # template-based.
      sig { returns(T.nilable(String)) }
      attr_accessor :template_name

      # When the message reached the status this event reports, in UTC
      # (yyyy-MM-ddTHH:mm:ssZ).
      sig { returns(T.nilable(String)) }
      attr_reader :updated_at

      sig { params(updated_at: String).void }
      attr_writer :updated_at

      # Outbound lifecycle event or message charge. A positive inbound charge also
      # generates message.charged with status RECEIVED.
      sig do
        params(
          message_status: String,
          account_id: String,
          agent_id: T.nilable(String),
          body: T.nilable(String),
          channel: String,
          charge_id: T.nilable(String),
          currency: T.nilable(String),
          message_id: String,
          outbound_number: String,
          parent_message_id: T.nilable(String),
          price: T.nilable(Float),
          reason: T.nilable(String),
          reason_code: T.nilable(String),
          schedule_reason: T.nilable(String),
          scheduled_at: T.nilable(String),
          segments: T.nilable(Integer),
          sent_agent_id: T.nilable(String),
          sent_instance_id: T.nilable(String),
          template_id: T.nilable(String),
          template_name: T.nilable(String),
          updated_at: String
        ).returns(T.attached_class)
      end
      def self.new(
        # The status the message just reached, for example SENT, DELIVERED, or FAILED.
        # Sent means dispatched and delivered means confirmed, so treat them as distinct
        # outcomes.
        message_status:,
        # The account the message belongs to.
        account_id: nil,
        # The agent attributed to the send, when the send was attributed to one.
        agent_id: nil,
        # The rendered message body, as plain text. Sent as null when we aren't asserting
        # a body for this event. The field is always present, so read it and check for
        # null rather than checking whether the key exists. Truncated to 3072 characters.
        body: nil,
        # The channel the message went out on, for example sms or whatsapp. A message that
        # falls back to another channel reports the channel actually used.
        channel: nil,
        # message.charged only: the charge this event reports, stable across a redelivery
        # of it. A message can be charged more than once (a carrier-reported failure, then
        # the delivery of the attempt it was rerouted to), and each charge is its own
        # event with its own charge_id. Omitted on every other sub-type.
        charge_id: nil,
        # The currency of price: always USD. Sent with price and omitted without it.
        currency: nil,
        # The message this event describes. Stable across every event in the message's
        # lifecycle, so use it to correlate them.
        message_id: nil,
        # The recipient's number in E.164 format.
        outbound_number: nil,
        # When this message is another send of a message you sent earlier, the id of that
        # original message; omitted for every other message. The new send has its own
        # message_id, so this ties its events back to the message you sent. Always the
        # first message, however many sends lie between them.
        parent_message_id: nil,
        # message.charged only: what the message was charged, in USD, channel cost plus
        # markup, for every segment. Omitted on every other sub-type, message.delivered
        # and message.failed included.
        price: nil,
        # A human-readable sentence for ReasonCode, for example "The recipient is not
        # registered on this channel". Omitted whenever reason_code is.
        reason: nil,
        # Why the message reached this status, as a stable platform code such as
        # DELIVERY_007 or BUSINESS_003. Present on message.failed, message.filtered and
        # message.blocked; omitted on every status that needs no explanation. Switch on
        # this rather than on Reason: the code is stable, the wording may be improved. It
        # is the platform's classification of the outcome and never a carrier or vendor
        # code.
        reason_code: nil,
        # message.scheduled only: why the message is held, either because you scheduled it
        # or because the recipient is inside a protected quiet-hours window. Omitted on
        # every other event, including message.cancelled — that is a property of the hold,
        # not of the cancellation, and repeating it there would read as "why was this
        # cancelled", which it does not answer.
        schedule_reason: nil,
        # message.scheduled and message.cancelled only, in UTC (yyyy-MM-ddTHH:mm:ssZ): on
        # message.scheduled it is when the held message will be released for delivery, on
        # message.cancelled the release instant that was called off — the same instant,
        # before and after. A consumer that recorded a future send from the first event
        # has what it needs to un-record it from the second. Omitted on every other event.
        scheduled_at: nil,
        # The units Price was charged for: SMS segments, the units of every content type
        # of an outbound RCS message, 1 on every other channel. Sent with price and
        # omitted with it or when not known.
        segments: nil,
        # The Sent agent (Sent Agents) that sent this message, when one did. Not the RCS
        # agent_id above: that names the RCS sender agent, this names the autonomous agent
        # running on the account.
        sent_agent_id: nil,
        # The conversation (agent × contact) the message belongs to, when a Sent agent
        # sent it.
        sent_instance_id: nil,
        # The template the message was sent from, when it was sent from one.
        template_id: nil,
        # Name of the template the message was sent from. Omitted when the message wasn't
        # template-based.
        template_name: nil,
        # When the message reached the status this event reports, in UTC
        # (yyyy-MM-ddTHH:mm:ssZ).
        updated_at: nil
      )
      end

      sig do
        override.returns(
          {
            message_status: String,
            account_id: String,
            agent_id: T.nilable(String),
            body: T.nilable(String),
            channel: String,
            charge_id: T.nilable(String),
            currency: T.nilable(String),
            message_id: String,
            outbound_number: String,
            parent_message_id: T.nilable(String),
            price: T.nilable(Float),
            reason: T.nilable(String),
            reason_code: T.nilable(String),
            schedule_reason: T.nilable(String),
            scheduled_at: T.nilable(String),
            segments: T.nilable(Integer),
            sent_agent_id: T.nilable(String),
            sent_instance_id: T.nilable(String),
            template_id: T.nilable(String),
            template_name: T.nilable(String),
            updated_at: String
          }
        )
      end
      def to_hash
      end
    end
  end
end
