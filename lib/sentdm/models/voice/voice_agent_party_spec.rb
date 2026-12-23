# frozen_string_literal: true

module Sentdm
  module Models
    module Voice
      class VoiceAgentPartySpec < Sentdm::Internal::Type::BaseModel
        # @!attribute kind
        #   number, user or agent.
        #
        #   @return [String]
        required :kind, String

        # @!attribute value
        #   The E.164 number, the app user's identity, or the agent id (agent\_…).
        #
        #   @return [String]
        required :value, String

        # @!method initialize(kind:, value:)
        #   @param kind [String] number, user or agent.
        #
        #   @param value [String] The E.164 number, the app user's identity, or the agent id (agent\_…).
      end
    end

    VoiceAgentPartySpec = Voice::VoiceAgentPartySpec
  end
end
