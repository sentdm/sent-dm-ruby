# frozen_string_literal: true

module Sentdm
  module Resources
    # The people who can sign in to your organization, and what each may do.
    #
    # Users are dashboard access and nothing else — they do not send, and removing one
    # does not affect traffic. An API key is not a user: it belongs to the
    # organization or to a sender profile, so revoking a person's access leaves your
    # integration running.
    class Users
      # Some parameter documentations has been truncated, see
      # {Sentdm::Models::UserRetrieveParams} for more details.
      #
      # Retrieves detailed information about a specific user in an organization or
      # profile. Any account role can read a member. The owner entry in the list uses
      # the account ID and has no membership record here.
      #
      # @overload retrieve(user_id, x_profile_id: nil, request_options: {})
      #
      # @param user_id [String] User ID from route parameter
      #
      # @param x_profile_id [String] An organization can select one of its profiles. The caller's own UUID leaves sco
      #
      # @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Sentdm::Models::APIResponseOfUser]
      #
      # @see Sentdm::Models::UserRetrieveParams
      def retrieve(user_id, params = {})
        parsed, options = Sentdm::UserRetrieveParams.dump_request(params)
        @client.request(
          method: :get,
          path: ["v3/users/%1$s", user_id],
          headers: parsed.transform_keys(x_profile_id: "x-profile-id"),
          model: Sentdm::APIResponseOfUser,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Sentdm::Models::UserListParams} for more details.
      #
      # Lists users of the selected account, including pending invitations. Any account
      # role can read the list. The first entry represents the owner and uses the
      # account ID. It cannot be managed through the individual user routes.
      #
      # @overload list(x_profile_id: nil, request_options: {})
      #
      # @param x_profile_id [String] An organization can select one of its profiles. The caller's own UUID leaves sco
      #
      # @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Sentdm::Models::APIResponseOfUsersList]
      #
      # @see Sentdm::Models::UserListParams
      def list(params = {})
        parsed, options = Sentdm::UserListParams.dump_request(params)
        @client.request(
          method: :get,
          path: "v3/users",
          headers: parsed.transform_keys(x_profile_id: "x-profile-id"),
          model: Sentdm::APIResponseOfUsersList,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Sentdm::Models::UserInviteParams} for more details.
      #
      # Sends an invitation to a user to join the organization or profile with a
      # specific role. Requires an owner, an admin or an admin API key. A successful
      # response records the invitation; email delivery is asynchronous. Tokens expire
      # after 7 days. Reinviting a pending member replaces the token and updates the
      # role, keeping the original ID and creation time. An email that is already an
      # active member is refused with 409, and their role is changed with PATCH
      # /v3/users/{userId}.
      #
      # @overload invite(email: nil, name: nil, role: nil, sandbox: nil, idempotency_key: nil, x_profile_id: nil, request_options: {})
      #
      # @param email [String] Body param: User email address (required)
      #
      # @param name [String] Body param: User full name (required)
      #
      # @param role [Symbol, Sentdm::Models::UserInviteParams::Role] Body param: User role: admin, billing, or developer (required)
      #
      # @param sandbox [Boolean] Body param: Set to true to simulate this change. Validation can read live data.
      #
      # @param idempotency_key [String] Header param: Use a fresh key per operation. Use 1–255 letters, decimal digits,
      #
      # @param x_profile_id [String] Header param: An organization can select one of its profiles. The caller's own U
      #
      # @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Sentdm::Models::APIResponseOfUser]
      #
      # @see Sentdm::Models::UserInviteParams
      def invite(params = {})
        parsed, options = Sentdm::UserInviteParams.dump_request(params)
        header_params = {idempotency_key: "idempotency-key", x_profile_id: "x-profile-id"}
        @client.request(
          method: :post,
          path: "v3/users",
          headers: parsed.slice(*header_params.keys).transform_keys(header_params),
          body: parsed.except(*header_params.keys),
          model: Sentdm::APIResponseOfUser,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Sentdm::Models::UserRemoveParams} for more details.
      #
      # Removes a user's access to an organization or profile. Requires admin role: a
      # signed-in admin, or an API key issued with the admin role. You cannot remove
      # yourself or remove the last admin.
      #
      # @overload remove(user_id, sandbox: nil, x_profile_id: nil, request_options: {})
      #
      # @param user_id [String] Path param: User ID from route parameter
      #
      # @param sandbox [Boolean] Body param: Set to true to simulate this change. Validation can read live data.
      #
      # @param x_profile_id [String] Header param: An organization can select one of its profiles. The caller's own U
      #
      # @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [nil]
      #
      # @see Sentdm::Models::UserRemoveParams
      def remove(user_id, params = {})
        parsed, options = Sentdm::UserRemoveParams.dump_request(params)
        header_params = {x_profile_id: "x-profile-id"}
        @client.request(
          method: :delete,
          path: ["v3/users/%1$s", user_id],
          headers: parsed.slice(*header_params.keys).transform_keys(header_params),
          body: parsed.except(*header_params.keys),
          model: NilClass,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Sentdm::Models::UserUpdateRoleParams} for more details.
      #
      # Updates a user's role in the organization or profile. Requires admin role: a
      # signed-in admin, or an API key issued with the admin role. You cannot change
      # your own role or demote the last admin.
      #
      # @overload update_role(user_id, role: nil, sandbox: nil, idempotency_key: nil, x_profile_id: nil, request_options: {})
      #
      # @param user_id [String] Path param: User ID from route parameter
      #
      # @param role [Symbol, Sentdm::Models::UserUpdateRoleParams::Role] Body param: User role: admin, billing, or developer (required)
      #
      # @param sandbox [Boolean] Body param: Set to true to simulate this change. Validation can read live data.
      #
      # @param idempotency_key [String] Header param: Use a fresh key per operation. Use 1–255 letters, decimal digits,
      #
      # @param x_profile_id [String] Header param: An organization can select one of its profiles. The caller's own U
      #
      # @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Sentdm::Models::APIResponseOfUser]
      #
      # @see Sentdm::Models::UserUpdateRoleParams
      def update_role(user_id, params = {})
        parsed, options = Sentdm::UserUpdateRoleParams.dump_request(params)
        header_params = {idempotency_key: "idempotency-key", x_profile_id: "x-profile-id"}
        @client.request(
          method: :patch,
          path: ["v3/users/%1$s", user_id],
          headers: parsed.slice(*header_params.keys).transform_keys(header_params),
          body: parsed.except(*header_params.keys),
          model: Sentdm::APIResponseOfUser,
          options: options
        )
      end

      # @api private
      #
      # @param client [Sentdm::Client]
      def initialize(client:)
        @client = client
      end
    end
  end
end
