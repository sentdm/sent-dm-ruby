# typed: strong

module Sentdm
  module Models
    class BrandContact < Sentdm::Internal::Type::BaseModel
      OrHash = T.type_alias { T.any(Sentdm::BrandContact, Sentdm::Internal::AnyHash) }

      # Business/brand name
      sig { returns(T.nilable(String)) }
      attr_accessor :business_name

      # Contact email address
      sig { returns(T.nilable(String)) }
      attr_accessor :email

      # Primary contact name
      sig { returns(T.nilable(String)) }
      attr_reader :name

      sig { params(name: String).void }
      attr_writer :name

      # Contact phone as submitted. No specific format is enforced.
      sig { returns(T.nilable(String)) }
      attr_accessor :phone

      # Contact phone country code (e.g., "1" for US)
      sig { returns(T.nilable(String)) }
      attr_accessor :phone_country_code

      # Contact's role in the business
      sig { returns(T.nilable(String)) }
      attr_accessor :role

      sig do
        params(
          business_name: T.nilable(String),
          email: T.nilable(String),
          name: String,
          phone: T.nilable(String),
          phone_country_code: T.nilable(String),
          role: T.nilable(String)
        )
          .returns(T.attached_class)
      end
      def self.new(
        # Business/brand name
      business_name: nil,
        # Contact email address
      email: nil,
        # Primary contact name
      name: nil,
        # Contact phone as submitted. No specific format is enforced.
      phone: nil,
        # Contact phone country code (e.g., "1" for US)
      phone_country_code: nil,
        # Contact's role in the business
      role: nil
      ); end

      sig do
        override
          .returns(
            {
              business_name: T.nilable(String),
              email: T.nilable(String),
              name: String,
              phone: T.nilable(String),
              phone_country_code: T.nilable(String),
              role: T.nilable(String)
            }
          )
      end
      def to_hash; end
    end
  end
end
