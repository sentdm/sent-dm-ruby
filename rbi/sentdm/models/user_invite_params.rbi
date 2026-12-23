# typed: strong

module Sentdm
  module Models
    class UserInviteParams < Sentdm::Internal::Type::BaseModel
      extend Sentdm::Internal::Type::RequestParameters::Converter
      include Sentdm::Internal::Type::RequestParameters

      OrHash = T.type_alias { T.any(Sentdm::UserInviteParams, Sentdm::Internal::AnyHash) }

      # User email address (required)
      sig { returns(T.nilable(String)) }
      attr_reader :email

      sig { params(email: String).void }
      attr_writer :email

      # User full name (required)
      sig { returns(T.nilable(String)) }
      attr_reader :name

      sig { params(name: String).void }
      attr_writer :name

      # User role: admin, billing, or developer (required)
      sig { returns(T.nilable(Sentdm::UserInviteParams::Role::OrSymbol)) }
      attr_reader :role

      sig { params(role: Sentdm::UserInviteParams::Role::OrSymbol).void }
      attr_writer :role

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
          email: String,
          name: String,
          role: Sentdm::UserInviteParams::Role::OrSymbol,
          sandbox: T::Boolean,
          idempotency_key: String,
          x_profile_id: String,
          request_options: Sentdm::RequestOptions::OrHash
        )
          .returns(T.attached_class)
      end
      def self.new(
        # User email address (required)
      email: nil,
        # User full name (required)
      name: nil,
        # User role: admin, billing, or developer (required)
      role: nil,
        # Set to true to simulate this change. Validation can read live data. Rate limits
      # and replay handling still apply.
      sandbox: nil,
        idempotency_key: nil,
        x_profile_id: nil,
        request_options: {}
      ); end

      sig do
        override
          .returns(
            {
              email: String,
              name: String,
              role: Sentdm::UserInviteParams::Role::OrSymbol,
              sandbox: T::Boolean,
              idempotency_key: String,
              x_profile_id: String,
              request_options: Sentdm::RequestOptions
            }
          )
      end
      def to_hash; end

      # User role: admin, billing, or developer (required)
      module Role
        extend Sentdm::Internal::Type::Enum

        TaggedSymbol = T.type_alias { T.all(Symbol, Sentdm::UserInviteParams::Role) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        ADMIN = T.let(:admin, Sentdm::UserInviteParams::Role::TaggedSymbol)
        BILLING = T.let(:billing, Sentdm::UserInviteParams::Role::TaggedSymbol)
        DEVELOPER = T.let(:developer, Sentdm::UserInviteParams::Role::TaggedSymbol)

        sig { override.returns(T::Array[Sentdm::UserInviteParams::Role::TaggedSymbol]) }
        def self.values; end
      end
    end
  end
end
