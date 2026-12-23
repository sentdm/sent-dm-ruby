# frozen_string_literal: true

module Sentdm
  module Models
    # @see Sentdm::Resources::Profiles#update
    class ProfileUpdateParams < Sentdm::Internal::Type::BaseModel
      extend Sentdm::Internal::Type::RequestParameters::Converter
      include Sentdm::Internal::Type::RequestParameters

      # @!attribute profile_id
      #
      #   @return [String]
      required :profile_id, String

      # @!attribute allow_contact_sharing
      #   @deprecated
      #
      #   Deprecated. Accepted and ignored. Contact and template sharing between sender
      #   profiles is gone — a profile sees only what it owns, and the organization still
      #   sees all of its profiles' contacts and templates through read-time widening. The
      #   four columns behind these flags were dropped by M260720120000.
      #
      #   Retired the same way as SendingPhoneNumberProfileId, and for the same reason:
      #   the properties stay bound so an SDK that assigns them keeps compiling, and a 400
      #   would break a working integration over a capability that is gone regardless.
      #   Every profile reports all four as false, so a caller that checks its own write
      #   can see it did not take.
      #
      #   @return [Boolean, nil]
      optional :allow_contact_sharing, Sentdm::Internal::Type::Boolean, nil?: true

      # @!attribute allow_number_change_during_onboarding
      #   Whether number changes are allowed during onboarding (optional)
      #
      #   @return [Boolean, nil]
      optional :allow_number_change_during_onboarding, Sentdm::Internal::Type::Boolean, nil?: true

      # @!attribute allow_template_sharing
      #   @deprecated
      #
      #   @return [Boolean, nil]
      optional :allow_template_sharing, Sentdm::Internal::Type::Boolean, nil?: true

      # @!attribute billing_contact
      #   Required when switching to profile or profile_and_organization. Validated but
      #   never saved. A request with only this field returns 400, including in sandbox.
      #
      #   @return [Sentdm::Models::BillingContactInfo, Object, nil]
      optional :billing_contact, union: -> { Sentdm::ProfileUpdateParams::BillingContact }, nil?: true

      # @!attribute billing_model
      #   Billing model: profile, organization, or profile_and_organization (optional).
      #   Switching to either profile billing model requires billing_contact.
      #
      #   - "organization": the organization's billing details are used; no profile-level
      #     billing info needed.
      #   - "profile": the profile is billed independently.
      #   - "profile_and_organization": the profile is billed first with the organization
      #     as fallback.
      #
      #   @return [Symbol, Sentdm::Models::ProfileUpdateParams::BillingModel, nil]
      optional :billing_model, enum: -> { Sentdm::ProfileUpdateParams::BillingModel }, nil?: true

      # @!attribute brand
      #   Brand and KYC information for this profile (optional). When provided, creates or
      #   updates the brand associated with this profile. Cannot be set when
      #   inherit_tcr_brand is true. Once a brand has been submitted to TCR it cannot be
      #   modified.
      #
      #   @return [Sentdm::Models::BrandsBrandData, Object, nil]
      optional :brand, union: -> { Sentdm::ProfileUpdateParams::Brand }, nil?: true

      # @!attribute description
      #   Profile description (optional)
      #
      #   @return [String, nil]
      optional :description, String, nil?: true

      # @!attribute icon
      #   Profile icon URL (optional)
      #
      #   @return [String, nil]
      optional :icon, String, nil?: true

      # @!attribute inherit_contacts
      #   @deprecated
      #
      #   @return [Boolean, nil]
      optional :inherit_contacts, Sentdm::Internal::Type::Boolean, nil?: true

      # @!attribute inherit_tcr_brand
      #   Whether this profile inherits TCR brand from organization (optional)
      #
      #   @return [Boolean, nil]
      optional :inherit_tcr_brand, Sentdm::Internal::Type::Boolean, nil?: true

      # @!attribute inherit_tcr_campaign
      #   Whether this profile inherits TCR campaign from organization (optional)
      #
      #   @return [Boolean, nil]
      optional :inherit_tcr_campaign, Sentdm::Internal::Type::Boolean, nil?: true

      # @!attribute inherit_templates
      #   @deprecated
      #
      #   @return [Boolean, nil]
      optional :inherit_templates, Sentdm::Internal::Type::Boolean, nil?: true

      # @!attribute name
      #   Profile name (optional)
      #
      #   @return [String, nil]
      optional :name, String, nil?: true

      # @!attribute payment_details
      #   @deprecated
      #
      #   Deprecated. Omit this field. No card is registered or forwarded to a payment
      #   processor.
      #
      #   @return [Sentdm::Models::PaymentDetails, Object, nil]
      optional :payment_details, union: -> { Sentdm::ProfileUpdateParams::PaymentDetails }, nil?: true

      # @!attribute sandbox
      #   Set to true to simulate this change. Validation can read live data. Rate limits
      #   and replay handling still apply.
      #
      #   @return [Boolean, nil]
      optional :sandbox, Sentdm::Internal::Type::Boolean

      # @!attribute sending_phone_number
      #   Direct phone number for SMS sending (optional). Replace a US sender with another
      #   US number. Blank input leaves the current number in place and does not count as
      #   a change.
      #
      #   @return [String, nil]
      optional :sending_phone_number, String, nil?: true

      # @!attribute sending_phone_number_profile_id
      #   @deprecated
      #
      #   Deprecated. Accepted and ignored. Sender borrowing is gone: a profile cannot
      #   send from another profile's SMS number. This field reads back as null. A request
      #   with only retired fields returns 400.
      #
      #   Give the profile a sender of its own instead: POST /v3/channels/sms with the
      #   x-profile-id header naming it.
      #
      #   @return [String, nil]
      optional :sending_phone_number_profile_id, String, nil?: true

      # @!attribute sending_whatsapp_number_profile_id
      #   @deprecated
      #
      #   @return [String, nil]
      optional :sending_whatsapp_number_profile_id, String, nil?: true

      # @!attribute short_name
      #   Set to an empty string to clear. Omit or send null to leave unchanged. A new
      #   name must be 3–11 ASCII letters, digits and spaces, including at least one
      #   letter. Whitespace alone is ignored.
      #
      #   @return [String, nil]
      optional :short_name, String, nil?: true

      # @!attribute whatsapp_phone_number
      #   Direct phone number for WhatsApp sending (optional)
      #
      #   @return [String, nil]
      optional :whatsapp_phone_number, String, nil?: true

      # @!attribute idempotency_key
      #
      #   @return [String, nil]
      optional :idempotency_key, String

      # @!attribute x_profile_id
      #
      #   @return [String, nil]
      optional :x_profile_id, String

      # @!method initialize(profile_id:, allow_contact_sharing: nil, allow_number_change_during_onboarding: nil, allow_template_sharing: nil, billing_contact: nil, billing_model: nil, brand: nil, description: nil, icon: nil, inherit_contacts: nil, inherit_tcr_brand: nil, inherit_tcr_campaign: nil, inherit_templates: nil, name: nil, payment_details: nil, sandbox: nil, sending_phone_number: nil, sending_phone_number_profile_id: nil, sending_whatsapp_number_profile_id: nil, short_name: nil, whatsapp_phone_number: nil, idempotency_key: nil, x_profile_id: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Sentdm::Models::ProfileUpdateParams} for more details.
      #
      #   @param profile_id [String]
      #
      #   @param allow_contact_sharing [Boolean, nil] Deprecated. Accepted and ignored. Contact and template sharing between sender pr
      #
      #   @param allow_number_change_during_onboarding [Boolean, nil] Whether number changes are allowed during onboarding (optional)
      #
      #   @param allow_template_sharing [Boolean, nil]
      #
      #   @param billing_contact [Sentdm::Models::BillingContactInfo, Object, nil] Required when switching to profile or profile_and_organization. Validated but ne
      #
      #   @param billing_model [Symbol, Sentdm::Models::ProfileUpdateParams::BillingModel, nil] Billing model: profile, organization, or profile_and_organization (optional).
      #
      #   @param brand [Sentdm::Models::BrandsBrandData, Object, nil] Brand and KYC information for this profile (optional).
      #
      #   @param description [String, nil] Profile description (optional)
      #
      #   @param icon [String, nil] Profile icon URL (optional)
      #
      #   @param inherit_contacts [Boolean, nil]
      #
      #   @param inherit_tcr_brand [Boolean, nil] Whether this profile inherits TCR brand from organization (optional)
      #
      #   @param inherit_tcr_campaign [Boolean, nil] Whether this profile inherits TCR campaign from organization (optional)
      #
      #   @param inherit_templates [Boolean, nil]
      #
      #   @param name [String, nil] Profile name (optional)
      #
      #   @param payment_details [Sentdm::Models::PaymentDetails, Object, nil] Deprecated. Omit this field. No card is registered or forwarded to a payment pro
      #
      #   @param sandbox [Boolean] Set to true to simulate this change. Validation can read live data. Rate limits
      #
      #   @param sending_phone_number [String, nil] Direct phone number for SMS sending (optional). Replace a US sender with another
      #
      #   @param sending_phone_number_profile_id [String, nil] Deprecated. Accepted and ignored. Sender borrowing is gone: a profile cannot sen
      #
      #   @param sending_whatsapp_number_profile_id [String, nil]
      #
      #   @param short_name [String, nil] Set to an empty string to clear. Omit or send null to leave unchanged. A new nam
      #
      #   @param whatsapp_phone_number [String, nil] Direct phone number for WhatsApp sending (optional)
      #
      #   @param idempotency_key [String]
      #
      #   @param x_profile_id [String]
      #
      #   @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}]

      # Required when switching to profile or profile_and_organization. Validated but
      # never saved. A request with only this field returns 400, including in sandbox.
      module BillingContact
        extend Sentdm::Internal::Type::Union

        # Legacy contact validated on explicit profile billing selections at creation and on
        # switches to profile billing. Supplying a contact does not update invoice delivery.
        variant -> { Sentdm::BillingContactInfo }

        variant Sentdm::Internal::Type::Unknown

        # @!method self.variants
        #   @return [Array(Sentdm::Models::BillingContactInfo, Object)]
      end

      # Billing model: profile, organization, or profile_and_organization (optional).
      # Switching to either profile billing model requires billing_contact.
      #
      # - "organization": the organization's billing details are used; no profile-level
      #   billing info needed.
      # - "profile": the profile is billed independently.
      # - "profile_and_organization": the profile is billed first with the organization
      #   as fallback.
      module BillingModel
        extend Sentdm::Internal::Type::Enum

        PROFILE = :profile
        ORGANIZATION = :organization
        PROFILE_AND_ORGANIZATION = :profile_and_organization

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # Brand and KYC information for this profile (optional). When provided, creates or
      # updates the brand associated with this profile. Cannot be set when
      # inherit_tcr_brand is true. Once a brand has been submitted to TCR it cannot be
      # modified.
      module Brand
        extend Sentdm::Internal::Type::Union

        # Brand and KYC data grouped into contact, business, and compliance sections
        variant -> { Sentdm::BrandsBrandData }

        variant Sentdm::Internal::Type::Unknown

        # @!method self.variants
        #   @return [Array(Sentdm::Models::BrandsBrandData, Object)]
      end

      # @deprecated
      #
      # Deprecated. Omit this field. No card is registered or forwarded to a payment
      # processor.
      module PaymentDetails
        extend Sentdm::Internal::Type::Union

        variant -> { Sentdm::PaymentDetails }

        variant Sentdm::Internal::Type::Unknown

        # @!method self.variants
        #   @return [Array(Sentdm::Models::PaymentDetails, Object)]
      end
    end
  end
end
