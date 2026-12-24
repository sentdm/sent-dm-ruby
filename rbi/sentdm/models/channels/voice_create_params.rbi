# typed: strong

module Sentdm
  module Models
    module Channels
      class VoiceCreateParams < Sentdm::Internal::Type::BaseModel
        extend Sentdm::Internal::Type::RequestParameters::Converter
        include Sentdm::Internal::Type::RequestParameters

        OrHash =
          T.type_alias do
            T.any(
              Sentdm::Channels::VoiceCreateParams,
              Sentdm::Internal::AnyHash
            )
          end

        # Turns phone calls on for a number: one you already hold, or a new one.
        #
        # Voice is per number the way SMS is per market: each number you hold can carry
        # calls on its own, and each has its own callback URL, where Sent asks what to do
        # with every call on it, or a voice agent that answers calls to it. The first
        # number you turn voice on for becomes the line app-originated calls are placed
        # from when a voice token names no number.
        #
        # Send number to add calls to a number you already hold, or leave it out to be
        # given a new US number — optionally in a particular area_code. The two are
        # alternatives, not a pair.
        sig { returns(Sentdm::Channels::VoiceCreateParams::Body) }
        attr_reader :body

        sig do
          params(body: Sentdm::Channels::VoiceCreateParams::Body::OrHash).void
        end
        attr_writer :body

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
            body: Sentdm::Channels::VoiceCreateParams::Body::OrHash,
            idempotency_key: String,
            x_profile_id: String,
            request_options: Sentdm::RequestOptions::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          # Turns phone calls on for a number: one you already hold, or a new one.
          #
          # Voice is per number the way SMS is per market: each number you hold can carry
          # calls on its own, and each has its own callback URL, where Sent asks what to do
          # with every call on it, or a voice agent that answers calls to it. The first
          # number you turn voice on for becomes the line app-originated calls are placed
          # from when a voice token names no number.
          #
          # Send number to add calls to a number you already hold, or leave it out to be
          # given a new US number — optionally in a particular area_code. The two are
          # alternatives, not a pair.
          body:,
          idempotency_key: nil,
          x_profile_id: nil,
          request_options: {}
        )
        end

        sig do
          override.returns(
            {
              body: Sentdm::Channels::VoiceCreateParams::Body,
              idempotency_key: String,
              x_profile_id: String,
              request_options: Sentdm::RequestOptions
            }
          )
        end
        def to_hash
        end

        class Body < Sentdm::Models::MutationRequest
          OrHash =
            T.type_alias do
              T.any(
                Sentdm::Channels::VoiceCreateParams::Body,
                Sentdm::Internal::AnyHash
              )
            end

          # Turns phone calls on for a number: one you already hold, or a new one.
          #
          # Voice is per number the way SMS is per market: each number you hold can carry
          # calls on its own, and each has its own callback URL, where Sent asks what to do
          # with every call on it, or a voice agent that answers calls to it. The first
          # number you turn voice on for becomes the line app-originated calls are placed
          # from when a voice token names no number.
          #
          # Send number to add calls to a number you already hold, or leave it out to be
          # given a new US number — optionally in a particular area_code. The two are
          # alternatives, not a pair.
          sig { returns(T.attached_class) }
          def self.new
          end

          sig { override.returns({}) }
          def to_hash
          end
        end
      end
    end
  end
end
