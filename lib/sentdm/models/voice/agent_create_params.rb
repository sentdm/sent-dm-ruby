# frozen_string_literal: true

module Sentdm
  module Models
    module Voice
      # @see Sentdm::Resources::Voice::Agents#create
      class AgentCreateParams < Sentdm::Internal::Type::BaseModel
        extend Sentdm::Internal::Type::RequestParameters::Converter
        include Sentdm::Internal::Type::RequestParameters

        # @!attribute audio
        #   Audio sessions only: the sound format.
        #
        #   @return [Sentdm::Models::Voice::VoiceAgentAudioSpec, Object, nil]
        optional :audio, union: -> { Sentdm::Voice::AgentCreateParams::Audio }, nil?: true

        # @!attribute fallback
        #   Who takes the call when the agent cannot: a phone number (kind: number). Omit it
        #   and such a call hangs up.
        #
        #   @return [Sentdm::Models::Voice::VoiceAgentPartySpec, Object, nil]
        optional :fallback, union: -> { Sentdm::Voice::AgentCreateParams::Fallback }, nil?: true

        # @!attribute greeting
        #   Text sessions only: what the caller hears as soon as the call is answered,
        #   before the agent's first turn. 1 to 4,096 characters. Omit it and the agent
        #   speaks first.
        #
        #   @return [String, nil]
        optional :greeting, String, nil?: true

        # @!attribute limits
        #
        #   @return [Sentdm::Models::Voice::VoiceAgentLimitsSpec, Object, nil]
        optional :limits, union: -> { Sentdm::Voice::AgentCreateParams::Limits }, nil?: true

        # @!attribute name
        #   A name for your own reference, 1 to 100 characters.
        #
        #   @return [String, nil]
        optional :name, String

        # @!attribute sandbox
        #   Set to true to simulate this change. Validation can read live data. Rate limits
        #   and replay handling still apply.
        #
        #   @return [Boolean, nil]
        optional :sandbox, Sentdm::Internal::Type::Boolean

        # @!attribute session_type
        #   text: Sent turns the caller's speech into text and the agent's text into speech,
        #   so the agent exchanges text frames. audio: the agent receives and sends the
        #   sound itself.
        #
        #   @return [Symbol, Sentdm::Models::Voice::AgentCreateParams::SessionType, nil]
        optional :session_type, enum: -> { Sentdm::Voice::AgentCreateParams::SessionType }

        # @!attribute speech
        #   Text sessions only: how the caller is spoken to and listened to.
        #
        #   @return [Sentdm::Models::Voice::VoiceAgentSpeechSpec, Object, nil]
        optional :speech, union: -> { Sentdm::Voice::AgentCreateParams::Speech }, nil?: true

        # @!attribute tools
        #   What the agent may do to the call: any of transfer, hangup, send_dtmf and hold.
        #   Defaults to hangup and send_dtmf, plus transfer when transfer_targets has
        #   entries.
        #
        #   @return [Array<String>, nil]
        optional :tools, Sentdm::Internal::Type::ArrayOf[String], nil?: true

        # @!attribute transcripts
        #
        #   @return [Sentdm::Models::Voice::VoiceAgentTranscriptsSpec, Object, nil]
        optional :transcripts, union: -> { Sentdm::Voice::AgentCreateParams::Transcripts }, nil?: true

        # @!attribute transfer_targets
        #   Where the agent may transfer a call to, up to 20 parties: a phone number (kind:
        #   number, E.164), one of your app users (kind: user, the identity) or another of
        #   your agents (kind: agent, its id). The agent can only transfer to a party listed
        #   here.
        #
        #   @return [Array<Sentdm::Models::Voice::VoiceAgentPartySpec>, nil]
        optional :transfer_targets,
                 -> { Sentdm::Internal::Type::ArrayOf[Sentdm::Voice::VoiceAgentPartySpec] },
                 nil?: true

        # @!attribute websocket_url
        #   Where the gateway connects to the agent for each call: an absolute wss:// URL on
        #   a public host, at most 2,048 characters. The host is looked up when the agent is
        #   saved and must resolve to a public address. The handshake is signed with the
        #   agent's signing_secret. Leave it out and the agent dials in instead, connecting
        #   to the gateway with your API key.
        #
        #   @return [String, nil]
        optional :websocket_url, String, nil?: true

        # @!attribute idempotency_key
        #
        #   @return [String, nil]
        optional :idempotency_key, String

        # @!attribute x_profile_id
        #
        #   @return [String, nil]
        optional :x_profile_id, String

        # @!method initialize(audio: nil, fallback: nil, greeting: nil, limits: nil, name: nil, sandbox: nil, session_type: nil, speech: nil, tools: nil, transcripts: nil, transfer_targets: nil, websocket_url: nil, idempotency_key: nil, x_profile_id: nil, request_options: {})
        #   Some parameter documentations has been truncated, see
        #   {Sentdm::Models::Voice::AgentCreateParams} for more details.
        #
        #   @param audio [Sentdm::Models::Voice::VoiceAgentAudioSpec, Object, nil] Audio sessions only: the sound format.
        #
        #   @param fallback [Sentdm::Models::Voice::VoiceAgentPartySpec, Object, nil] Who takes the call when the agent cannot: a phone number (kind: number). Omit it
        #
        #   @param greeting [String, nil] Text sessions only: what the caller hears as soon as the call is answered, befor
        #
        #   @param limits [Sentdm::Models::Voice::VoiceAgentLimitsSpec, Object, nil]
        #
        #   @param name [String] A name for your own reference, 1 to 100 characters.
        #
        #   @param sandbox [Boolean] Set to true to simulate this change. Validation can read live data. Rate limits
        #
        #   @param session_type [Symbol, Sentdm::Models::Voice::AgentCreateParams::SessionType] text: Sent turns the caller's speech into text and the agent's text into speech,
        #
        #   @param speech [Sentdm::Models::Voice::VoiceAgentSpeechSpec, Object, nil] Text sessions only: how the caller is spoken to and listened to.
        #
        #   @param tools [Array<String>, nil] What the agent may do to the call: any of transfer, hangup, send_dtmf and
        #
        #   @param transcripts [Sentdm::Models::Voice::VoiceAgentTranscriptsSpec, Object, nil]
        #
        #   @param transfer_targets [Array<Sentdm::Models::Voice::VoiceAgentPartySpec>, nil] Where the agent may transfer a call to, up to 20 parties: a phone number (kind:
        #
        #   @param websocket_url [String, nil] Where the gateway connects to the agent for each call: an absolute wss:// URL on
        #
        #   @param idempotency_key [String]
        #
        #   @param x_profile_id [String]
        #
        #   @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}]

        # Audio sessions only: the sound format.
        module Audio
          extend Sentdm::Internal::Type::Union

          variant -> { Sentdm::Voice::VoiceAgentAudioSpec }

          variant Sentdm::Internal::Type::Unknown

          # @!method self.variants
          #   @return [Array(Sentdm::Models::Voice::VoiceAgentAudioSpec, Object)]
        end

        # Who takes the call when the agent cannot: a phone number (kind: number). Omit it
        # and such a call hangs up.
        module Fallback
          extend Sentdm::Internal::Type::Union

          variant -> { Sentdm::Voice::VoiceAgentPartySpec }

          variant Sentdm::Internal::Type::Unknown

          # @!method self.variants
          #   @return [Array(Sentdm::Models::Voice::VoiceAgentPartySpec, Object)]
        end

        module Limits
          extend Sentdm::Internal::Type::Union

          variant -> { Sentdm::Voice::VoiceAgentLimitsSpec }

          variant Sentdm::Internal::Type::Unknown

          # @!method self.variants
          #   @return [Array(Sentdm::Models::Voice::VoiceAgentLimitsSpec, Object)]
        end

        # text: Sent turns the caller's speech into text and the agent's text into speech,
        # so the agent exchanges text frames. audio: the agent receives and sends the
        # sound itself.
        module SessionType
          extend Sentdm::Internal::Type::Enum

          TEXT = :text
          AUDIO = :audio

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # Text sessions only: how the caller is spoken to and listened to.
        module Speech
          extend Sentdm::Internal::Type::Union

          variant -> { Sentdm::Voice::VoiceAgentSpeechSpec }

          variant Sentdm::Internal::Type::Unknown

          # @!method self.variants
          #   @return [Array(Sentdm::Models::Voice::VoiceAgentSpeechSpec, Object)]
        end

        module Transcripts
          extend Sentdm::Internal::Type::Union

          variant -> { Sentdm::Voice::VoiceAgentTranscriptsSpec }

          variant Sentdm::Internal::Type::Unknown

          # @!method self.variants
          #   @return [Array(Sentdm::Models::Voice::VoiceAgentTranscriptsSpec, Object)]
        end
      end
    end
  end
end
