# frozen_string_literal: true

module Sentdm
  module Models
    module Voice
      # @see Sentdm::Resources::Voice::Agents#update
      class AgentUpdateParams < Sentdm::Internal::Type::BaseModel
        extend Sentdm::Internal::Type::RequestParameters::Converter
        include Sentdm::Internal::Type::RequestParameters

        # @!attribute id
        #
        #   @return [String]
        required :id, String

        # @!attribute audio
        #   Audio sessions: { sample_rate }; null restores the default.
        #
        #   @return [Sentdm::Models::Voice::VoiceAgentAudioSpec, Object, nil]
        optional :audio, union: -> { Sentdm::Voice::AgentUpdateParams::Audio }, nil?: true

        # @!attribute fallback
        #   A new fallback party, or null for none.
        #
        #   @return [Sentdm::Models::Voice::VoiceAgentPartySpec, Object, nil]
        optional :fallback, union: -> { Sentdm::Voice::AgentUpdateParams::Fallback }, nil?: true

        # @!attribute greeting
        #   A new greeting, or null for none.
        #
        #   @return [String, nil]
        optional :greeting, String, nil?: true

        # @!attribute limits
        #   The whole limits object; null restores the defaults.
        #
        #   @return [Sentdm::Models::Voice::VoiceAgentLimitsSpec, Object, nil]
        optional :limits, union: -> { Sentdm::Voice::AgentUpdateParams::Limits }, nil?: true

        # @!attribute name
        #   A new name, 1 to 100 characters.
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
        #   text or audio. Changing it drops the settings the other type cannot have
        #   (speech, audio, greeting) unless the body sends them.
        #
        #   @return [Symbol, Sentdm::Models::Voice::AgentUpdateParams::SessionType, nil]
        optional :session_type, enum: -> { Sentdm::Voice::AgentUpdateParams::SessionType }

        # @!attribute speech
        #   Text sessions: { setting, voice, language }, replaced whole; null restores the
        #   defaults.
        #
        #   @return [Sentdm::Models::Voice::VoiceAgentSpeechSpec, Object, nil]
        optional :speech, union: -> { Sentdm::Voice::AgentUpdateParams::Speech }, nil?: true

        # @!attribute tools
        #   The whole list of tools; null restores the default.
        #
        #   @return [Array<String>, nil]
        optional :tools, Sentdm::Internal::Type::ArrayOf[String], nil?: true

        # @!attribute transcripts
        #   The whole transcripts object; null restores the defaults.
        #
        #   @return [Sentdm::Models::Voice::VoiceAgentTranscriptsSpec, Object, nil]
        optional :transcripts, union: -> { Sentdm::Voice::AgentUpdateParams::Transcripts }, nil?: true

        # @!attribute transfer_targets
        #   The whole list of parties; null clears it.
        #
        #   @return [Array<Sentdm::Models::Voice::VoiceAgentPartySpec>, nil]
        optional :transfer_targets,
                 -> { Sentdm::Internal::Type::ArrayOf[Sentdm::Voice::VoiceAgentPartySpec] },
                 nil?: true

        # @!attribute websocket_url
        #   A new wss:// URL, or null for an agent that dials in.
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

        # @!method initialize(id:, audio: nil, fallback: nil, greeting: nil, limits: nil, name: nil, sandbox: nil, session_type: nil, speech: nil, tools: nil, transcripts: nil, transfer_targets: nil, websocket_url: nil, idempotency_key: nil, x_profile_id: nil, request_options: {})
        #   Some parameter documentations has been truncated, see
        #   {Sentdm::Models::Voice::AgentUpdateParams} for more details.
        #
        #   @param id [String]
        #
        #   @param audio [Sentdm::Models::Voice::VoiceAgentAudioSpec, Object, nil] Audio sessions: { sample_rate }; null restores the default.
        #
        #   @param fallback [Sentdm::Models::Voice::VoiceAgentPartySpec, Object, nil] A new fallback party, or null for none.
        #
        #   @param greeting [String, nil] A new greeting, or null for none.
        #
        #   @param limits [Sentdm::Models::Voice::VoiceAgentLimitsSpec, Object, nil] The whole limits object; null restores the defaults.
        #
        #   @param name [String] A new name, 1 to 100 characters.
        #
        #   @param sandbox [Boolean] Set to true to simulate this change. Validation can read live data. Rate limits
        #
        #   @param session_type [Symbol, Sentdm::Models::Voice::AgentUpdateParams::SessionType] text or audio. Changing it drops the settings the other type cannot have (speech
        #
        #   @param speech [Sentdm::Models::Voice::VoiceAgentSpeechSpec, Object, nil] Text sessions: { setting, voice, language }, replaced whole; null restores the d
        #
        #   @param tools [Array<String>, nil] The whole list of tools; null restores the default.
        #
        #   @param transcripts [Sentdm::Models::Voice::VoiceAgentTranscriptsSpec, Object, nil] The whole transcripts object; null restores the defaults.
        #
        #   @param transfer_targets [Array<Sentdm::Models::Voice::VoiceAgentPartySpec>, nil] The whole list of parties; null clears it.
        #
        #   @param websocket_url [String, nil] A new wss:// URL, or null for an agent that dials in.
        #
        #   @param idempotency_key [String]
        #
        #   @param x_profile_id [String]
        #
        #   @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}]

        # Audio sessions: { sample_rate }; null restores the default.
        module Audio
          extend Sentdm::Internal::Type::Union

          variant -> { Sentdm::Voice::VoiceAgentAudioSpec }

          variant Sentdm::Internal::Type::Unknown

          # @!method self.variants
          #   @return [Array(Sentdm::Models::Voice::VoiceAgentAudioSpec, Object)]
        end

        # A new fallback party, or null for none.
        module Fallback
          extend Sentdm::Internal::Type::Union

          variant -> { Sentdm::Voice::VoiceAgentPartySpec }

          variant Sentdm::Internal::Type::Unknown

          # @!method self.variants
          #   @return [Array(Sentdm::Models::Voice::VoiceAgentPartySpec, Object)]
        end

        # The whole limits object; null restores the defaults.
        module Limits
          extend Sentdm::Internal::Type::Union

          variant -> { Sentdm::Voice::VoiceAgentLimitsSpec }

          variant Sentdm::Internal::Type::Unknown

          # @!method self.variants
          #   @return [Array(Sentdm::Models::Voice::VoiceAgentLimitsSpec, Object)]
        end

        # text or audio. Changing it drops the settings the other type cannot have
        # (speech, audio, greeting) unless the body sends them.
        module SessionType
          extend Sentdm::Internal::Type::Enum

          TEXT = :text
          AUDIO = :audio

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # Text sessions: { setting, voice, language }, replaced whole; null restores the
        # defaults.
        module Speech
          extend Sentdm::Internal::Type::Union

          variant -> { Sentdm::Voice::VoiceAgentSpeechSpec }

          variant Sentdm::Internal::Type::Unknown

          # @!method self.variants
          #   @return [Array(Sentdm::Models::Voice::VoiceAgentSpeechSpec, Object)]
        end

        # The whole transcripts object; null restores the defaults.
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
