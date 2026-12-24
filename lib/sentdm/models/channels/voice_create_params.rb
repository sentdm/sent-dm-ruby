# frozen_string_literal: true

module Sentdm
  module Models
    module Channels
      # @see Sentdm::Resources::Channels::Voice#create
      class VoiceCreateParams < Sentdm::Internal::Type::BaseModel
        extend Sentdm::Internal::Type::RequestParameters::Converter
        include Sentdm::Internal::Type::RequestParameters

        # @!attribute body
        #   Turns phone calls on for a number: one you already hold, or a new one.
        #
        #   Voice is per number the way SMS is per market: each number you hold can carry
        #   calls on its own, and each has its own callback URL, where Sent asks what to do
        #   with every call on it, or a voice agent that answers calls to it. The first
        #   number you turn voice on for becomes the line app-originated calls are placed
        #   from when a voice token names no number.
        #
        #   Send number to add calls to a number you already hold, or leave it out to be
        #   given a new US number — optionally in a particular area_code. The two are
        #   alternatives, not a pair.
        #
        #   @return [Sentdm::Models::Channels::VoiceCreateParams::Body]
        required :body, -> { Sentdm::Channels::VoiceCreateParams::Body }

        # @!attribute idempotency_key
        #
        #   @return [String, nil]
        optional :idempotency_key, String

        # @!attribute x_profile_id
        #
        #   @return [String, nil]
        optional :x_profile_id, String

        # @!method initialize(body:, idempotency_key: nil, x_profile_id: nil, request_options: {})
        #   Some parameter documentations has been truncated, see
        #   {Sentdm::Models::Channels::VoiceCreateParams} for more details.
        #
        #   @param body [Sentdm::Models::Channels::VoiceCreateParams::Body] Turns phone calls on for a number: one you already hold, or a new one.
        #
        #   @param idempotency_key [String]
        #
        #   @param x_profile_id [String]
        #
        #   @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}]

        class Body < Sentdm::Models::MutationRequest
          # @!method initialize
          #   Turns phone calls on for a number: one you already hold, or a new one.
          #
          #   Voice is per number the way SMS is per market: each number you hold can carry
          #   calls on its own, and each has its own callback URL, where Sent asks what to do
          #   with every call on it, or a voice agent that answers calls to it. The first
          #   number you turn voice on for becomes the line app-originated calls are placed
          #   from when a voice token names no number.
          #
          #   Send number to add calls to a number you already hold, or leave it out to be
          #   given a new US number — optionally in a particular area_code. The two are
          #   alternatives, not a pair.
        end
      end
    end
  end
end
