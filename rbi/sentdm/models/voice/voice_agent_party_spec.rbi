# typed: strong

module Sentdm
  module Models
    VoiceAgentPartySpec = Voice::VoiceAgentPartySpec

    module Voice
      class VoiceAgentPartySpec < Sentdm::Internal::Type::BaseModel
        OrHash = T.type_alias { T.any(Sentdm::Voice::VoiceAgentPartySpec, Sentdm::Internal::AnyHash) }

        # number, user or agent.
        sig { returns(String) }
        attr_accessor :kind

        # The E.164 number, the app user's identity, or the agent id (agent\_…).
        sig { returns(String) }
        attr_accessor :value

        sig { params(kind: String, value: String).returns(T.attached_class) }
        def self.new(
          # number, user or agent.
        kind:,
          # The E.164 number, the app user's identity, or the agent id (agent\_…).
        value:
        ); end

        sig { override.returns({kind: String, value: String}) }
        def to_hash; end
      end
    end
  end
end
