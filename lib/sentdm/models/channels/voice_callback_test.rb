# frozen_string_literal: true

module Sentdm
  module Models
    module Channels
      class VoiceCallbackTest < Sentdm::Internal::Type::BaseModel
        # @!attribute answer
        #   Your answer as Sent read it, with numbers in E.164 and a missing caller id
        #   filled in. Set only when the outcome is ok.
        #
        #   @return [Object, nil]
        optional :answer, union: -> { Sentdm::Channels::VoiceCallbackTest::Answer }, nil?: true

        # @!attribute call_id
        #   The call id the test question carried. It does not exist anywhere else and
        #   cannot be looked up.
        #
        #   @return [String, nil]
        optional :call_id, String

        # @!attribute error
        #   What was wrong. Set only when the outcome is not ok.
        #
        #   @return [Sentdm::Models::Channels::VoiceCallbackTestErrorInfo, Object, nil]
        optional :error, union: -> { Sentdm::Channels::VoiceCallbackTest::Error }, nil?: true

        # @!attribute outcome
        #   What happened: ok, timeout, connection_failed, http_error or invalid_answer
        #
        #   @return [String, nil]
        optional :outcome, String

        # @!attribute request
        #   Prepared request. Null if initial URL validation fails. A connection_failed
        #   result can include a request that never reached your endpoint.
        #
        #   @return [Sentdm::Models::Channels::VoiceCallbackTestRequestInfo, Object, nil]
        optional :request, union: -> { Sentdm::Channels::VoiceCallbackTest::Request }, nil?: true

        # @!attribute response
        #   What your endpoint answered. Null when no response arrived.
        #
        #   @return [Sentdm::Models::Channels::VoiceCallbackTestResponseInfo, Object, nil]
        optional :response, union: -> { Sentdm::Channels::VoiceCallbackTest::Response }, nil?: true

        # @!method initialize(answer: nil, call_id: nil, error: nil, outcome: nil, request: nil, response: nil)
        #   Some parameter documentations has been truncated, see
        #   {Sentdm::Models::Channels::VoiceCallbackTest} for more details.
        #
        #   The verdict of a test question sent to your callback URL
        #
        #   @param answer [Object, nil] Your answer as Sent read it, with numbers in E.164 and a missing caller id fille
        #
        #   @param call_id [String] The call id the test question carried. It does not exist anywhere else and canno
        #
        #   @param error [Sentdm::Models::Channels::VoiceCallbackTestErrorInfo, Object, nil] What was wrong. Set only when the outcome is not ok.
        #
        #   @param outcome [String] What happened: ok, timeout, connection_failed, http_error or invalid_answer
        #
        #   @param request [Sentdm::Models::Channels::VoiceCallbackTestRequestInfo, Object, nil] Prepared request. Null if initial URL validation fails. A connection_failed resu
        #
        #   @param response [Sentdm::Models::Channels::VoiceCallbackTestResponseInfo, Object, nil] What your endpoint answered. Null when no response arrived.

        # Your answer as Sent read it, with numbers in E.164 and a missing caller id
        # filled in. Set only when the outcome is ok.
        #
        # @see Sentdm::Models::Channels::VoiceCallbackTest#answer
        module Answer
          extend Sentdm::Internal::Type::Union

          variant Sentdm::Internal::Type::Unknown

          # @!method self.variants
          #   @return [Array(Object)]
        end

        # What was wrong. Set only when the outcome is not ok.
        #
        # @see Sentdm::Models::Channels::VoiceCallbackTest#error
        module Error
          extend Sentdm::Internal::Type::Union

          # Why the test did not end with ok
          variant -> { Sentdm::Channels::VoiceCallbackTestErrorInfo }

          variant Sentdm::Internal::Type::Unknown

          # @!method self.variants
          #   @return [Array(Sentdm::Models::Channels::VoiceCallbackTestErrorInfo, Object)]
        end

        # Prepared request. Null if initial URL validation fails. A connection_failed
        # result can include a request that never reached your endpoint.
        #
        # @see Sentdm::Models::Channels::VoiceCallbackTest#request
        module Request
          extend Sentdm::Internal::Type::Union

          # The test question exactly as it was sent
          variant -> { Sentdm::Channels::VoiceCallbackTestRequestInfo }

          variant Sentdm::Internal::Type::Unknown

          # @!method self.variants
          #   @return [Array(Sentdm::Models::Channels::VoiceCallbackTestRequestInfo, Object)]
        end

        # What your endpoint answered. Null when no response arrived.
        #
        # @see Sentdm::Models::Channels::VoiceCallbackTest#response
        module Response
          extend Sentdm::Internal::Type::Union

          # What your endpoint answered
          variant -> { Sentdm::Channels::VoiceCallbackTestResponseInfo }

          variant Sentdm::Internal::Type::Unknown

          # @!method self.variants
          #   @return [Array(Sentdm::Models::Channels::VoiceCallbackTestResponseInfo, Object)]
        end
      end
    end
  end
end
