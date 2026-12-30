# typed: strong

module Sentdm
  module Resources
    # **Deprecated — use Sender Profiles.**
    #
    # The original profile resource, kept because it has live callers. It still works,
    # and its replacement is `/v3/sender-profiles`, which takes the identity and the
    # campaign in one call instead of across three.
    #
    # New integrations should not start here.
    class Profiles
      # **Deprecated — use Sender Profiles.**
      #
      # The original profile resource, kept because it has live callers. It still works,
      # and its replacement is `/v3/sender-profiles`, which takes the identity and the
      # campaign in one call instead of across three.
      #
      # New integrations should not start here.
      sig { returns(Sentdm::Resources::Profiles::Campaigns) }
      attr_reader :campaigns

      # **Deprecated.** This endpoint is replaced by `/v3/sender-profiles` and will be
      # removed in a future release. New integrations should use `/v3/sender-profiles`,
      # which models a profile's markets, compliance, brand, campaigns and billing
      # explicitly.
      #
      # Creates a new sender profile within an organization. Profiles represent
      # different brands, departments, or use cases, each with their own messaging
      # configuration and settings. Requires admin role in the organization: a signed-in
      # admin, or an API key issued with the admin role.
      #
      # ## WhatsApp Business Account
      #
      # To connect WhatsApp, provide `whatsapp_business_account` with `waba_id` and
      # `access_token`. You can also supply `phone_number_id` for an existing number.
      # Obtain these from Meta Business Manager by creating a System User with
      # `whatsapp_business_messaging` and `whatsapp_business_management` permissions.
      # With a number, Sent’s Meta app must be subscribed to the account’s webhooks:
      # Sent subscribes it with your `access_token`, which has to be issued for Sent’s
      # app. The request fails when the subscription cannot be confirmed.
      #
      # Omit the object to create a profile without WhatsApp. The organization’s account
      # is never inherited. Only creation with credentials returns a live `waba_id`.
      # Profile reads and updates omit it. Sandbox creation can return a placeholder ID.
      #
      # ## Brand
      #
      # Include the optional `brand` field to create the brand for this profile at the
      # same time. Cannot be used when `inherit_tcr_brand` is `true`.
      #
      # ## Payment Details
      #
      # `billing_model` defaults to `profile`. Explicit `profile` and
      # `profile_and_organization` require `billing_contact` for validation. This legacy
      # route does not save an invoice recipient or register a card. Omit
      # `payment_details` and manage payment methods in the dashboard.
      sig do
        params(
          allow_contact_sharing: T.nilable(T::Boolean),
          allow_template_sharing: T.nilable(T::Boolean),
          billing_contact: T.nilable(Sentdm::BillingContactInfo::OrHash),
          billing_model: T.nilable(String),
          brand: T.nilable(Sentdm::BrandsBrandData::OrHash),
          description: T.nilable(String),
          icon: T.nilable(String),
          inherit_contacts: T.nilable(T::Boolean),
          inherit_tcr_brand: T.nilable(T::Boolean),
          inherit_tcr_campaign: T.nilable(T::Boolean),
          inherit_templates: T.nilable(T::Boolean),
          name: String,
          payment_details: T.nilable(Sentdm::PaymentDetails::OrHash),
          sandbox: T::Boolean,
          short_name: T.nilable(String),
          whatsapp_business_account:
            T.nilable(
              Sentdm::ProfileCreateParams::WhatsappBusinessAccount::OrHash
            ),
          idempotency_key: String,
          x_profile_id: String,
          request_options: Sentdm::RequestOptions::OrHash
        ).returns(Sentdm::APIResponseOfProfileDetail)
      end
      def create(
        # Body param: Deprecated. Accepted and ignored. Contact and template sharing
        # between sender profiles is gone — a profile sees only what it owns, and the
        # organization still sees all of its profiles' contacts and templates through
        # read-time widening. The four columns behind these flags were dropped by
        # M260720120000.
        #
        # Bound rather than dropped so the properties survive on the wire and in a
        # generated client: an SDK that assigns them keeps compiling, which is the
        # compatibility this exists for. Deliberately not refused either — a 400 would
        # break an integration that is otherwise working, and the capability they ask for
        # is gone either way. Same rule as SendingPhoneNumberProfileId.
        #
        # The read is what makes this survivable: every profile reports all four as false,
        # so a caller that checks its own write can see it did not take. Requests carrying
        # one are logged, so we can tell when nobody sends them any more and the fields
        # can go for real.
        allow_contact_sharing: nil,
        # Body param
        allow_template_sharing: nil,
        # Body param: Legacy contact validated on explicit profile billing selections at
        # creation and on switches to profile billing. Supplying a contact does not update
        # invoice delivery.
        billing_contact: nil,
        # Body param: Omission defaults to profile without requiring billing_contact.
        # Explicit profile or profile_and_organization requires billing_contact. Use
        # organization for organization billing.
        billing_model: nil,
        # Body param: Brand and KYC data grouped into contact, business, and compliance
        # sections
        brand: nil,
        # Body param: Profile description (optional)
        description: nil,
        # Body param: HTTP or HTTPS icon URL. On PATCH, an empty string clears it.
        icon: nil,
        # Body param
        inherit_contacts: nil,
        # Body param: Whether this profile inherits TCR brand from organization (default:
        # false)
        inherit_tcr_brand: nil,
        # Body param: Whether this profile inherits TCR campaign from organization
        # (default: false)
        inherit_tcr_campaign: nil,
        # Body param
        inherit_templates: nil,
        # Body param: Profile name (required)
        name: nil,
        # Body param: Deprecated. Omit this field. No card is registered or forwarded to a
        # payment processor.
        payment_details: nil,
        # Body param: Set to true to simulate this change. Validation can read live data.
        # Rate limits and replay handling still apply.
        sandbox: nil,
        # Body param: Profile short name/abbreviation (optional). Must be 3–11 characters,
        # contain only letters, numbers, and spaces, and include at least one letter.
        # Example: "SALES", "Mkt 2", "Support1".
        short_name: nil,
        # Body param: Direct WhatsApp Business Account credentials for a profile. An
        # omitted account leaves WhatsApp unconfigured; it is never inherited. Credentials
        # must be obtained from Meta Business Manager by creating a System User with
        # whatsapp_business_messaging and whatsapp_business_management scopes.
        whatsapp_business_account: nil,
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

      # **Deprecated.** This endpoint is replaced by `/v3/sender-profiles` and will be
      # removed in a future release. New integrations should use `/v3/sender-profiles`,
      # which models a profile's markets, compliance, brand, campaigns and billing
      # explicitly.
      #
      # Retrieves detailed information about a specific sender profile within an
      # organization, including brand and KYC information if a brand has been
      # configured.
      sig do
        params(
          profile_id: String,
          x_profile_id: String,
          request_options: Sentdm::RequestOptions::OrHash
        ).returns(Sentdm::APIResponseOfProfileDetail)
      end
      def retrieve(
        # Profile ID from route parameter
        profile_id,
        # An organization can select one of its profiles. The caller's own UUID leaves
        # scope unchanged. A profile key cannot select another account.
        x_profile_id: nil,
        request_options: {}
      )
      end

      # **Deprecated.** This endpoint is replaced by `/v3/sender-profiles` and will be
      # removed in a future release. New integrations should use `/v3/sender-profiles`,
      # which models a profile's markets, compliance, brand, campaigns and billing
      # explicitly.
      #
      # Updates a profile's configuration and settings. Requires admin role in the
      # organization: a signed-in admin, or an API key issued with the admin role.
      # Supply at least one supported change. An SMS number can be changed on its own.
      # Number transfers involve separate operations. If release or association fails,
      # other profile edits may already be saved and the old number may have been
      # released. Check assignments before retrying. Replace an existing US SMS sender
      # with a US number. Without a US sender, a first non-US assignment adds a sender
      # in that market and `sending_phone_number` stays null. Check
      # `GET /v3/channels/sms` for market senders. A number being released cannot be the
      # final sender on the other channel. A WhatsApp-only change cannot release a
      # number used by SMS in any market, MMS or voice. Configure WhatsApp on the
      # profile before assigning a WhatsApp number. Changing the number clears its old
      # Meta phone number ID. The new number needs registration before it can send. An
      # empty `sending_phone_number` releases the current US sender when paired with
      # another supported edit. Empty input alone returns 400. Whitespace alone is
      # ignored. Set `short_name` to `""` to clear it. Omission, null and
      # whitespace-only input leave it unchanged.
      #
      # ## Brand Management
      #
      # Include the optional `brand` field to create or update the brand associated with
      # this profile. The brand holds KYC and TCR compliance data (legal business info,
      # contact details, messaging vertical). Once a brand has been submitted to TCR it
      # cannot be modified. Setting `inherit_tcr_brand: true` and providing `brand` in
      # the same request is not allowed.
      #
      # ## Payment Details
      #
      # Only `billing_model` changes billing. Switching to `profile` or
      # `profile_and_organization` requires `billing_contact`. It is validated for
      # compatibility but does not change the invoice recipient. A change of payer
      # returns `400` while the current payer has a negative balance. Sandbox checks
      # billing transitions only for an existing profile you administer in this
      # organization, and does not check the payer's balance: a change it accepts can
      # still return `400` live. A request with only `billing_contact` returns `400`. Do
      # not send `payment_details`: this route does not register a card. Manage payment
      # methods in the dashboard.
      #
      # ## Deprecated fields
      #
      # `sending_phone_number_profile_id` and `sending_whatsapp_number_profile_id` are
      # **accepted and ignored**. Sender borrowing is gone: a profile cannot send from
      # another profile's number, because two profiles behind one sender makes an
      # inbound reply and a delivery receipt ambiguous about whose they are.
      #
      # Neither field counts as a change. Sending only retired fields returns `400`.
      # Both read back as `null`.
      #
      # Give the profile a sender of its own instead — `POST /v3/channels/sms` or
      # `POST /v3/channels/whatsapp`, sent with the `x-profile-id` header naming it.
      sig do
        params(
          profile_id: String,
          allow_contact_sharing: T.nilable(T::Boolean),
          allow_number_change_during_onboarding: T.nilable(T::Boolean),
          allow_template_sharing: T.nilable(T::Boolean),
          billing_contact: T.nilable(Sentdm::BillingContactInfo::OrHash),
          billing_model: T.nilable(String),
          brand: T.nilable(Sentdm::BrandsBrandData::OrHash),
          description: T.nilable(String),
          icon: T.nilable(String),
          inherit_contacts: T.nilable(T::Boolean),
          inherit_tcr_brand: T.nilable(T::Boolean),
          inherit_tcr_campaign: T.nilable(T::Boolean),
          inherit_templates: T.nilable(T::Boolean),
          name: T.nilable(String),
          payment_details: T.nilable(Sentdm::PaymentDetails::OrHash),
          sandbox: T::Boolean,
          sending_phone_number: T.nilable(String),
          sending_phone_number_profile_id: T.nilable(String),
          sending_whatsapp_number_profile_id: T.nilable(String),
          short_name: T.nilable(String),
          whatsapp_phone_number: T.nilable(String),
          idempotency_key: String,
          x_profile_id: String,
          request_options: Sentdm::RequestOptions::OrHash
        ).returns(Sentdm::APIResponseOfProfileDetail)
      end
      def update(
        # Path param: Profile ID from route parameter
        profile_id,
        # Body param: Deprecated. Accepted and ignored. Contact and template sharing
        # between sender profiles is gone — a profile sees only what it owns, and the
        # organization still sees all of its profiles' contacts and templates through
        # read-time widening. The four columns behind these flags were dropped by
        # M260720120000.
        #
        # Retired the same way as SendingPhoneNumberProfileId, and for the same reason:
        # the properties stay bound so an SDK that assigns them keeps compiling, and a 400
        # would break a working integration over a capability that is gone regardless.
        # Every profile reports all four as false, so a caller that checks its own write
        # can see it did not take.
        allow_contact_sharing: nil,
        # Body param: Whether number changes are allowed during onboarding (optional)
        allow_number_change_during_onboarding: nil,
        # Body param
        allow_template_sharing: nil,
        # Body param: Legacy contact validated on explicit profile billing selections at
        # creation and on switches to profile billing. Supplying a contact does not update
        # invoice delivery.
        billing_contact: nil,
        # Body param: Billing model: profile, organization, or profile_and_organization
        # (optional). Switching to either profile billing model requires billing_contact.
        #
        # - "organization": the organization's billing details are used; no profile-level
        #   billing info needed.
        # - "profile": the profile is billed independently.
        # - "profile_and_organization": the profile is billed first with the organization
        #   as fallback.
        billing_model: nil,
        # Body param: Brand and KYC data grouped into contact, business, and compliance
        # sections
        brand: nil,
        # Body param: Profile description (optional)
        description: nil,
        # Body param: HTTP or HTTPS icon URL. On PATCH, an empty string clears it.
        icon: nil,
        # Body param
        inherit_contacts: nil,
        # Body param: Whether this profile inherits TCR brand from organization (optional)
        inherit_tcr_brand: nil,
        # Body param: Whether this profile inherits TCR campaign from organization
        # (optional)
        inherit_tcr_campaign: nil,
        # Body param
        inherit_templates: nil,
        # Body param: Profile name (optional)
        name: nil,
        # Body param: Deprecated. Omit this field. No card is registered or forwarded to a
        # payment processor.
        payment_details: nil,
        # Body param: Set to true to simulate this change. Validation can read live data.
        # Rate limits and replay handling still apply.
        sandbox: nil,
        # Body param: Direct phone number for SMS sending (optional). Replace a US sender
        # with another US number. With no US sender, a first non-US assignment appears in
        # GET /v3/channels/sms and leaves the profile's US sending_phone_number null. An
        # empty string alongside another supported edit releases the current US sender.
        # Empty input alone returns 400. Omission, null and whitespace leave the number
        # unchanged.
        sending_phone_number: nil,
        # Body param: Deprecated. Accepted and ignored. Sender borrowing is gone: a
        # profile cannot send from another profile's SMS number. This field reads back as
        # null. A request with only retired fields returns 400.
        #
        # Give the profile a sender of its own instead: POST /v3/channels/sms with the
        # x-profile-id header naming it.
        sending_phone_number_profile_id: nil,
        # Body param
        sending_whatsapp_number_profile_id: nil,
        # Body param: Set to an empty string to clear. Omit or send null to leave
        # unchanged. A new name must be 3–11 ASCII letters, digits and spaces, including
        # at least one letter. Whitespace alone is ignored.
        short_name: nil,
        # Body param: Direct phone number for WhatsApp sending (optional). An empty string
        # clears it. The profile changes after the inventory transfer succeeds. A
        # replacement needs its own Meta registration before it can send.
        whatsapp_phone_number: nil,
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

      # **Deprecated.** This endpoint is replaced by `/v3/sender-profiles` and will be
      # removed in a future release. New integrations should use `/v3/sender-profiles`,
      # which models a profile's markets, compliance, brand, campaigns and billing
      # explicitly.
      #
      # Retrieves all sender profiles within an organization, including brand
      # information for each profile. Profiles represent different brands, departments,
      # or use cases within an organization, each with their own messaging
      # configuration. When authenticated as a specific sender profile, only that
      # profile is returned.
      sig do
        params(
          x_profile_id: String,
          request_options: Sentdm::RequestOptions::OrHash
        ).returns(Sentdm::APIResponseOfProfilesList)
      end
      def list(
        # An organization can select one of its profiles. The caller's own UUID leaves
        # scope unchanged. A profile key cannot select another account.
        x_profile_id: nil,
        request_options: {}
      )
      end

      # **Deprecated.** This endpoint is replaced by `/v3/sender-profiles` and will be
      # removed in a future release. New integrations should use `/v3/sender-profiles`,
      # which models a profile's markets, compliance, brand, campaigns and billing
      # explicitly.
      #
      # Soft deletes a sender profile. The profile will be marked as deleted but data is
      # retained. Resource cleanup is best effort. Numbers may remain assigned. WhatsApp
      # deregistration is attempted only for the last live account using the number.
      # Requires admin role in the organization: a signed-in admin, or an API key issued
      # with the admin role.
      #
      # A number it holds that your WhatsApp Business Account still carries refuses the
      # delete with a `409 CONFLICT_012`, and nothing is deleted: the number would
      # return to our shared inventory while Meta still routes WhatsApp to it, and only
      # you can take it off the account — deregister **and** delete it in WhatsApp
      # Manager, then try again. A `409 CONFLICT_013` means the account could not be
      # read, so we cannot tell.
      sig do
        params(
          profile_id: String,
          sandbox: T::Boolean,
          x_profile_id: String,
          request_options: Sentdm::RequestOptions::OrHash
        ).void
      end
      def delete(
        # Path param: Profile ID from route parameter
        profile_id,
        # Body param: Set to true to simulate this change. Validation can read live data.
        # Rate limits and replay handling still apply.
        sandbox: nil,
        # Header param: An organization can select one of its profiles. The caller's own
        # UUID leaves scope unchanged. A profile key cannot select another account.
        x_profile_id: nil,
        request_options: {}
      )
      end

      # **Deprecated.** This endpoint is replaced by `/v3/sender-profiles` and will be
      # removed in a future release. New integrations should use `/v3/sender-profiles`,
      # which models a profile's markets, compliance, brand, campaigns and billing
      # explicitly.
      #
      # Checks setup prerequisites in order. A failure returns 400 at that step; correct
      # it and retry to check the remaining steps. An already onboarded profile that
      # passes the initial checks returns 200. Otherwise a successful request returns
      # 202 and starts background provisioning. Sent attempts to report the outcome to
      # `webHookUrl`. A 202 does not guarantee activation or callback delivery.
      #
      # Requires admin role: a signed-in admin, or an API key issued with the admin
      # role. The key can be the organization's or the profile's own, and its account
      # must be an admin or owner of the profile, or of the organization it belongs to.
      # The key a new profile is issued is a developer key and is refused.
      #
      # Live setup checks the following prerequisites. The last check applies only to
      # profiles that still need onboarding. Sandbox returns a simulated 202 after
      # access checks and skips provisioning.
      #
      # - Profile must have a name, short name, and description (short name max 50
      #   characters, description max 5000)
      # - webHookUrl must be supplied on the request
      # - A KYC form submission is required
      # - A brand is required, either on the profile or inherited from the parent
      #   organization
      # - TCR applications must have at least one campaign, own or inherited
      # - Main destinations outside the US must satisfy the applicable document groups
      # - TCR applications must state whether they inherit the organization's TCR brand
      #   and campaign
      #
      # Outcome:
      #
      # - Successful onboarding sets the profile's public status to `approved`. Check
      #   the brand, campaigns and channels separately for registration and
      #   availability.
      # - A profile can complete setup without WhatsApp.
      # - If the callback does not arrive, read the profile before retrying. A failed
      #   attempt can leave some setup steps complete.
      sig do
        params(
          profile_id: String,
          web_hook_url: String,
          sandbox: T::Boolean,
          idempotency_key: String,
          x_profile_id: String,
          request_options: Sentdm::RequestOptions::OrHash
        ).returns(Sentdm::APIResponseOfProfileCompletionResult)
      end
      def complete(
        # Path param: Profile ID from route
        profile_id,
        # Body param: Public HTTPS callback. Local and private destinations, numeric host
        # shortcuts and restricted ports are rejected.
        web_hook_url:,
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
