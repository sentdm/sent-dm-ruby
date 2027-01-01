# typed: strong

module Sentdm
  module Resources
    # The people you message, and their channel identities.
    #
    # A contact holds one identity per channel — a phone number, a WhatsApp number —
    # so routing can choose between them for the same person. Opt-out is recorded
    # against the contact and honoured on every send, whichever channel it came
    # through.
    #
    # `GET /v3/contacts/{id}/message-summary` is the per-contact view of what you have
    # sent and what happened to it.
    class Contacts
      # Creates a new contact by phone number and associates it with the authenticated
      # customer.
      sig do
        params(
          phone_number: String,
          sandbox: T::Boolean,
          idempotency_key: String,
          x_profile_id: String,
          request_options: Sentdm::RequestOptions::OrHash
        ).returns(Sentdm::APIResponseOfContact)
      end
      def create(
        # Body param: Phone number of the contact to create
        phone_number:,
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

      # Retrieves a specific contact by their unique identifier. Returns detailed
      # contact information including phone formats, available channels, and opt-out
      # status.
      sig do
        params(
          id: String,
          x_profile_id: String,
          request_options: Sentdm::RequestOptions::OrHash
        ).returns(Sentdm::APIResponseOfContact)
      end
      def retrieve(
        # Contact ID from route parameter
        id,
        # An organization can select one of its profiles. The caller's own UUID leaves
        # scope unchanged. A profile key cannot select another account.
        x_profile_id: nil,
        request_options: {}
      )
      end

      # Updates a contact's default channel and/or opt-out status.
      sig do
        params(
          id: String,
          default_channel: T.nilable(String),
          opt_out: T.nilable(T::Boolean),
          sandbox: T::Boolean,
          idempotency_key: String,
          x_profile_id: String,
          request_options: Sentdm::RequestOptions::OrHash
        ).returns(Sentdm::APIResponseOfContact)
      end
      def update(
        # Path param: Contact ID from route parameter
        id,
        # Body param: Default messaging channel, such as sms, whatsapp or rcs. The channel
        # must be available for this contact.
        default_channel: nil,
        # Body param: Whether the contact has opted out of messaging. Single source of
        # truth — opt-out is per-contact, not per-channel.
        opt_out: nil,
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

      # Lists contacts by search term, channel and the agent that created them. A
      # nonblank `phone` selects a single contact instead, bypassing those filters and
      # paging. An unmatched phone returns 404.
      sig do
        params(
          channel: T.nilable(String),
          created_by_agent_id: T.nilable(String),
          page: Integer,
          page_size: Integer,
          phone: T.nilable(String),
          search: T.nilable(String),
          x_profile_id: String,
          request_options: Sentdm::RequestOptions::OrHash
        ).returns(Sentdm::Internal::ContactsPage[Sentdm::ContactResponse])
      end
      def list(
        # Query param: Optional channel filter (sms, whatsapp)
        channel: nil,
        # Query param: Only contacts this agent created. Use `none` for contacts with no
        # agent recorded.
        created_by_agent_id: nil,
        # Query param: Page number (1-indexed)
        page: nil,
        # Query param: Number of items per page
        page_size: nil,
        # Query param: Optional phone number filter (alternative to list view)
        phone: nil,
        # Query param: Optional search term for filtering contacts
        search: nil,
        # Header param: An organization can select one of its profiles. The caller's own
        # UUID leaves scope unchanged. A profile key cannot select another account.
        x_profile_id: nil,
        request_options: {}
      )
      end

      # **Deprecated.** Use `PATCH /v3/contacts/{id}` with `{"opt_out": true}` instead,
      # and expect this to be removed in a future release. It still behaves exactly as
      # before, so nothing needs to change today.
      #
      # Opting out stops sends while keeping the contact visible. Deletion removes the
      # association. Sent retains opt-out history and restores the opt-out when the
      # contact is added again.
      #
      # Dissociates a contact from the authenticated customer.
      sig do
        params(
          id: String,
          sandbox: T::Boolean,
          x_profile_id: String,
          request_options: Sentdm::RequestOptions::OrHash
        ).void
      end
      def delete(
        # Path param: Contact ID from route parameter
        id,
        # Body param: Set to true to simulate this change. Validation can read live data.
        # Rate limits and replay handling still apply.
        sandbox: nil,
        # Header param: An organization can select one of its profiles. The caller's own
        # UUID leaves scope unchanged. A profile key cannot select another account.
        x_profile_id: nil,
        request_options: {}
      )
      end

      # Returns counts, time bounds and channels. Per-channel percentages exclude
      # FILTERED, BLOCKED, SCHEDULED and CANCELLED from the denominator; counts and
      # channels include them. Success: SENT, DELIVERED or READ outbound, RECEIVED
      # inbound. Failure: FAILED.
      sig do
        params(
          contact_id: String,
          x_profile_id: String,
          request_options: Sentdm::RequestOptions::OrHash
        ).returns(Sentdm::APIResponseOfContactMessageSummary)
      end
      def retrieve_message_summary(
        contact_id,
        # An organization can select one of its profiles. The caller's own UUID leaves
        # scope unchanged. A profile key cannot select another account.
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
