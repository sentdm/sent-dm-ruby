# typed: strong

module Sentdm
  module Models
    VoiceAgentPartySpec = Voice::VoiceAgentPartySpec

    module Voice
      class VoiceAgentPartySpec < Sentdm::Internal::Type::BaseModel
        OrHash = T.type_alias { T.any(Sentdm::Voice::VoiceAgentPartySpec, Sentdm::Internal::AnyHash) }

        # number, user or agent.
        sig { returns(T.nilable(String)) }
        attr_accessor :kind

        # The E.164 number, the app user's identity, or the agent id (agent\_…).
        sig { returns(T.nilable(String)) }
        attr_accessor :value

        sig { params(kind: T.nilable(String), value: T.nilable(String)).returns(T.attached_class) }
        def self.new(
          # number, user or agent.
        kind: nil,
          # The E.164 number, the app user's identity, or the agent id (agent\_…).
        value: nil
        ); end

        sig { override.returns({kind: T.nilable(String), value: T.nilable(String)}) }
        def to_hash; end
      end
    end
  end
end
