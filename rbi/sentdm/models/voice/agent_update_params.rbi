# typed: strong

module Sentdm
  module Models
    module Voice
      class AgentUpdateParams < Sentdm::Internal::Type::BaseModel
        extend Sentdm::Internal::Type::RequestParameters::Converter
        include Sentdm::Internal::Type::RequestParameters

        OrHash = T.type_alias { T.any(Sentdm::Voice::AgentUpdateParams, Sentdm::Internal::AnyHash) }

        sig { returns(String) }
        attr_accessor :id

        # Audio sessions: { sample_rate }; null restores the default.
        sig { returns(T.nilable(T.any(Sentdm::Voice::VoiceAgentAudioSpec, T.anything))) }
        attr_accessor :audio

        # A new fallback party, or null for none.
        sig { returns(T.nilable(T.any(Sentdm::Voice::VoiceAgentPartySpec, T.anything))) }
        attr_accessor :fallback

        # A new greeting, or null for none.
        sig { returns(T.nilable(String)) }
        attr_accessor :greeting

        # The whole limits object; null restores the defaults.
        sig { returns(T.nilable(T.any(Sentdm::Voice::VoiceAgentLimitsSpec, T.anything))) }
        attr_accessor :limits

        # A new name, 1 to 100 characters.
        sig { returns(T.nilable(String)) }
        attr_reader :name

        sig { params(name: String).void }
        attr_writer :name

        # Set to true to simulate this change. Validation can read live data. Rate limits
        # and replay handling still apply.
        sig { returns(T.nilable(T::Boolean)) }
        attr_reader :sandbox

        sig { params(sandbox: T::Boolean).void }
        attr_writer :sandbox

        # text or audio. Changing it drops the settings the other type cannot have
        # (speech, audio, greeting) unless the body sends them.
        sig { returns(T.nilable(Sentdm::Voice::AgentUpdateParams::SessionType::OrSymbol)) }
        attr_reader :session_type

        sig { params(session_type: Sentdm::Voice::AgentUpdateParams::SessionType::OrSymbol).void }
        attr_writer :session_type

        # Text sessions: { setting, voice, language }, replaced whole; null restores the
        # defaults.
        sig { returns(T.nilable(T.any(Sentdm::Voice::VoiceAgentSpeechSpec, T.anything))) }
        attr_accessor :speech

        # The whole list of tools; null restores the default.
        sig { returns(T.nilable(T::Array[String])) }
        attr_accessor :tools

        # The whole transcripts object; null restores the defaults.
        sig { returns(T.nilable(T.any(Sentdm::Voice::VoiceAgentTranscriptsSpec, T.anything))) }
        attr_accessor :transcripts

        # The whole list of parties; null clears it.
        sig { returns(T.nilable(T::Array[Sentdm::Voice::VoiceAgentPartySpec])) }
        attr_accessor :transfer_targets

        # A new wss:// URL, or null for an agent that dials in.
        sig { returns(T.nilable(String)) }
        attr_accessor :websocket_url

        sig { returns(T.nilable(String)) }
        attr_reader :idempotency_key

        sig { params(idempotency_key: String).void }
        attr_writer :idempotency_key

        sig { returns(T.nilable(String)) }
        attr_reader :x_profile_id

        sig { params(x_profile_id: String).void }
        attr_writer :x_profile_id

        sig do
          params(
            id: String,
            audio: T.nilable(T.any(Sentdm::Voice::VoiceAgentAudioSpec::OrHash, T.anything)),
            fallback: T.nilable(T.any(Sentdm::Voice::VoiceAgentPartySpec::OrHash, T.anything)),
            greeting: T.nilable(String),
            limits: T.nilable(T.any(Sentdm::Voice::VoiceAgentLimitsSpec::OrHash, T.anything)),
            name: String,
            sandbox: T::Boolean,
            session_type: Sentdm::Voice::AgentUpdateParams::SessionType::OrSymbol,
            speech: T.nilable(T.any(Sentdm::Voice::VoiceAgentSpeechSpec::OrHash, T.anything)),
            tools: T.nilable(T::Array[String]),
            transcripts: T.nilable(T.any(Sentdm::Voice::VoiceAgentTranscriptsSpec::OrHash, T.anything)),
            transfer_targets: T.nilable(T::Array[Sentdm::Voice::VoiceAgentPartySpec::OrHash]),
            websocket_url: T.nilable(String),
            idempotency_key: String,
            x_profile_id: String,
            request_options: Sentdm::RequestOptions::OrHash
          )
            .returns(T.attached_class)
        end
        def self.new(
          id:,
          # Audio sessions: { sample_rate }; null restores the default.
        audio: nil,
          # A new fallback party, or null for none.
        fallback: nil,
          # A new greeting, or null for none.
        greeting: nil,
          # The whole limits object; null restores the defaults.
        limits: nil,
          # A new name, 1 to 100 characters.
        name: nil,
          # Set to true to simulate this change. Validation can read live data. Rate limits
        # and replay handling still apply.
        sandbox: nil,
          # text or audio. Changing it drops the settings the other type cannot have
        # (speech, audio, greeting) unless the body sends them.
        session_type: nil,
          # Text sessions: { setting, voice, language }, replaced whole; null restores the
        # defaults.
        speech: nil,
          # The whole list of tools; null restores the default.
        tools: nil,
          # The whole transcripts object; null restores the defaults.
        transcripts: nil,
          # The whole list of parties; null clears it.
        transfer_targets: nil,
          # A new wss:// URL, or null for an agent that dials in.
        websocket_url: nil,
          idempotency_key: nil,
          x_profile_id: nil,
          request_options: {}
        ); end

        sig do
          override
            .returns(
              {
                id: String,
                audio: T.nilable(T.any(Sentdm::Voice::VoiceAgentAudioSpec, T.anything)),
                fallback: T.nilable(T.any(Sentdm::Voice::VoiceAgentPartySpec, T.anything)),
                greeting: T.nilable(String),
                limits: T.nilable(T.any(Sentdm::Voice::VoiceAgentLimitsSpec, T.anything)),
                name: String,
                sandbox: T::Boolean,
                session_type: Sentdm::Voice::AgentUpdateParams::SessionType::OrSymbol,
                speech: T.nilable(T.any(Sentdm::Voice::VoiceAgentSpeechSpec, T.anything)),
                tools: T.nilable(T::Array[String]),
                transcripts: T.nilable(T.any(Sentdm::Voice::VoiceAgentTranscriptsSpec, T.anything)),
                transfer_targets: T.nilable(T::Array[Sentdm::Voice::VoiceAgentPartySpec]),
                websocket_url: T.nilable(String),
                idempotency_key: String,
                x_profile_id: String,
                request_options: Sentdm::RequestOptions
              }
            )
        end
        def to_hash; end

        # Audio sessions: { sample_rate }; null restores the default.
        module Audio
          extend Sentdm::Internal::Type::Union

          Variants = T.type_alias { T.nilable(T.any(Sentdm::Voice::VoiceAgentAudioSpec, T.anything)) }

          sig { override.returns(T::Array[Sentdm::Voice::AgentUpdateParams::Audio::Variants]) }
          def self.variants; end
        end

        # A new fallback party, or null for none.
        module Fallback
          extend Sentdm::Internal::Type::Union

          Variants = T.type_alias { T.nilable(T.any(Sentdm::Voice::VoiceAgentPartySpec, T.anything)) }

          sig { override.returns(T::Array[Sentdm::Voice::AgentUpdateParams::Fallback::Variants]) }
          def self.variants; end
        end

        # The whole limits object; null restores the defaults.
        module Limits
          extend Sentdm::Internal::Type::Union

          Variants = T.type_alias { T.nilable(T.any(Sentdm::Voice::VoiceAgentLimitsSpec, T.anything)) }

          sig { override.returns(T::Array[Sentdm::Voice::AgentUpdateParams::Limits::Variants]) }
          def self.variants; end
        end

        # text or audio. Changing it drops the settings the other type cannot have
        # (speech, audio, greeting) unless the body sends them.
        module SessionType
          extend Sentdm::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, Sentdm::Voice::AgentUpdateParams::SessionType) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          TEXT = T.let(:text, Sentdm::Voice::AgentUpdateParams::SessionType::TaggedSymbol)
          AUDIO = T.let(:audio, Sentdm::Voice::AgentUpdateParams::SessionType::TaggedSymbol)

          sig { override.returns(T::Array[Sentdm::Voice::AgentUpdateParams::SessionType::TaggedSymbol]) }
          def self.values; end
        end

        # Text sessions: { setting, voice, language }, replaced whole; null restores the
        # defaults.
        module Speech
          extend Sentdm::Internal::Type::Union

          Variants = T.type_alias { T.nilable(T.any(Sentdm::Voice::VoiceAgentSpeechSpec, T.anything)) }

          sig { override.returns(T::Array[Sentdm::Voice::AgentUpdateParams::Speech::Variants]) }
          def self.variants; end
        end

        # The whole transcripts object; null restores the defaults.
        module Transcripts
          extend Sentdm::Internal::Type::Union

          Variants = T.type_alias { T.nilable(T.any(Sentdm::Voice::VoiceAgentTranscriptsSpec, T.anything)) }

          sig { override.returns(T::Array[Sentdm::Voice::AgentUpdateParams::Transcripts::Variants]) }
          def self.variants; end
        end
      end
    end
  end
end
