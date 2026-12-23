# typed: strong

module Sentdm
  module Models
    module Voice
      class AgentCreateParams < Sentdm::Internal::Type::BaseModel
        extend Sentdm::Internal::Type::RequestParameters::Converter
        include Sentdm::Internal::Type::RequestParameters

        OrHash = T.type_alias { T.any(Sentdm::Voice::AgentCreateParams, Sentdm::Internal::AnyHash) }

        # Audio sessions only: the sound format.
        sig { returns(T.nilable(T.any(Sentdm::Voice::VoiceAgentAudioSpec, T.anything))) }
        attr_accessor :audio

        # Who takes the call when the agent cannot: a phone number (kind: number). Omit it
        # and such a call hangs up.
        sig { returns(T.nilable(T.any(Sentdm::Voice::VoiceAgentPartySpec, T.anything))) }
        attr_accessor :fallback

        # Text sessions only: what the caller hears as soon as the call is answered,
        # before the agent's first turn. 1 to 4,096 characters. Omit it and the agent
        # speaks first.
        sig { returns(T.nilable(String)) }
        attr_accessor :greeting

        sig { returns(T.nilable(T.any(Sentdm::Voice::VoiceAgentLimitsSpec, T.anything))) }
        attr_accessor :limits

        # A name for your own reference, 1 to 100 characters.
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

        # text: Sent turns the caller's speech into text and the agent's text into speech,
        # so the agent exchanges text frames. audio: the agent receives and sends the
        # sound itself.
        sig { returns(T.nilable(Sentdm::Voice::AgentCreateParams::SessionType::OrSymbol)) }
        attr_reader :session_type

        sig { params(session_type: Sentdm::Voice::AgentCreateParams::SessionType::OrSymbol).void }
        attr_writer :session_type

        # Text sessions only: how the caller is spoken to and listened to.
        sig { returns(T.nilable(T.any(Sentdm::Voice::VoiceAgentSpeechSpec, T.anything))) }
        attr_accessor :speech

        # What the agent may do to the call: any of transfer, hangup, send_dtmf and hold.
        # Defaults to hangup and send_dtmf, plus transfer when transfer_targets has
        # entries.
        sig { returns(T.nilable(T::Array[String])) }
        attr_accessor :tools

        sig { returns(T.nilable(T.any(Sentdm::Voice::VoiceAgentTranscriptsSpec, T.anything))) }
        attr_accessor :transcripts

        # Where the agent may transfer a call to, up to 20 parties: a phone number (kind:
        # number, E.164), one of your app users (kind: user, the identity) or another of
        # your agents (kind: agent, its id). The agent can only transfer to a party listed
        # here.
        sig { returns(T.nilable(T::Array[Sentdm::Voice::VoiceAgentPartySpec])) }
        attr_accessor :transfer_targets

        # Where the gateway connects to the agent for each call: an absolute wss:// URL on
        # a public host, at most 2,048 characters. The host is looked up when the agent is
        # saved and must resolve to a public address. The handshake is signed with the
        # agent's signing_secret. Leave it out and the agent dials in instead, connecting
        # to the gateway with your API key.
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
            audio: T.nilable(T.any(Sentdm::Voice::VoiceAgentAudioSpec::OrHash, T.anything)),
            fallback: T.nilable(T.any(Sentdm::Voice::VoiceAgentPartySpec::OrHash, T.anything)),
            greeting: T.nilable(String),
            limits: T.nilable(T.any(Sentdm::Voice::VoiceAgentLimitsSpec::OrHash, T.anything)),
            name: String,
            sandbox: T::Boolean,
            session_type: Sentdm::Voice::AgentCreateParams::SessionType::OrSymbol,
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
          # Audio sessions only: the sound format.
        audio: nil,
          # Who takes the call when the agent cannot: a phone number (kind: number). Omit it
        # and such a call hangs up.
        fallback: nil,
          # Text sessions only: what the caller hears as soon as the call is answered,
        # before the agent's first turn. 1 to 4,096 characters. Omit it and the agent
        # speaks first.
        greeting: nil,
          limits: nil,
          # A name for your own reference, 1 to 100 characters.
        name: nil,
          # Set to true to simulate this change. Validation can read live data. Rate limits
        # and replay handling still apply.
        sandbox: nil,
          # text: Sent turns the caller's speech into text and the agent's text into speech,
        # so the agent exchanges text frames. audio: the agent receives and sends the
        # sound itself.
        session_type: nil,
          # Text sessions only: how the caller is spoken to and listened to.
        speech: nil,
          # What the agent may do to the call: any of transfer, hangup, send_dtmf and hold.
        # Defaults to hangup and send_dtmf, plus transfer when transfer_targets has
        # entries.
        tools: nil,
          transcripts: nil,
          # Where the agent may transfer a call to, up to 20 parties: a phone number (kind:
        # number, E.164), one of your app users (kind: user, the identity) or another of
        # your agents (kind: agent, its id). The agent can only transfer to a party listed
        # here.
        transfer_targets: nil,
          # Where the gateway connects to the agent for each call: an absolute wss:// URL on
        # a public host, at most 2,048 characters. The host is looked up when the agent is
        # saved and must resolve to a public address. The handshake is signed with the
        # agent's signing_secret. Leave it out and the agent dials in instead, connecting
        # to the gateway with your API key.
        websocket_url: nil,
          idempotency_key: nil,
          x_profile_id: nil,
          request_options: {}
        ); end

        sig do
          override
            .returns(
              {
                audio: T.nilable(T.any(Sentdm::Voice::VoiceAgentAudioSpec, T.anything)),
                fallback: T.nilable(T.any(Sentdm::Voice::VoiceAgentPartySpec, T.anything)),
                greeting: T.nilable(String),
                limits: T.nilable(T.any(Sentdm::Voice::VoiceAgentLimitsSpec, T.anything)),
                name: String,
                sandbox: T::Boolean,
                session_type: Sentdm::Voice::AgentCreateParams::SessionType::OrSymbol,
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

        # Audio sessions only: the sound format.
        module Audio
          extend Sentdm::Internal::Type::Union

          Variants = T.type_alias { T.nilable(T.any(Sentdm::Voice::VoiceAgentAudioSpec, T.anything)) }

          sig { override.returns(T::Array[Sentdm::Voice::AgentCreateParams::Audio::Variants]) }
          def self.variants; end
        end

        # Who takes the call when the agent cannot: a phone number (kind: number). Omit it
        # and such a call hangs up.
        module Fallback
          extend Sentdm::Internal::Type::Union

          Variants = T.type_alias { T.nilable(T.any(Sentdm::Voice::VoiceAgentPartySpec, T.anything)) }

          sig { override.returns(T::Array[Sentdm::Voice::AgentCreateParams::Fallback::Variants]) }
          def self.variants; end
        end

        module Limits
          extend Sentdm::Internal::Type::Union

          Variants = T.type_alias { T.nilable(T.any(Sentdm::Voice::VoiceAgentLimitsSpec, T.anything)) }

          sig { override.returns(T::Array[Sentdm::Voice::AgentCreateParams::Limits::Variants]) }
          def self.variants; end
        end

        # text: Sent turns the caller's speech into text and the agent's text into speech,
        # so the agent exchanges text frames. audio: the agent receives and sends the
        # sound itself.
        module SessionType
          extend Sentdm::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, Sentdm::Voice::AgentCreateParams::SessionType) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          TEXT = T.let(:text, Sentdm::Voice::AgentCreateParams::SessionType::TaggedSymbol)
          AUDIO = T.let(:audio, Sentdm::Voice::AgentCreateParams::SessionType::TaggedSymbol)

          sig { override.returns(T::Array[Sentdm::Voice::AgentCreateParams::SessionType::TaggedSymbol]) }
          def self.values; end
        end

        # Text sessions only: how the caller is spoken to and listened to.
        module Speech
          extend Sentdm::Internal::Type::Union

          Variants = T.type_alias { T.nilable(T.any(Sentdm::Voice::VoiceAgentSpeechSpec, T.anything)) }

          sig { override.returns(T::Array[Sentdm::Voice::AgentCreateParams::Speech::Variants]) }
          def self.variants; end
        end

        module Transcripts
          extend Sentdm::Internal::Type::Union

          Variants = T.type_alias { T.nilable(T.any(Sentdm::Voice::VoiceAgentTranscriptsSpec, T.anything)) }

          sig { override.returns(T::Array[Sentdm::Voice::AgentCreateParams::Transcripts::Variants]) }
          def self.variants; end
        end
      end
    end
  end
end
