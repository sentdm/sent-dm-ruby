# frozen_string_literal: true

module Sentdm
  module Models
    # @see Sentdm::Resources::Profiles#create
    class ProfileCreateParams < Sentdm::Internal::Type::BaseModel
      extend Sentdm::Internal::Type::RequestParameters::Converter
      include Sentdm::Internal::Type::RequestParameters

      # @!attribute allow_contact_sharing
      #   @deprecated
      #
      #   Deprecated. Accepted and ignored. Contact and template sharing between sender
      #   profiles is gone — a profile sees only what it owns, and the organization still
      #   sees all of its profiles' contacts and templates through read-time widening. The
      #   four columns behind these flags were dropped by M260720120000.
      #
      #   Bound rather than dropped so the properties survive on the wire and in a
      #   generated client: an SDK that assigns them keeps compiling, which is the
      #   compatibility this exists for. Deliberately not refused either — a 400 would
      #   break an integration that is otherwise working, and the capability they ask for
      #   is gone either way. Same rule as SendingPhoneNumberProfileId.
      #
      #   The read is what makes this survivable: every profile reports all four as false,
      #   so a caller that checks its own write can see it did not take. Requests carrying
      #   one are logged, so we can tell when nobody sends them any more and the fields
      #   can go for real.
      #
      #   @return [Boolean, nil]
      optional :allow_contact_sharing, Sentdm::Internal::Type::Boolean, nil?: true

      # @!attribute allow_template_sharing
      #   @deprecated
      #
      #   @return [Boolean, nil]
      optional :allow_template_sharing, Sentdm::Internal::Type::Boolean, nil?: true

      # @!attribute billing_contact
      #   Required for validation when explicitly selecting profile or
      #   profile_and_organization. This legacy field does not change the invoice
      #   recipient.
      #
      #   @return [Sentdm::Models::BillingContactInfo, Object, nil]
      optional :billing_contact, union: -> { Sentdm::ProfileCreateParams::BillingContact }, nil?: true

      # @!attribute billing_model
      #   Billing model: profile, organization, or profile_and_organization (default:
      #   profile). Explicitly selecting either profile billing model requires
      #   billing_contact. Omitting the model does not.
      #
      #   - "organization": the organization's billing details are used; no profile-level
      #     billing info needed.
      #   - "profile": the profile is billed independently.
      #   - "profile_and_organization": the profile is billed first with the organization
      #     as fallback.
      #
      #   @return [Symbol, Sentdm::Models::ProfileCreateParams::BillingModel, nil]
      optional :billing_model, enum: -> { Sentdm::ProfileCreateParams::BillingModel }, nil?: true

      # @!attribute brand
      #   Brand and KYC information for this profile (optional). When provided, creates
      #   the brand associated with this profile. Cannot be set when inherit_tcr_brand is
      #   true.
      #
      #   @return [Sentdm::Models::BrandsBrandData, Object, nil]
      optional :brand, union: -> { Sentdm::ProfileCreateParams::Brand }, nil?: true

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
      #   Whether this profile inherits TCR brand from organization (default: false)
      #
      #   @return [Boolean, nil]
      optional :inherit_tcr_brand, Sentdm::Internal::Type::Boolean, nil?: true

      # @!attribute inherit_tcr_campaign
      #   Whether this profile inherits TCR campaign from organization (default: false)
      #
      #   @return [Boolean, nil]
      optional :inherit_tcr_campaign, Sentdm::Internal::Type::Boolean, nil?: true

      # @!attribute inherit_templates
      #   @deprecated
      #
      #   @return [Boolean, nil]
      optional :inherit_templates, Sentdm::Internal::Type::Boolean, nil?: true

      # @!attribute name
      #   Profile name (required)
      #
      #   @return [String, nil]
      optional :name, String

      # @!attribute payment_details
      #   @deprecated
      #
      #   Deprecated. Omit this field. No card is registered or forwarded to a payment
      #   processor.
      #
      #   @return [Sentdm::Models::PaymentDetails, Object, nil]
      optional :payment_details, union: -> { Sentdm::ProfileCreateParams::PaymentDetails }, nil?: true

      # @!attribute sandbox
      #   Set to true to simulate this change. Validation can read live data. Rate limits
      #   and replay handling still apply.
      #
      #   @return [Boolean, nil]
      optional :sandbox, Sentdm::Internal::Type::Boolean

      # @!attribute short_name
      #   Profile short name/abbreviation (optional). Must be 3–11 characters, contain
      #   only letters, numbers, and spaces, and include at least one letter. Example:
      #   "SALES", "Mkt 2", "Support1".
      #
      #   @return [String, nil]
      optional :short_name, String, nil?: true

      # @!attribute whatsapp_business_account
      #   Direct WhatsApp Business Account credentials for this profile. When omitted, the
      #   profile is created without a WhatsApp account.
      #
      #   @return [Sentdm::Models::ProfileCreateParams::WhatsappBusinessAccount::SentDmServicesEndpointsCustomerApIv3ProfilesRequestsWhatsappBusinessAccountCredentials, Object, nil]
      optional :whatsapp_business_account,
               union: -> { Sentdm::ProfileCreateParams::WhatsappBusinessAccount },
               nil?: true

      # @!attribute idempotency_key
      #
      #   @return [String, nil]
      optional :idempotency_key, String

      # @!attribute x_profile_id
      #
      #   @return [String, nil]
      optional :x_profile_id, String

      # @!method initialize(allow_contact_sharing: nil, allow_template_sharing: nil, billing_contact: nil, billing_model: nil, brand: nil, description: nil, icon: nil, inherit_contacts: nil, inherit_tcr_brand: nil, inherit_tcr_campaign: nil, inherit_templates: nil, name: nil, payment_details: nil, sandbox: nil, short_name: nil, whatsapp_business_account: nil, idempotency_key: nil, x_profile_id: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Sentdm::Models::ProfileCreateParams} for more details.
      #
      #   @param allow_contact_sharing [Boolean, nil] Deprecated. Accepted and ignored. Contact and template sharing between sender pr
      #
      #   @param allow_template_sharing [Boolean, nil]
      #
      #   @param billing_contact [Sentdm::Models::BillingContactInfo, Object, nil] Required for validation when explicitly selecting profile or profile_and_organiz
      #
      #   @param billing_model [Symbol, Sentdm::Models::ProfileCreateParams::BillingModel, nil] Billing model: profile, organization, or profile_and_organization (default: prof
      #
      #   @param brand [Sentdm::Models::BrandsBrandData, Object, nil] Brand and KYC information for this profile (optional).
      #
      #   @param description [String, nil] Profile description (optional)
      #
      #   @param icon [String, nil] Profile icon URL (optional)
      #
      #   @param inherit_contacts [Boolean, nil]
      #
      #   @param inherit_tcr_brand [Boolean, nil] Whether this profile inherits TCR brand from organization (default: false)
      #
      #   @param inherit_tcr_campaign [Boolean, nil] Whether this profile inherits TCR campaign from organization (default: false)
      #
      #   @param inherit_templates [Boolean, nil]
      #
      #   @param name [String] Profile name (required)
      #
      #   @param payment_details [Sentdm::Models::PaymentDetails, Object, nil] Deprecated. Omit this field. No card is registered or forwarded to a payment pro
      #
      #   @param sandbox [Boolean] Set to true to simulate this change. Validation can read live data. Rate limits
      #
      #   @param short_name [String, nil] Profile short name/abbreviation (optional). Must be 3–11 characters, contain onl
      #
      #   @param whatsapp_business_account [Sentdm::Models::ProfileCreateParams::WhatsappBusinessAccount::SentDmServicesEndpointsCustomerApIv3ProfilesRequestsWhatsappBusinessAccountCredentials, Object, nil] Direct WhatsApp Business Account credentials for this profile.
      #
      #   @param idempotency_key [String]
      #
      #   @param x_profile_id [String]
      #
      #   @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}]

      # Required for validation when explicitly selecting profile or
      # profile_and_organization. This legacy field does not change the invoice
      # recipient.
      module BillingContact
        extend Sentdm::Internal::Type::Union

        # Legacy contact validated on explicit profile billing selections at creation and on
        # switches to profile billing. Supplying a contact does not update invoice delivery.
        variant -> { Sentdm::BillingContactInfo }

        variant Sentdm::Internal::Type::Unknown

        # @!method self.variants
        #   @return [Array(Sentdm::Models::BillingContactInfo, Object)]
      end

      # Billing model: profile, organization, or profile_and_organization (default:
      # profile). Explicitly selecting either profile billing model requires
      # billing_contact. Omitting the model does not.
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

      # Brand and KYC information for this profile (optional). When provided, creates
      # the brand associated with this profile. Cannot be set when inherit_tcr_brand is
      # true.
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

      # Direct WhatsApp Business Account credentials for this profile. When omitted, the
      # profile is created without a WhatsApp account.
      module WhatsappBusinessAccount
        extend Sentdm::Internal::Type::Union

        # Direct WhatsApp Business Account credentials for a profile.
        # An omitted account leaves WhatsApp unconfigured; it is never inherited.
        # Credentials must be obtained from Meta Business Manager by creating a System User with
        # whatsapp_business_messaging and whatsapp_business_management scopes.
        variant -> { Sentdm::ProfileCreateParams::WhatsappBusinessAccount::SentDmServicesEndpointsCustomerApIv3ProfilesRequestsWhatsappBusinessAccountCredentials }

        variant Sentdm::Internal::Type::Unknown

        class SentDmServicesEndpointsCustomerApIv3ProfilesRequestsWhatsappBusinessAccountCredentials < Sentdm::Internal::Type::BaseModel
          # @!attribute waba_id
          #   WhatsApp Business Account ID from Meta Business Manager
          #
          #   @return [String]
          required :waba_id, String

          # @!attribute phone_number_id
          #   Phone Number ID of an existing number already registered under this WABA in Meta
          #   Business Manager. Optional — when omitted, a number will be provisioned from our
          #   pool and registered in the WABA during the onboarding flow. When provided, the
          #   number must already exist in the WABA.
          #
          #   @return [String, nil]
          optional :phone_number_id, String, nil?: true

          request_only do
            # @!attribute access_token
            #   System User access token with whatsapp_business_messaging and
            #   whatsapp_business_management permissions. This value is stored securely and
            #   never returned in API responses.
            #
            #   @return [String]
            required :access_token, String
          end

          # @!method initialize(access_token:, waba_id:, phone_number_id: nil)
          #   Some parameter documentations has been truncated, see
          #   {Sentdm::Models::ProfileCreateParams::WhatsappBusinessAccount::SentDmServicesEndpointsCustomerApIv3ProfilesRequestsWhatsappBusinessAccountCredentials}
          #   for more details.
          #
          #   Direct WhatsApp Business Account credentials for a profile. An omitted account
          #   leaves WhatsApp unconfigured; it is never inherited. Credentials must be
          #   obtained from Meta Business Manager by creating a System User with
          #   whatsapp_business_messaging and whatsapp_business_management scopes.
          #
          #   @param access_token [String] System User access token with whatsapp_business_messaging and
          #
          #   @param waba_id [String] WhatsApp Business Account ID from Meta Business Manager
          #
          #   @param phone_number_id [String, nil] Phone Number ID of an existing number already registered under this WABA in Meta
        end

        # @!method self.variants
        #   @return [Array(Sentdm::Models::ProfileCreateParams::WhatsappBusinessAccount::SentDmServicesEndpointsCustomerApIv3ProfilesRequestsWhatsappBusinessAccountCredentials, Object)]
      end
    end
  end
end
