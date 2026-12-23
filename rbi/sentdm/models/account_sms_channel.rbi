# typed: strong

module Sentdm
  module Models
    class AccountSMSChannel < Sentdm::Internal::Type::BaseModel
      OrHash = T.type_alias { T.any(Sentdm::AccountSMSChannel, Sentdm::Internal::AnyHash) }

      # Whether SMS is configured for this account
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :configured

      sig { params(configured: T::Boolean).void }
      attr_writer :configured

      # Configured SMS number, short code or alphanumeric sender ID. Omitted when unset.
      sig { returns(T.nilable(String)) }
      attr_accessor :phone_number

      # SMS channel configuration. When configured, includes the sending phone number.
      sig { params(configured: T::Boolean, phone_number: T.nilable(String)).returns(T.attached_class) }
      def self.new(
        # Whether SMS is configured for this account
      configured: nil,
        # Configured SMS number, short code or alphanumeric sender ID. Omitted when unset.
      phone_number: nil
      ); end

      sig { override.returns({configured: T::Boolean, phone_number: T.nilable(String)}) }
      def to_hash; end
    end
  end
end
