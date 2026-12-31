# frozen_string_literal: true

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
      # @return [Sentdm::Resources::Profiles::Campaigns]
      attr_reader :campaigns

      # @deprecated
      #
      # Some parameter documentations has been truncated, see
      # {Sentdm::Models::ProfileCreateParams} for more details.
      #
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
      #
      # @overload create(allow_contact_sharing: nil, allow_template_sharing: nil, billing_contact: nil, billing_model: nil, brand: nil, description: nil, icon: nil, inherit_contacts: nil, inherit_tcr_brand: nil, inherit_tcr_campaign: nil, inherit_templates: nil, name: nil, payment_details: nil, sandbox: nil, short_name: nil, whatsapp_business_account: nil, idempotency_key: nil, x_profile_id: nil, request_options: {})
      #
      # @param allow_contact_sharing [Boolean, nil] Body param: Deprecated. Accepted and ignored. Contact and template sharing betwe
      #
      # @param allow_template_sharing [Boolean, nil] Body param
      #
      # @param billing_contact [Sentdm::Models::BillingContactInfo, nil] Body param: Legacy contact validated on explicit profile billing selections at c
      #
      # @param billing_model [String, nil] Body param: Omission defaults to profile without requiring billing_contact. Expl
      #
      # @param brand [Sentdm::Models::BrandsBrandData, nil] Body param: Brand and KYC data grouped into contact, business, and compliance se
      #
      # @param description [String, nil] Body param: Profile description (optional)
      #
      # @param icon [String, nil] Body param: HTTP or HTTPS icon URL. On PATCH, an empty string clears it.
      #
      # @param inherit_contacts [Boolean, nil] Body param
      #
      # @param inherit_tcr_brand [Boolean, nil] Body param: Whether this profile inherits TCR brand from organization (default:
      #
      # @param inherit_tcr_campaign [Boolean, nil] Body param: Whether this profile inherits TCR campaign from organization (defaul
      #
      # @param inherit_templates [Boolean, nil] Body param
      #
      # @param name [String] Body param: Profile name (required)
      #
      # @param payment_details [Sentdm::Models::PaymentDetails, nil] Body param: Deprecated. Omit this field. No card is registered or forwarded to a
      #
      # @param sandbox [Boolean] Body param: Set to true to simulate this change. Validation can read live data.
      #
      # @param short_name [String, nil] Body param: Profile short name/abbreviation (optional). Must be 3–11 characters,
      #
      # @param whatsapp_business_account [Sentdm::Models::ProfileCreateParams::WhatsappBusinessAccount, nil] Body param: Direct WhatsApp Business Account credentials for a profile.
      #
      # @param idempotency_key [String] Header param: Use a fresh key per operation. Use 1–255 letters, decimal digits,
      #
      # @param x_profile_id [String] Header param: An organization can select one of its profiles. The caller's own U
      #
      # @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Sentdm::Models::APIResponseOfProfileDetail]
      #
      # @see Sentdm::Models::ProfileCreateParams
      def create(params = {})
        parsed, options = Sentdm::ProfileCreateParams.dump_request(params)
        header_params = {idempotency_key: "idempotency-key", x_profile_id: "x-profile-id"}
        @client.request(
          method: :post,
          path: "v3/profiles",
          headers: parsed.slice(*header_params.keys).transform_keys(header_params),
          body: parsed.except(*header_params.keys),
          model: Sentdm::APIResponseOfProfileDetail,
          options: options
        )
      end

      # @deprecated
      #
      # Some parameter documentations has been truncated, see
      # {Sentdm::Models::ProfileRetrieveParams} for more details.
      #
      # **Deprecated.** This endpoint is replaced by `/v3/sender-profiles` and will be
      # removed in a future release. New integrations should use `/v3/sender-profiles`,
      # which models a profile's markets, compliance, brand, campaigns and billing
      # explicitly.
      #
      # Retrieves detailed information about a specific sender profile within an
      # organization, including brand and KYC information if a brand has been
      # configured.
      #
      # @overload retrieve(profile_id, x_profile_id: nil, request_options: {})
      #
      # @param profile_id [String] Profile ID from route parameter
      #
      # @param x_profile_id [String] An organization can select one of its profiles. The caller's own UUID leaves sco
      #
      # @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Sentdm::Models::APIResponseOfProfileDetail]
      #
      # @see Sentdm::Models::ProfileRetrieveParams
      def retrieve(profile_id, params = {})
        parsed, options = Sentdm::ProfileRetrieveParams.dump_request(params)
        @client.request(
          method: :get,
          path: ["v3/profiles/%1$s", profile_id],
          headers: parsed.transform_keys(x_profile_id: "x-profile-id"),
          model: Sentdm::APIResponseOfProfileDetail,
          options: options
        )
      end

      # @deprecated
      #
      # Some parameter documentations has been truncated, see
      # {Sentdm::Models::ProfileUpdateParams} for more details.
      #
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
      #
      # @overload update(profile_id, allow_contact_sharing: nil, allow_number_change_during_onboarding: nil, allow_template_sharing: nil, billing_contact: nil, billing_model: nil, brand: nil, description: nil, icon: nil, inherit_contacts: nil, inherit_tcr_brand: nil, inherit_tcr_campaign: nil, inherit_templates: nil, name: nil, payment_details: nil, sandbox: nil, sending_phone_number: nil, sending_phone_number_profile_id: nil, sending_whatsapp_number_profile_id: nil, short_name: nil, whatsapp_phone_number: nil, idempotency_key: nil, x_profile_id: nil, request_options: {})
      #
      # @param profile_id [String] Path param: Profile ID from route parameter
      #
      # @param allow_contact_sharing [Boolean, nil] Body param: Deprecated. Accepted and ignored. Contact and template sharing betwe
      #
      # @param allow_number_change_during_onboarding [Boolean, nil] Body param: Whether number changes are allowed during onboarding (optional)
      #
      # @param allow_template_sharing [Boolean, nil] Body param
      #
      # @param billing_contact [Sentdm::Models::BillingContactInfo, nil] Body param: Legacy contact validated on explicit profile billing selections at c
      #
      # @param billing_model [String, nil] Body param: Billing model: profile, organization, or profile_and_organization (o
      #
      # @param brand [Sentdm::Models::BrandsBrandData, nil] Body param: Brand and KYC data grouped into contact, business, and compliance se
      #
      # @param description [String, nil] Body param: Profile description (optional)
      #
      # @param icon [String, nil] Body param: HTTP or HTTPS icon URL. On PATCH, an empty string clears it.
      #
      # @param inherit_contacts [Boolean, nil] Body param
      #
      # @param inherit_tcr_brand [Boolean, nil] Body param: Whether this profile inherits TCR brand from organization (optional)
      #
      # @param inherit_tcr_campaign [Boolean, nil] Body param: Whether this profile inherits TCR campaign from organization (option
      #
      # @param inherit_templates [Boolean, nil] Body param
      #
      # @param name [String, nil] Body param: Profile name (optional)
      #
      # @param payment_details [Sentdm::Models::PaymentDetails, nil] Body param: Deprecated. Omit this field. No card is registered or forwarded to a
      #
      # @param sandbox [Boolean] Body param: Set to true to simulate this change. Validation can read live data.
      #
      # @param sending_phone_number [String, nil] Body param: Direct phone number for SMS sending (optional). Replace a US sender
      #
      # @param sending_phone_number_profile_id [String, nil] Body param: Deprecated. Accepted and ignored. Sender borrowing is gone: a profil
      #
      # @param sending_whatsapp_number_profile_id [String, nil] Body param
      #
      # @param short_name [String, nil] Body param: Set to an empty string to clear. Omit or send null to leave unchange
      #
      # @param whatsapp_phone_number [String, nil] Body param: Direct phone number for WhatsApp sending (optional). An empty string
      #
      # @param idempotency_key [String] Header param: Use a fresh key per operation. Use 1–255 letters, decimal digits,
      #
      # @param x_profile_id [String] Header param: An organization can select one of its profiles. The caller's own U
      #
      # @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Sentdm::Models::APIResponseOfProfileDetail]
      #
      # @see Sentdm::Models::ProfileUpdateParams
      def update(profile_id, params = {})
        parsed, options = Sentdm::ProfileUpdateParams.dump_request(params)
        header_params = {idempotency_key: "idempotency-key", x_profile_id: "x-profile-id"}
        @client.request(
          method: :patch,
          path: ["v3/profiles/%1$s", profile_id],
          headers: parsed.slice(*header_params.keys).transform_keys(header_params),
          body: parsed.except(*header_params.keys),
          model: Sentdm::APIResponseOfProfileDetail,
          options: options
        )
      end

      # @deprecated
      #
      # Some parameter documentations has been truncated, see
      # {Sentdm::Models::ProfileListParams} for more details.
      #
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
      #
      # @overload list(x_profile_id: nil, request_options: {})
      #
      # @param x_profile_id [String] An organization can select one of its profiles. The caller's own UUID leaves sco
      #
      # @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Sentdm::Models::APIResponseOfProfilesList]
      #
      # @see Sentdm::Models::ProfileListParams
      def list(params = {})
        parsed, options = Sentdm::ProfileListParams.dump_request(params)
        @client.request(
          method: :get,
          path: "v3/profiles",
          headers: parsed.transform_keys(x_profile_id: "x-profile-id"),
          model: Sentdm::APIResponseOfProfilesList,
          options: options
        )
      end

      # @deprecated
      #
      # Some parameter documentations has been truncated, see
      # {Sentdm::Models::ProfileDeleteParams} for more details.
      #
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
      #
      # @overload delete(profile_id, sandbox: nil, x_profile_id: nil, request_options: {})
      #
      # @param profile_id [String] Path param: Profile ID from route parameter
      #
      # @param sandbox [Boolean] Body param: Set to true to simulate this change. Validation can read live data.
      #
      # @param x_profile_id [String] Header param: An organization can select one of its profiles. The caller's own U
      #
      # @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [nil]
      #
      # @see Sentdm::Models::ProfileDeleteParams
      def delete(profile_id, params = {})
        parsed, options = Sentdm::ProfileDeleteParams.dump_request(params)
        header_params = {x_profile_id: "x-profile-id"}
        @client.request(
          method: :delete,
          path: ["v3/profiles/%1$s", profile_id],
          headers: parsed.slice(*header_params.keys).transform_keys(header_params),
          body: parsed.except(*header_params.keys),
          model: NilClass,
          options: options
        )
      end

      # @deprecated
      #
      # Some parameter documentations has been truncated, see
      # {Sentdm::Models::ProfileCompleteParams} for more details.
      #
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
      #
      # @overload complete(profile_id, web_hook_url:, sandbox: nil, idempotency_key: nil, x_profile_id: nil, request_options: {})
      #
      # @param profile_id [String] Path param: Profile ID from route
      #
      # @param web_hook_url [String] Body param: Public HTTPS callback. Local and private destinations, numeric host
      #
      # @param sandbox [Boolean] Body param: Set to true to simulate this change. Validation can read live data.
      #
      # @param idempotency_key [String] Header param: Use a fresh key per operation. Use 1–255 letters, decimal digits,
      #
      # @param x_profile_id [String] Header param: An organization can select one of its profiles. The caller's own U
      #
      # @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Sentdm::Models::APIResponseOfProfileCompletionResult]
      #
      # @see Sentdm::Models::ProfileCompleteParams
      def complete(profile_id, params)
        parsed, options = Sentdm::ProfileCompleteParams.dump_request(params)
        header_params = {idempotency_key: "idempotency-key", x_profile_id: "x-profile-id"}
        @client.request(
          method: :post,
          path: ["v3/profiles/%1$s/complete", profile_id],
          headers: parsed.slice(*header_params.keys).transform_keys(header_params),
          body: parsed.except(*header_params.keys),
          model: Sentdm::APIResponseOfProfileCompletionResult,
          options: options
        )
      end

      # @api private
      #
      # @param client [Sentdm::Client]
      def initialize(client:)
        @client = client
        @campaigns = Sentdm::Resources::Profiles::Campaigns.new(client: client)
      end
    end
  end
end
