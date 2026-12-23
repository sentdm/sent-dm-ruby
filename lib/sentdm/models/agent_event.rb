# frozen_string_literal: true

module Sentdm
  module Models
    class AgentEvent < Sentdm::Internal::Type::BaseModel
      # @!attribute event
      #   The specific event within the family, for example message.delivered,
      #   message.received or contact.opt_out. Absent on events that have no subtype, so
      #   treat it as optional.
      #
      #   @return [String, nil]
      optional :event, String, nil?: true

      # @!attribute field
      #   The event family, for example message, templates or contact. Route on this
      #   first, then on event for the specific change.
      #
      #   @return [String, nil]
      optional :field, String

      # @!attribute payload
      #   The event-specific body.
      #
      #   @return [Sentdm::Models::AgentEventPayload, Object, nil]
      optional :payload, union: -> { Sentdm::AgentEvent::Payload }, nil?: true

      # @!attribute request_id
      #   Groups every delivery that came from one action, so a subscriber can batch
      #   without the feed having to send an aggregate event that averages several states.
      #   Omitted on families that do not set it.
      #
      #   @return [String, nil]
      optional :request_id, String, nil?: true

      # @!attribute timestamp
      #   When Sent emitted the event, in UTC (yyyy-MM-ddTHH:mm:ssZ). This is the emission
      #   time, not the time the underlying change happened. Use the timestamp inside the
      #   payload for the latter.
      #
      #   @return [String, nil]
      optional :timestamp, String

      # @!method initialize(event: nil, field: nil, payload: nil, request_id: nil, timestamp: nil)
      #   Some parameter documentations has been truncated, see
      #   {Sentdm::Models::AgentEvent} for more details.
      #
      #   The envelope Sent POSTs to a subscribed webhook endpoint. Every event shares
      #   this shape and varies only in Payload.
      #
      #   @param event [String, nil] The specific event within the family, for example message.delivered,
      #
      #   @param field [String] The event family, for example message, templates or contact. Route on
      #
      #   @param payload [Sentdm::Models::AgentEventPayload, Object, nil] The event-specific body.
      #
      #   @param request_id [String, nil] Groups every delivery that came from one action, so a subscriber can batch witho
      #
      #   @param timestamp [String] When Sent emitted the event, in UTC (yyyy-MM-ddTHH:mm:ssZ). This is the emission

      # The event-specific body.
      #
      # @see Sentdm::Models::AgentEvent#payload
      module Payload
        extend Sentdm::Internal::Type::Union

        # Body of an agent.* webhook (Sent Agents). The event is the agent service's own record,
        # forwarded without renaming: EventId is its id, so a subscriber can dedupe a redelivery.
        variant -> { Sentdm::AgentEventPayload }

        variant Sentdm::Internal::Type::Unknown

        # @!method self.variants
        #   @return [Array(Sentdm::Models::AgentEventPayload, Object)]
      end
    end
  end
end
