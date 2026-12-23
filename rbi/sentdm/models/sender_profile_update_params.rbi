# typed: strong

module Sentdm
  module Models
    class SenderProfileUpdateParams < Sentdm::Internal::Type::BaseModel
      extend Sentdm::Internal::Type::RequestParameters::Converter
      include Sentdm::Internal::Type::RequestParameters

      OrHash = T.type_alias { T.any(Sentdm::SenderProfileUpdateParams, Sentdm::Internal::AnyHash) }

      sig { returns(String) }
      attr_accessor :id

      # Changes a sender profile's own attributes.
      #
      # Only the profile's own attributes. Its identity, its markets and its compliance
      # each get a sub-resource of their own; accepting them here as well would give
      # every one of those fields two writers with different validation, and no way to
      # say which won.
      #
      # Supply at least one change. Omitted fields keep their values. Only description
      # can be cleared with null. Name, short_name and notifications must have a value
      # when supplied.
      sig { returns(Sentdm::SenderProfileUpdateParams::Body) }
      attr_reader :body

      sig { params(body: Sentdm::SenderProfileUpdateParams::Body::OrHash).void }
      attr_writer :body

      sig { returns(T.nilable(String)) }
      attr_reader :idempotency_key

      sig { params(idempotency_key: String).void }
      attr_writer :idempotency_key

      sig do
        params(
          id: String,
          body: Sentdm::SenderProfileUpdateParams::Body::OrHash,
          idempotency_key: String,
          request_options: Sentdm::RequestOptions::OrHash
        )
          .returns(T.attached_class)
      end
      def self.new(
        id:,
        # Changes a sender profile's own attributes.
      #
      # Only the profile's own attributes. Its identity, its markets and its compliance
      # each get a sub-resource of their own; accepting them here as well would give
      # every one of those fields two writers with different validation, and no way to
      # say which won.
      #
      # Supply at least one change. Omitted fields keep their values. Only description
      # can be cleared with null. Name, short_name and notifications must have a value
      # when supplied.
      body:,
        idempotency_key: nil,
        request_options: {}
      ); end

      sig do
        override
          .returns(
            {
              id: String,
              body: Sentdm::SenderProfileUpdateParams::Body,
              idempotency_key: String,
              request_options: Sentdm::RequestOptions
            }
          )
      end
      def to_hash; end

      class Body < Sentdm::Models::MutationRequest
        OrHash = T.type_alias { T.any(Sentdm::SenderProfileUpdateParams::Body, Sentdm::Internal::AnyHash) }

        # Changes a sender profile's own attributes.
        #
        # Only the profile's own attributes. Its identity, its markets and its compliance
        # each get a sub-resource of their own; accepting them here as well would give
        # every one of those fields two writers with different validation, and no way to
        # say which won.
        #
        # Supply at least one change. Omitted fields keep their values. Only description
        # can be cleared with null. Name, short_name and notifications must have a value
        # when supplied.
        sig { returns(T.attached_class) }
        def self.new; end

        sig { override.returns({}) }
        def to_hash; end
      end
    end
  end
end
