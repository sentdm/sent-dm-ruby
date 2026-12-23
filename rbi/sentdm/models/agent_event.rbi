# typed: strong

module Sentdm
  module Models
    class AgentEvent < Sentdm::Internal::Type::BaseModel
      OrHash =
        T.type_alias { T.any(Sentdm::AgentEvent, Sentdm::Internal::AnyHash) }

      # The specific event within the family, for example message.delivered,
      # message.received or contact.opt_out. Absent on events that have no subtype, so
      # treat it as optional.
      sig { returns(T.nilable(String)) }
      attr_accessor :event

      # The event family, for example message, templates or contact. Route on this
      # first, then on event for the specific change.
      sig { returns(T.nilable(String)) }
      attr_reader :field

      sig { params(field: String).void }
      attr_writer :field

      # Body of an agent.\* webhook (Sent Agents). The event is the agent service's own
      # record, forwarded without renaming: EventId is its id, so a subscriber can
      # dedupe a redelivery.
      sig { returns(T.nilable(Sentdm::AgentEventPayload)) }
      attr_reader :payload

      sig { params(payload: T.nilable(Sentdm::AgentEventPayload::OrHash)).void }
      attr_writer :payload

      # Groups every delivery that came from one action, so a subscriber can batch
      # without the feed having to send an aggregate event that averages several states.
      # Omitted on families that do not set it.
      sig { returns(T.nilable(String)) }
      attr_accessor :request_id

      # When Sent emitted the event, in UTC (yyyy-MM-ddTHH:mm:ssZ). This is the emission
      # time, not the time the underlying change happened. Use the timestamp inside the
      # payload for the latter.
      sig { returns(T.nilable(String)) }
      attr_reader :timestamp

      sig { params(timestamp: String).void }
      attr_writer :timestamp

      # The envelope Sent POSTs to a subscribed webhook endpoint. Every event shares
      # this shape and varies only in Payload.
      sig do
        params(
          event: T.nilable(String),
          field: String,
          payload: T.nilable(Sentdm::AgentEventPayload::OrHash),
          request_id: T.nilable(String),
          timestamp: String
        ).returns(T.attached_class)
      end
      def self.new(
        # The specific event within the family, for example message.delivered,
        # message.received or contact.opt_out. Absent on events that have no subtype, so
        # treat it as optional.
        event: nil,
        # The event family, for example message, templates or contact. Route on this
        # first, then on event for the specific change.
        field: nil,
        # Body of an agent.\* webhook (Sent Agents). The event is the agent service's own
        # record, forwarded without renaming: EventId is its id, so a subscriber can
        # dedupe a redelivery.
        payload: nil,
        # Groups every delivery that came from one action, so a subscriber can batch
        # without the feed having to send an aggregate event that averages several states.
        # Omitted on families that do not set it.
        request_id: nil,
        # When Sent emitted the event, in UTC (yyyy-MM-ddTHH:mm:ssZ). This is the emission
        # time, not the time the underlying change happened. Use the timestamp inside the
        # payload for the latter.
        timestamp: nil
      )
      end

      sig do
        override.returns(
          {
            event: T.nilable(String),
            field: String,
            payload: T.nilable(Sentdm::AgentEventPayload),
            request_id: T.nilable(String),
            timestamp: String
          }
        )
      end
      def to_hash
      end
    end
  end
end
