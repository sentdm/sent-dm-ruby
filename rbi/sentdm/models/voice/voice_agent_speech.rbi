# typed: strong

module Sentdm
  module Models
    VoiceAgentSpeech = Voice::VoiceAgentSpeech

    module Voice
      class VoiceAgentSpeech < Sentdm::Internal::Type::BaseModel
        OrHash = T.type_alias { T.any(Sentdm::Voice::VoiceAgentSpeech, Sentdm::Internal::AnyHash) }

        sig { returns(T.nilable(String)) }
        attr_reader :language

        sig { params(language: String).void }
        attr_writer :language

        sig { returns(T.nilable(String)) }
        attr_reader :setting

        sig { params(setting: String).void }
        attr_writer :setting

        sig { returns(T.nilable(String)) }
        attr_reader :voice

        sig { params(voice: String).void }
        attr_writer :voice

        sig { params(language: String, setting: String, voice: String).returns(T.attached_class) }
        def self.new(language: nil, setting: nil, voice: nil); end

        sig { override.returns({language: String, setting: String, voice: String}) }
        def to_hash; end
      end
    end
  end
end
