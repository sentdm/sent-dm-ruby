# frozen_string_literal: true

module Sentdm
  module Models
    module Voice
      # @see Sentdm::Resources::Voice::Calls#list
      class CallListParams < Sentdm::Internal::Type::BaseModel
        extend Sentdm::Internal::Type::RequestParameters::Converter
        include Sentdm::Internal::Type::RequestParameters

        # @!attribute agent_id
        #   Optional filter on the voice agent that answered the call, such as
        #   agent_9f2ab000-0000-4000-8000-000000000001
        #
        #   @return [String, nil]
        optional :agent_id, String, nil?: true

        # @!attribute direction
        #   Optional direction filter: outbound for calls placed from your app, inbound for
        #   calls to one of your numbers
        #
        #   @return [Symbol, Sentdm::Models::Voice::CallListParams::Direction, nil]
        optional :direction, enum: -> { Sentdm::Voice::CallListParams::Direction }

        # @!attribute from
        #   Only calls started at or after this time (ISO 8601)
        #
        #   @return [Time, nil]
        optional :from, Time, nil?: true

        # @!attribute mode
        #   Optional mode filter: inapp for calls routed by your number's callback URL,
        #   agent for calls one of your voice agents answered
        #
        #   @return [Symbol, Sentdm::Models::Voice::CallListParams::Mode, nil]
        optional :mode, enum: -> { Sentdm::Voice::CallListParams::Mode }

        # @!attribute number
        #   Optional filter on the number that owns the call, one of your voice-enabled
        #   numbers in E.164 format
        #
        #   @return [String, nil]
        optional :number, String, nil?: true

        # @!attribute page
        #   Page number (1-indexed)
        #
        #   @return [Integer, nil]
        optional :page, Integer

        # @!attribute page_size
        #   Number of items per page
        #
        #   @return [Integer, nil]
        optional :page_size, Integer

        # @!attribute status
        #   Optional status filter: initiated, ringing, answered, completed, failed,
        #   no_answer or rejected
        #
        #   @return [Symbol, Sentdm::Models::Voice::CallListParams::Status, nil]
        optional :status, enum: -> { Sentdm::Voice::CallListParams::Status }

        # @!attribute to
        #   Only calls started at or before this time (ISO 8601)
        #
        #   @return [Time, nil]
        optional :to, Time, nil?: true

        # @!attribute x_profile_id
        #
        #   @return [String, nil]
        optional :x_profile_id, String

        # @!method initialize(agent_id: nil, direction: nil, from: nil, mode: nil, number: nil, page: nil, page_size: nil, status: nil, to: nil, x_profile_id: nil, request_options: {})
        #   Some parameter documentations has been truncated, see
        #   {Sentdm::Models::Voice::CallListParams} for more details.
        #
        #   @param agent_id [String, nil] Optional filter on the voice agent that answered the call, such as agent_9f2ab00
        #
        #   @param direction [Symbol, Sentdm::Models::Voice::CallListParams::Direction] Optional direction filter: outbound for calls placed from your app, inbound for
        #
        #   @param from [Time, nil] Only calls started at or after this time (ISO 8601)
        #
        #   @param mode [Symbol, Sentdm::Models::Voice::CallListParams::Mode] Optional mode filter: inapp for calls routed by your number's callback URL, agen
        #
        #   @param number [String, nil] Optional filter on the number that owns the call, one of your voice-enabled numb
        #
        #   @param page [Integer] Page number (1-indexed)
        #
        #   @param page_size [Integer] Number of items per page
        #
        #   @param status [Symbol, Sentdm::Models::Voice::CallListParams::Status] Optional status filter: initiated, ringing, answered, completed, failed, no_answ
        #
        #   @param to [Time, nil] Only calls started at or before this time (ISO 8601)
        #
        #   @param x_profile_id [String]
        #
        #   @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}]

        # Optional direction filter: outbound for calls placed from your app, inbound for
        # calls to one of your numbers
        module Direction
          extend Sentdm::Internal::Type::Enum

          OUTBOUND = :outbound
          INBOUND = :inbound

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # Optional mode filter: inapp for calls routed by your number's callback URL,
        # agent for calls one of your voice agents answered
        module Mode
          extend Sentdm::Internal::Type::Enum

          INAPP = :inapp
          AGENT = :agent

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # Optional status filter: initiated, ringing, answered, completed, failed,
        # no_answer or rejected
        module Status
          extend Sentdm::Internal::Type::Enum

          INITIATED = :INITIATED
          RINGING = :RINGING
          ANSWERED = :ANSWERED
          COMPLETED = :COMPLETED
          FAILED = :FAILED
          NO_ANSWER = :NO_ANSWER
          REJECTED = :REJECTED

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
