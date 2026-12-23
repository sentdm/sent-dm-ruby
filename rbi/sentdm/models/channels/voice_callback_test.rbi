# typed: strong

module Sentdm
  module Models
    module Channels
      class VoiceCallbackTest < Sentdm::Internal::Type::BaseModel
        OrHash = T.type_alias { T.any(Sentdm::Channels::VoiceCallbackTest, Sentdm::Internal::AnyHash) }

        # Your answer as Sent read it, with numbers in E.164 and a missing caller id
        # filled in. Set only when the outcome is ok.
        sig { returns(T.nilable(Sentdm::Channels::VoiceCallbackTest::Answer::Variants)) }
        attr_accessor :answer

        # The call id the test question carried. It does not exist anywhere else and
        # cannot be looked up.
        sig { returns(T.nilable(String)) }
        attr_reader :call_id

        sig { params(call_id: String).void }
        attr_writer :call_id

        # What was wrong. Set only when the outcome is not ok.
        sig { returns(T.nilable(Sentdm::Channels::VoiceCallbackTest::Error::Variants)) }
        attr_accessor :error

        # What happened: ok, timeout, connection_failed, http_error or invalid_answer
        sig { returns(T.nilable(String)) }
        attr_reader :outcome

        sig { params(outcome: String).void }
        attr_writer :outcome

        # Prepared request. Null if initial URL validation fails. A connection_failed
        # result can include a request that never reached your endpoint.
        sig { returns(T.nilable(Sentdm::Channels::VoiceCallbackTest::Request::Variants)) }
        attr_accessor :request

        # What your endpoint answered. Null when no response arrived.
        sig { returns(T.nilable(Sentdm::Channels::VoiceCallbackTest::Response::Variants)) }
        attr_accessor :response

        # The verdict of a test question sent to your callback URL
        sig do
          params(
            answer: T.nilable(Sentdm::Channels::VoiceCallbackTest::Answer::Variants),
            call_id: String,
            error: T.nilable(T.any(Sentdm::Channels::VoiceCallbackTestErrorInfo::OrHash, T.anything)),
            outcome: String,
            request: T.nilable(T.any(Sentdm::Channels::VoiceCallbackTestRequestInfo::OrHash, T.anything)),
            response: T.nilable(T.any(Sentdm::Channels::VoiceCallbackTestResponseInfo::OrHash, T.anything))
          )
            .returns(T.attached_class)
        end
        def self.new(
          # Your answer as Sent read it, with numbers in E.164 and a missing caller id
        # filled in. Set only when the outcome is ok.
        answer: nil,
          # The call id the test question carried. It does not exist anywhere else and
        # cannot be looked up.
        call_id: nil,
          # What was wrong. Set only when the outcome is not ok.
        error: nil,
          # What happened: ok, timeout, connection_failed, http_error or invalid_answer
        outcome: nil,
          # Prepared request. Null if initial URL validation fails. A connection_failed
        # result can include a request that never reached your endpoint.
        request: nil,
          # What your endpoint answered. Null when no response arrived.
        response: nil
        ); end

        sig do
          override
            .returns(
              {
                answer: T.nilable(Sentdm::Channels::VoiceCallbackTest::Answer::Variants),
                call_id: String,
                error: T.nilable(Sentdm::Channels::VoiceCallbackTest::Error::Variants),
                outcome: String,
                request: T.nilable(Sentdm::Channels::VoiceCallbackTest::Request::Variants),
                response: T.nilable(Sentdm::Channels::VoiceCallbackTest::Response::Variants)
              }
            )
        end
        def to_hash; end

        # Your answer as Sent read it, with numbers in E.164 and a missing caller id
        # filled in. Set only when the outcome is ok.
        module Answer
          extend Sentdm::Internal::Type::Union

          Variants = T.type_alias { T.anything }

          sig { override.returns(T::Array[Sentdm::Channels::VoiceCallbackTest::Answer::Variants]) }
          def self.variants; end
        end

        # What was wrong. Set only when the outcome is not ok.
        module Error
          extend Sentdm::Internal::Type::Union

          Variants = T.type_alias { T.nilable(T.any(Sentdm::Channels::VoiceCallbackTestErrorInfo, T.anything)) }

          sig { override.returns(T::Array[Sentdm::Channels::VoiceCallbackTest::Error::Variants]) }
          def self.variants; end
        end

        # Prepared request. Null if initial URL validation fails. A connection_failed
        # result can include a request that never reached your endpoint.
        module Request
          extend Sentdm::Internal::Type::Union

          Variants = T.type_alias { T.nilable(T.any(Sentdm::Channels::VoiceCallbackTestRequestInfo, T.anything)) }

          sig { override.returns(T::Array[Sentdm::Channels::VoiceCallbackTest::Request::Variants]) }
          def self.variants; end
        end

        # What your endpoint answered. Null when no response arrived.
        module Response
          extend Sentdm::Internal::Type::Union

          Variants = T.type_alias { T.nilable(T.any(Sentdm::Channels::VoiceCallbackTestResponseInfo, T.anything)) }

          sig { override.returns(T::Array[Sentdm::Channels::VoiceCallbackTest::Response::Variants]) }
          def self.variants; end
        end
      end
    end
  end
end
