# typed: strong

module Sentdm
  module Models
    class MessageSendParams < Sentdm::Internal::Type::BaseModel
      extend Sentdm::Internal::Type::RequestParameters::Converter
      include Sentdm::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(Sentdm::MessageSendParams, Sentdm::Internal::AnyHash)
        end

      # Request to send a message (v3 SDK-style with multi-recipient and multi-channel
      # broadcast)
      sig { returns(Sentdm::MessageSendParams::Body) }
      attr_reader :body

      sig { params(body: Sentdm::MessageSendParams::Body::OrHash).void }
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
          body: Sentdm::MessageSendParams::Body::OrHash,
          idempotency_key: String,
          x_profile_id: String,
          request_options: Sentdm::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # Request to send a message (v3 SDK-style with multi-recipient and multi-channel
        # broadcast)
        body:,
        idempotency_key: nil,
        x_profile_id: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            body: Sentdm::MessageSendParams::Body,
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
            T.any(Sentdm::MessageSendParams::Body, Sentdm::Internal::AnyHash)
          end

        # Request to send a message (v3 SDK-style with multi-recipient and multi-channel
        # broadcast)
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
