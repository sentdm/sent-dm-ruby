# typed: strong

module Sentdm
  module Models
    class SenderProfileUpdateParams < Sentdm::Internal::Type::BaseModel
      extend Sentdm::Internal::Type::RequestParameters::Converter
      include Sentdm::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(Sentdm::SenderProfileUpdateParams, Sentdm::Internal::AnyHash)
        end

      sig { returns(String) }
      attr_accessor :id

      sig { returns(T.nilable(String)) }
      attr_accessor :description

      sig { returns(T.nilable(String)) }
      attr_reader :name

      sig { params(name: String).void }
      attr_writer :name

      # Who is notified about this profile's events: ORGANIZATION, SENDER_PROFILE, or
      # ORGANIZATION_AND_SENDER_PROFILE. Cannot be cleared — a supplied value must be
      # one of those.
      sig { returns(T.nilable(String)) }
      attr_accessor :notifications

      # Set to true to simulate this change. Validation can read live data. Rate limits
      # and replay handling still apply.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :sandbox

      sig { params(sandbox: T::Boolean).void }
      attr_writer :sandbox

      # SMS sender ID. After trimming, use 3–11 ASCII letters, digits or spaces with at
      # least one letter.
      sig { returns(T.nilable(String)) }
      attr_accessor :short_name

      sig { returns(T.nilable(String)) }
      attr_reader :idempotency_key

      sig { params(idempotency_key: String).void }
      attr_writer :idempotency_key

      sig do
        params(
          id: String,
          description: T.nilable(String),
          name: String,
          notifications: T.nilable(String),
          sandbox: T::Boolean,
          short_name: T.nilable(String),
          idempotency_key: String,
          request_options: Sentdm::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        id:,
        description: nil,
        name: nil,
        # Who is notified about this profile's events: ORGANIZATION, SENDER_PROFILE, or
        # ORGANIZATION_AND_SENDER_PROFILE. Cannot be cleared — a supplied value must be
        # one of those.
        notifications: nil,
        # Set to true to simulate this change. Validation can read live data. Rate limits
        # and replay handling still apply.
        sandbox: nil,
        # SMS sender ID. After trimming, use 3–11 ASCII letters, digits or spaces with at
        # least one letter.
        short_name: nil,
        idempotency_key: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            id: String,
            description: T.nilable(String),
            name: String,
            notifications: T.nilable(String),
            sandbox: T::Boolean,
            short_name: T.nilable(String),
            idempotency_key: String,
            request_options: Sentdm::RequestOptions
          }
        )
      end
      def to_hash
      end
    end
  end
end
