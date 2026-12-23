# typed: strong

module Sentdm
  module Models
    class UserUpdateRoleParams < Sentdm::Internal::Type::BaseModel
      extend Sentdm::Internal::Type::RequestParameters::Converter
      include Sentdm::Internal::Type::RequestParameters

      OrHash = T.type_alias { T.any(Sentdm::UserUpdateRoleParams, Sentdm::Internal::AnyHash) }

      sig { returns(String) }
      attr_accessor :user_id

      # User role: admin, billing, or developer (required)
      sig { returns(T.nilable(Sentdm::UserUpdateRoleParams::Role::OrSymbol)) }
      attr_reader :role

      sig { params(role: Sentdm::UserUpdateRoleParams::Role::OrSymbol).void }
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
          user_id: String,
          role: Sentdm::UserUpdateRoleParams::Role::OrSymbol,
          sandbox: T::Boolean,
          idempotency_key: String,
          x_profile_id: String,
          request_options: Sentdm::RequestOptions::OrHash
        )
          .returns(T.attached_class)
      end
      def self.new(
        user_id:,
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
              user_id: String,
              role: Sentdm::UserUpdateRoleParams::Role::OrSymbol,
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

        TaggedSymbol = T.type_alias { T.all(Symbol, Sentdm::UserUpdateRoleParams::Role) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        ADMIN = T.let(:admin, Sentdm::UserUpdateRoleParams::Role::TaggedSymbol)
        BILLING = T.let(:billing, Sentdm::UserUpdateRoleParams::Role::TaggedSymbol)
        DEVELOPER = T.let(:developer, Sentdm::UserUpdateRoleParams::Role::TaggedSymbol)

        sig { override.returns(T::Array[Sentdm::UserUpdateRoleParams::Role::TaggedSymbol]) }
        def self.values; end
      end
    end
  end
end
