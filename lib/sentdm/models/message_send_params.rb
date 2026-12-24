# frozen_string_literal: true

module Sentdm
  module Models
    # @see Sentdm::Resources::Messages#send_
    class MessageSendParams < Sentdm::Internal::Type::BaseModel
      extend Sentdm::Internal::Type::RequestParameters::Converter
      include Sentdm::Internal::Type::RequestParameters

      # @!attribute body
      #   Request to send a message (v3 SDK-style with multi-recipient and multi-channel
      #   broadcast)
      #
      #   @return [Sentdm::Models::MessageSendParams::Body]
      required :body, -> { Sentdm::MessageSendParams::Body }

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
      #   {Sentdm::Models::MessageSendParams} for more details.
      #
      #   @param body [Sentdm::Models::MessageSendParams::Body] Request to send a message (v3 SDK-style with multi-recipient and multi-channel b
      #
      #   @param idempotency_key [String]
      #
      #   @param x_profile_id [String]
      #
      #   @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}]

      class Body < Sentdm::Models::MutationRequest
        # @!method initialize
        #   Request to send a message (v3 SDK-style with multi-recipient and multi-channel
        #   broadcast)
      end
    end
  end
end
