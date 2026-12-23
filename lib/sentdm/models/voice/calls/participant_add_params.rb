# frozen_string_literal: true

module Sentdm
  module Models
    module Voice
      module Calls
        # @see Sentdm::Resources::Voice::Calls::Participants#add
        class ParticipantAddParams < Sentdm::Internal::Type::BaseModel
          extend Sentdm::Internal::Type::RequestParameters::Converter
          include Sentdm::Internal::Type::RequestParameters

          # @!attribute id
          #
          #   @return [String]
          required :id, String

          # @!attribute caller_id
          #   The number shown to a phone participant as the caller, in E.164 format. Must be
          #   one of your numbers. The call's owning number when omitted
          #
          #   @return [String, nil]
          optional :caller_id, String, nil?: true

          # @!attribute sandbox
          #   Set to true to simulate this change. Validation can read live data. Rate limits
          #   and replay handling still apply.
          #
          #   @return [Boolean, nil]
          optional :sandbox, Sentdm::Internal::Type::Boolean

          # @!attribute to
          #   A participant to add to a call
          #
          #   @return [Sentdm::Models::Voice::Calls::CallParticipantTarget::UnionMember0, Sentdm::Models::Voice::Calls::CallParticipantTarget::UnionMember1, nil]
          optional :to, union: -> { Sentdm::Voice::Calls::CallParticipantTarget }

          # @!attribute idempotency_key
          #
          #   @return [String, nil]
          optional :idempotency_key, String

          # @!attribute x_profile_id
          #
          #   @return [String, nil]
          optional :x_profile_id, String

          # @!method initialize(id:, caller_id: nil, sandbox: nil, to: nil, idempotency_key: nil, x_profile_id: nil, request_options: {})
          #   Some parameter documentations has been truncated, see
          #   {Sentdm::Models::Voice::Calls::ParticipantAddParams} for more details.
          #
          #   @param id [String]
          #
          #   @param caller_id [String, nil] The number shown to a phone participant as the caller, in E.164 format. Must be
          #
          #   @param sandbox [Boolean] Set to true to simulate this change. Validation can read live data. Rate limits
          #
          #   @param to [Sentdm::Models::Voice::Calls::CallParticipantTarget::UnionMember0, Sentdm::Models::Voice::Calls::CallParticipantTarget::UnionMember1] A participant to add to a call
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
