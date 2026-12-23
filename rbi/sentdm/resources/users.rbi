# typed: strong

module Sentdm
  module Resources
    # The people who can sign in to your organization, and what each may do.
    #
    # Users are dashboard access and nothing else — they do not send, and removing one
    # does not affect traffic. An API key is not a user: it belongs to the
    # organization or to a sender profile, so revoking a person's access leaves your
    # integration running.
    class Users
      # Retrieves detailed information about a specific user in an organization or
      # profile. Any account role can read a member. The owner entry in the list uses
      # the account ID and has no membership record here.
      sig do
        params(
          user_id: String,
          x_profile_id: String,
          request_options: Sentdm::RequestOptions::OrHash
        ).returns(Sentdm::APIResponseOfUser)
      end
      def retrieve(
        # User ID from route parameter
        user_id,
        # An organization can select one of its profiles. The caller's own UUID leaves
        # scope unchanged. A profile key cannot select another account.
        x_profile_id: nil,
        request_options: {}
      )
      end

      # Lists users of the selected account, including pending invitations. Any account
      # role can read the list. The first entry represents the owner and uses the
      # account ID. It cannot be managed through the individual user routes.
      sig do
        params(
          x_profile_id: String,
          request_options: Sentdm::RequestOptions::OrHash
        ).returns(Sentdm::APIResponseOfUsersList)
      end
      def list(
        # An organization can select one of its profiles. The caller's own UUID leaves
        # scope unchanged. A profile key cannot select another account.
        x_profile_id: nil,
        request_options: {}
      )
      end

      # Sends an invitation to a user to join the organization or profile with a
      # specific role. Requires an owner, an admin or an admin API key. A successful
      # response records the invitation; email delivery is asynchronous. Tokens expire
      # after 7 days. Reinviting a pending member replaces the token and updates the
      # role, keeping the original ID and creation time. An email that is already an
      # active member is refused with 409, and their role is changed with PATCH
      # /v3/users/{userId}.
      sig do
        params(
          email: String,
          name: String,
          role: String,
          sandbox: T::Boolean,
          idempotency_key: String,
          x_profile_id: String,
          request_options: Sentdm::RequestOptions::OrHash
        ).returns(Sentdm::APIResponseOfUser)
      end
      def invite(
        # Body param: One email address, up to 254 characters after trimming. No display
        # name, internal whitespace, controls, commas or semicolons.
        email: nil,
        # Body param: User full name (required)
        name: nil,
        # Body param: Required: admin, billing or developer. Matched ignoring case.
        role: nil,
        # Body param: Set to true to simulate this change. Validation can read live data.
        # Rate limits and replay handling still apply.
        sandbox: nil,
        # Header param: Use a fresh key per operation. Use 1–255 letters, decimal digits,
        # hyphens or underscores (ASCII recommended; the server also accepts Unicode
        # letters and decimal digits in a single UTF-16 unit). Other keys are ignored.
        # Eligible stored successes replay for 24 hours; see Idempotency.
        idempotency_key: nil,
        # Header param: An organization can select one of its profiles. The caller's own
        # UUID leaves scope unchanged. A profile key cannot select another account.
        x_profile_id: nil,
        request_options: {}
      )
      end

      # Removes a user's access to an organization or profile. Requires admin role: a
      # signed-in admin, or an API key issued with the admin role. You cannot remove
      # yourself or remove the last admin.
      sig do
        params(
          user_id: String,
          sandbox: T::Boolean,
          x_profile_id: String,
          request_options: Sentdm::RequestOptions::OrHash
        ).void
      end
      def remove(
        # Path param: User ID from route parameter
        user_id,
        # Body param: Set to true to simulate this change. Validation can read live data.
        # Rate limits and replay handling still apply.
        sandbox: nil,
        # Header param: An organization can select one of its profiles. The caller's own
        # UUID leaves scope unchanged. A profile key cannot select another account.
        x_profile_id: nil,
        request_options: {}
      )
      end

      # Updates a user's role in the organization or profile. Requires admin role: a
      # signed-in admin, or an API key issued with the admin role. You cannot change
      # your own role or demote the last admin.
      sig do
        params(
          user_id: String,
          role: String,
          sandbox: T::Boolean,
          idempotency_key: String,
          x_profile_id: String,
          request_options: Sentdm::RequestOptions::OrHash
        ).returns(Sentdm::APIResponseOfUser)
      end
      def update_role(
        # Path param: User ID from route parameter
        user_id,
        # Body param: Required: admin, billing or developer. Matched ignoring case.
        role: nil,
        # Body param: Set to true to simulate this change. Validation can read live data.
        # Rate limits and replay handling still apply.
        sandbox: nil,
        # Header param: Use a fresh key per operation. Use 1–255 letters, decimal digits,
        # hyphens or underscores (ASCII recommended; the server also accepts Unicode
        # letters and decimal digits in a single UTF-16 unit). Other keys are ignored.
        # Eligible stored successes replay for 24 hours; see Idempotency.
        idempotency_key: nil,
        # Header param: An organization can select one of its profiles. The caller's own
        # UUID leaves scope unchanged. A profile key cannot select another account.
        x_profile_id: nil,
        request_options: {}
      )
      end

      # @api private
      sig { params(client: Sentdm::Client).returns(T.attached_class) }
      def self.new(client:)
      end
    end
  end
end
