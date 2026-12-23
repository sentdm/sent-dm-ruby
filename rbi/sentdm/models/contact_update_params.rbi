# typed: strong

module Sentdm
  module Models
    class ContactUpdateParams < Sentdm::Internal::Type::BaseModel
      extend Sentdm::Internal::Type::RequestParameters::Converter
      include Sentdm::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(Sentdm::ContactUpdateParams, Sentdm::Internal::AnyHash)
        end

      sig { returns(String) }
      attr_accessor :id

      # Default messaging channel, such as sms, whatsapp or rcs. The channel must be
      # available for this contact.
      sig { returns(T.nilable(String)) }
      attr_accessor :default_channel

      # Whether the contact has opted out of messaging. Single source of truth — opt-out
      # is per-contact, not per-channel.
      sig { returns(T.nilable(T::Boolean)) }
      attr_accessor :opt_out

      # Set to true to simulate this change. Validation can read live data. Rate limits
      # and replay handling still apply.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :sandbox

      sig { params(sandbox: T::Boolean).void }
      attr_writer :sandbox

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
          id: String,
          default_channel: T.nilable(String),
          opt_out: T.nilable(T::Boolean),
          sandbox: T::Boolean,
          idempotency_key: String,
          x_profile_id: String,
          request_options: Sentdm::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        id:,
        # Default messaging channel, such as sms, whatsapp or rcs. The channel must be
        # available for this contact.
        default_channel: nil,
        # Whether the contact has opted out of messaging. Single source of truth — opt-out
        # is per-contact, not per-channel.
        opt_out: nil,
        # Set to true to simulate this change. Validation can read live data. Rate limits
        # and replay handling still apply.
        sandbox: nil,
        idempotency_key: nil,
        x_profile_id: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            id: String,
            default_channel: T.nilable(String),
            opt_out: T.nilable(T::Boolean),
            sandbox: T::Boolean,
            idempotency_key: String,
            x_profile_id: String,
            request_options: Sentdm::RequestOptions
          }
        )
      end
      def to_hash
      end
    end
  end
end
