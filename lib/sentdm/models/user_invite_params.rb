# frozen_string_literal: true

module Sentdm
  module Models
    # @see Sentdm::Resources::Users#invite
    class UserInviteParams < Sentdm::Internal::Type::BaseModel
      extend Sentdm::Internal::Type::RequestParameters::Converter
      include Sentdm::Internal::Type::RequestParameters

      # @!attribute email
      #   User email address (required)
      #
      #   @return [String, nil]
      optional :email, String

      # @!attribute name
      #   User full name (required)
      #
      #   @return [String, nil]
      optional :name, String

      # @!attribute role
      #   User role: admin, billing, or developer (required)
      #
      #   @return [Symbol, Sentdm::Models::UserInviteParams::Role, nil]
      optional :role, enum: -> { Sentdm::UserInviteParams::Role }

      # @!attribute sandbox
      #   Set to true to simulate this change. Validation can read live data. Rate limits
      #   and replay handling still apply.
      #
      #   @return [Boolean, nil]
      optional :sandbox, Sentdm::Internal::Type::Boolean

      # @!attribute idempotency_key
      #
      #   @return [String, nil]
      optional :idempotency_key, String

      # @!attribute x_profile_id
      #
      #   @return [String, nil]
      optional :x_profile_id, String

      # @!method initialize(email: nil, name: nil, role: nil, sandbox: nil, idempotency_key: nil, x_profile_id: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Sentdm::Models::UserInviteParams} for more details.
      #
      #   @param email [String] User email address (required)
      #
      #   @param name [String] User full name (required)
      #
      #   @param role [Symbol, Sentdm::Models::UserInviteParams::Role] User role: admin, billing, or developer (required)
      #
      #   @param sandbox [Boolean] Set to true to simulate this change. Validation can read live data. Rate limits
      #
      #   @param idempotency_key [String]
      #
      #   @param x_profile_id [String]
      #
      #   @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}]

      # User role: admin, billing, or developer (required)
      module Role
        extend Sentdm::Internal::Type::Enum

        ADMIN = :admin
        BILLING = :billing
        DEVELOPER = :developer

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
