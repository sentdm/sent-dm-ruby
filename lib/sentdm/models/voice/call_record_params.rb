# frozen_string_literal: true

module Sentdm
  module Models
    module Voice
      # @see Sentdm::Resources::Voice::Calls#record
      class CallRecordParams < Sentdm::Internal::Type::BaseModel
        extend Sentdm::Internal::Type::RequestParameters::Converter
        include Sentdm::Internal::Type::RequestParameters

        # @!attribute id
        #
        #   @return [String]
        required :id, String

        # @!attribute action
        #   start or stop, trimmed and matched ignoring case.
        #
        #   @return [Symbol, Sentdm::Models::Voice::CallRecordParams::Action, nil]
        optional :action, enum: -> { Sentdm::Voice::CallRecordParams::Action }

        # @!attribute sandbox
        #   Set to true to simulate this change. Validation can read live data. Rate limits
        #   and replay handling still apply.
        #
        #   @return [Boolean, nil]
        optional :sandbox, Sentdm::Internal::Type::Boolean

        # @!attribute idempotency_key
        #
        #   @return [String, nil]
        optional :idempotency_key, String

        # @!attribute x_profile_id
        #
        #   @return [String, nil]
        optional :x_profile_id, String

        # @!method initialize(id:, action: nil, sandbox: nil, idempotency_key: nil, x_profile_id: nil, request_options: {})
        #   Some parameter documentations has been truncated, see
        #   {Sentdm::Models::Voice::CallRecordParams} for more details.
        #
        #   @param id [String]
        #
        #   @param action [Symbol, Sentdm::Models::Voice::CallRecordParams::Action] start or stop, trimmed and matched ignoring case.
        #
        #   @param sandbox [Boolean] Set to true to simulate this change. Validation can read live data. Rate limits
        #
        #   @param idempotency_key [String]
        #
        #   @param x_profile_id [String]
        #
        #   @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}]

        # start or stop, trimmed and matched ignoring case.
        module Action
          extend Sentdm::Internal::Type::Enum

          START = :start
          STOP = :stop

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end
  end
end
