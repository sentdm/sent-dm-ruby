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
        #   Filter by direction: outbound, inbound. Trimmed and matched ignoring case.
        #
        #   @return [String, nil]
        optional :direction, String, nil?: true

        # @!attribute from
        #   Only calls started at or after this time (ISO 8601)
        #
        #   @return [Time, nil]
        optional :from, Time, nil?: true

        # @!attribute mode
        #   Filter by mode: inapp, agent. Trimmed and matched ignoring case.
        #
        #   @return [String, nil]
        optional :mode, String, nil?: true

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
        #   Filter by status: INITIATED, RINGING, ANSWERED, COMPLETED, FAILED, NO_ANSWER,
        #   REJECTED. Trimmed and matched ignoring case.
        #
        #   @return [String, nil]
        optional :status, String, nil?: true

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
        #   @param direction [String, nil] Filter by direction: outbound, inbound. Trimmed and matched ignoring case.
        #
        #   @param from [Time, nil] Only calls started at or after this time (ISO 8601)
        #
        #   @param mode [String, nil] Filter by mode: inapp, agent. Trimmed and matched ignoring case.
        #
        #   @param number [String, nil] Optional filter on the number that owns the call, one of your voice-enabled numb
        #
        #   @param page [Integer] Page number (1-indexed)
        #
        #   @param page_size [Integer] Number of items per page
        #
        #   @param status [String, nil] Filter by status: INITIATED, RINGING, ANSWERED, COMPLETED, FAILED, NO_ANSWER, RE
        #
        #   @param to [Time, nil] Only calls started at or before this time (ISO 8601)
        #
        #   @param x_profile_id [String]
        #
        #   @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}]
      end
    end
  end
end
