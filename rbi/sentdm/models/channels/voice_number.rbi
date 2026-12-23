# typed: strong

module Sentdm
  module Models
    module Channels
      class VoiceNumber < Sentdm::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(Sentdm::Channels::VoiceNumber, Sentdm::Internal::AnyHash)
          end

        # The voice agent calls to this number go to, such as
        # agent_9f2ab000-0000-4000-8000-000000000001. It wins over callback_url for calls
        # to the number; calls your app places from the number still follow your app. Null
        # when no agent answers the number.
        sig { returns(T.nilable(String)) }
        attr_accessor :agent_id

        # Where Sent asks what to do with each call on this number: a signed question is
        # POSTed here when a call arrives or a caller presses a key, and the answer
        # decides the call. The signing secret is not on this read; it is shown when voice
        # is turned on and by the rotate endpoint.
        sig { returns(T.nilable(String)) }
        attr_accessor :callback_url

        sig { returns(T.nilable(Time)) }
        attr_reader :created_at

        sig { params(created_at: Time).void }
        attr_writer :created_at

        # Whether this is the line app-originated calls are placed from when a voice token
        # names no number. Exactly one active voice number carries it while the profile
        # has any.
        sig { returns(T.nilable(T::Boolean)) }
        attr_reader :default_for_app_calls

        sig { params(default_for_app_calls: T::Boolean).void }
        attr_writer :default_for_app_calls

        # The number, in E.164.
        sig { returns(T.nilable(String)) }
        attr_reader :number

        sig { params(number: String).void }
        attr_writer :number

        # Configured destination, retained even while inactive. Check status first: only
        # ACTIVE numbers route calls. agent routes to the voice agent in agent_id;
        # agent_pending, that agent once the number has finished moving to it, with calls
        # possibly unanswered until then; callback, your callback_url; or none, in which
        # case calls to it are declined.
        sig { returns(T.nilable(String)) }
        attr_reader :routes_to

        sig { params(routes_to: String).void }
        attr_writer :routes_to

        # The voice sender's UUID, usable in agent channels.sender_ids.
        sig { returns(T.nilable(String)) }
        attr_reader :sender_id

        sig { params(sender_id: String).void }
        attr_writer :sender_id

        # ACTIVE while the number carries calls, INACTIVE once it was turned off. Nothing
        # provisions: a number the customer holds can carry calls the moment voice is
        # turned on for it.
        sig { returns(T.nilable(String)) }
        attr_reader :status

        sig { params(status: String).void }
        attr_writer :status

        sig { returns(T.nilable(Time)) }
        attr_reader :updated_at

        sig { params(updated_at: Time).void }
        attr_writer :updated_at

        # One number the profile carries phone calls on.
        sig do
          params(
            agent_id: T.nilable(String),
            callback_url: T.nilable(String),
            created_at: Time,
            default_for_app_calls: T::Boolean,
            number: String,
            routes_to: String,
            sender_id: String,
            status: String,
            updated_at: Time
          ).returns(T.attached_class)
        end
        def self.new(
          # The voice agent calls to this number go to, such as
          # agent_9f2ab000-0000-4000-8000-000000000001. It wins over callback_url for calls
          # to the number; calls your app places from the number still follow your app. Null
          # when no agent answers the number.
          agent_id: nil,
          # Where Sent asks what to do with each call on this number: a signed question is
          # POSTed here when a call arrives or a caller presses a key, and the answer
          # decides the call. The signing secret is not on this read; it is shown when voice
          # is turned on and by the rotate endpoint.
          callback_url: nil,
          created_at: nil,
          # Whether this is the line app-originated calls are placed from when a voice token
          # names no number. Exactly one active voice number carries it while the profile
          # has any.
          default_for_app_calls: nil,
          # The number, in E.164.
          number: nil,
          # Configured destination, retained even while inactive. Check status first: only
          # ACTIVE numbers route calls. agent routes to the voice agent in agent_id;
          # agent_pending, that agent once the number has finished moving to it, with calls
          # possibly unanswered until then; callback, your callback_url; or none, in which
          # case calls to it are declined.
          routes_to: nil,
          # The voice sender's UUID, usable in agent channels.sender_ids.
          sender_id: nil,
          # ACTIVE while the number carries calls, INACTIVE once it was turned off. Nothing
          # provisions: a number the customer holds can carry calls the moment voice is
          # turned on for it.
          status: nil,
          updated_at: nil
        )
        end

        sig do
          override.returns(
            {
              agent_id: T.nilable(String),
              callback_url: T.nilable(String),
              created_at: Time,
              default_for_app_calls: T::Boolean,
              number: String,
              routes_to: String,
              sender_id: String,
              status: String,
              updated_at: Time
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end
