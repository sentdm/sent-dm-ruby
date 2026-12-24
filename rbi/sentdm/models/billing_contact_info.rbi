# typed: strong

module Sentdm
  module Models
    class BillingContactInfo < Sentdm::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Sentdm::BillingContactInfo, Sentdm::Internal::AnyHash)
        end

      # Required for validation. This legacy field does not change the invoice
      # recipient.
      sig { returns(String) }
      attr_accessor :email

      # Full name of the billing contact or company (required)
      sig { returns(String) }
      attr_accessor :name

      # Billing address (optional). Free-form text including street, city, state, postal
      # code, and country.
      sig { returns(T.nilable(String)) }
      attr_accessor :address

      # Phone number for the billing contact (optional)
      sig { returns(T.nilable(String)) }
      attr_accessor :phone

      # Legacy contact validated on explicit profile billing selections at creation and
      # on switches to profile billing. Supplying a contact does not update invoice
      # delivery.
      sig do
        params(
          email: String,
          name: String,
          address: T.nilable(String),
          phone: T.nilable(String)
        ).returns(T.attached_class)
      end
      def self.new(
        # Required for validation. This legacy field does not change the invoice
        # recipient.
        email:,
        # Full name of the billing contact or company (required)
        name:,
        # Billing address (optional). Free-form text including street, city, state, postal
        # code, and country.
        address: nil,
        # Phone number for the billing contact (optional)
        phone: nil
      )
      end

      sig do
        override.returns(
          {
            email: String,
            name: String,
            address: T.nilable(String),
            phone: T.nilable(String)
          }
        )
      end
      def to_hash
      end
    end
  end
end
