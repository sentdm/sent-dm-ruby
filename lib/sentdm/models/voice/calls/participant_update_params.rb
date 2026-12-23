# frozen_string_literal: true

module Sentdm
  module Models
    module Voice
      module Calls
        # @see Sentdm::Resources::Voice::Calls::Participants#update
        class ParticipantUpdateParams < Sentdm::Internal::Type::BaseModel
          extend Sentdm::Internal::Type::RequestParameters::Converter
          include Sentdm::Internal::Type::RequestParameters

          # @!attribute id
          #
          #   @return [String]
          required :id, String

          # @!attribute participant_id
          #
          #   @return [String]
          required :participant_id, String

          # @!attribute muted
          #   true to mute the participant, false to unmute them
          #
          #   @return [Boolean, nil]
          optional :muted, Sentdm::Internal::Type::Boolean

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

          # @!method initialize(id:, participant_id:, muted: nil, sandbox: nil, idempotency_key: nil, x_profile_id: nil, request_options: {})
          #   Some parameter documentations has been truncated, see
          #   {Sentdm::Models::Voice::Calls::ParticipantUpdateParams} for more details.
          #
          #   @param id [String]
          #
          #   @param participant_id [String]
          #
          #   @param muted [Boolean] true to mute the participant, false to unmute them
          #
          #   @param sandbox [Boolean] Set to true to simulate this change. Validation can read live data. Rate limits
          #
          #   @param idempotency_key [String]
          #
          #   @param x_profile_id [String]
          #
          #   @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}]
        end
      end
    end
  end
end
