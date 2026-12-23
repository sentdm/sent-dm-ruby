# typed: strong

module Sentdm
  module Models
    class ProfileCreateParams < Sentdm::Internal::Type::BaseModel
      extend Sentdm::Internal::Type::RequestParameters::Converter
      include Sentdm::Internal::Type::RequestParameters

      OrHash = T.type_alias { T.any(Sentdm::ProfileCreateParams, Sentdm::Internal::AnyHash) }

      # Deprecated. Accepted and ignored. Contact and template sharing between sender
      # profiles is gone — a profile sees only what it owns, and the organization still
      # sees all of its profiles' contacts and templates through read-time widening. The
      # four columns behind these flags were dropped by M260720120000.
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
      sig { returns(T.nilable(T::Boolean)) }
      attr_accessor :allow_contact_sharing

      sig { returns(T.nilable(T::Boolean)) }
      attr_accessor :allow_template_sharing

      # Required for validation when explicitly selecting profile or
      # profile_and_organization. This legacy field does not change the invoice
      # recipient.
      sig { returns(T.nilable(T.any(Sentdm::BillingContactInfo, T.anything))) }
      attr_accessor :billing_contact

      # Billing model: profile, organization, or profile_and_organization (default:
      # profile). Explicitly selecting either profile billing model requires
      # billing_contact. Omitting the model does not.
      #
      # - "organization": the organization's billing details are used; no profile-level
      #   billing info needed.
      # - "profile": the profile is billed independently.
      # - "profile_and_organization": the profile is billed first with the organization
      #   as fallback.
      sig { returns(T.nilable(Sentdm::ProfileCreateParams::BillingModel::OrSymbol)) }
      attr_accessor :billing_model

      # Brand and KYC information for this profile (optional). When provided, creates
      # the brand associated with this profile. Cannot be set when inherit_tcr_brand is
      # true.
      sig { returns(T.nilable(T.any(Sentdm::BrandsBrandData, T.anything))) }
      attr_accessor :brand

      # Profile description (optional)
      sig { returns(T.nilable(String)) }
      attr_accessor :description

      # Profile icon URL (optional)
      sig { returns(T.nilable(String)) }
      attr_accessor :icon

      sig { returns(T.nilable(T::Boolean)) }
      attr_accessor :inherit_contacts

      # Whether this profile inherits TCR brand from organization (default: false)
      sig { returns(T.nilable(T::Boolean)) }
      attr_accessor :inherit_tcr_brand

      # Whether this profile inherits TCR campaign from organization (default: false)
      sig { returns(T.nilable(T::Boolean)) }
      attr_accessor :inherit_tcr_campaign

      sig { returns(T.nilable(T::Boolean)) }
      attr_accessor :inherit_templates

      # Profile name (required)
      sig { returns(T.nilable(String)) }
      attr_reader :name

      sig { params(name: String).void }
      attr_writer :name

      # Deprecated. Omit this field. No card is registered or forwarded to a payment
      # processor.
      sig { returns(T.nilable(T.any(Sentdm::PaymentDetails, T.anything))) }
      attr_accessor :payment_details

      # Set to true to simulate this change. Validation can read live data. Rate limits
      # and replay handling still apply.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :sandbox

      sig { params(sandbox: T::Boolean).void }
      attr_writer :sandbox

      # Profile short name/abbreviation (optional). Must be 3–11 characters, contain
      # only letters, numbers, and spaces, and include at least one letter. Example:
      # "SALES", "Mkt 2", "Support1".
      sig { returns(T.nilable(String)) }
      attr_accessor :short_name

      # Direct WhatsApp Business Account credentials for this profile. When omitted, the
      # profile is created without a WhatsApp account.
      sig do
        returns(
          T.nilable(
            T.any(
              Sentdm::ProfileCreateParams::WhatsappBusinessAccount::SentDmServicesEndpointsCustomerApIv3ProfilesRequestsWhatsappBusinessAccountCredentials,
              T.anything
            )
          )
        )
      end
      attr_accessor :whatsapp_business_account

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
          allow_contact_sharing: T.nilable(T::Boolean),
          allow_template_sharing: T.nilable(T::Boolean),
          billing_contact: T.nilable(T.any(Sentdm::BillingContactInfo::OrHash, T.anything)),
          billing_model: T.nilable(Sentdm::ProfileCreateParams::BillingModel::OrSymbol),
          brand: T.nilable(T.any(Sentdm::BrandsBrandData::OrHash, T.anything)),
          description: T.nilable(String),
          icon: T.nilable(String),
          inherit_contacts: T.nilable(T::Boolean),
          inherit_tcr_brand: T.nilable(T::Boolean),
          inherit_tcr_campaign: T.nilable(T::Boolean),
          inherit_templates: T.nilable(T::Boolean),
          name: String,
          payment_details: T.nilable(T.any(Sentdm::PaymentDetails::OrHash, T.anything)),
          sandbox: T::Boolean,
          short_name: T.nilable(String),
          whatsapp_business_account: T.nilable(
            T.any(
              Sentdm::ProfileCreateParams::WhatsappBusinessAccount::SentDmServicesEndpointsCustomerApIv3ProfilesRequestsWhatsappBusinessAccountCredentials::OrHash,
              T.anything
            )
          ),
          idempotency_key: String,
          x_profile_id: String,
          request_options: Sentdm::RequestOptions::OrHash
        )
          .returns(T.attached_class)
      end
      def self.new(
        # Deprecated. Accepted and ignored. Contact and template sharing between sender
      # profiles is gone — a profile sees only what it owns, and the organization still
      # sees all of its profiles' contacts and templates through read-time widening. The
      # four columns behind these flags were dropped by M260720120000.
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
        allow_template_sharing: nil,
        # Required for validation when explicitly selecting profile or
      # profile_and_organization. This legacy field does not change the invoice
      # recipient.
      billing_contact: nil,
        # Billing model: profile, organization, or profile_and_organization (default:
      # profile). Explicitly selecting either profile billing model requires
      # billing_contact. Omitting the model does not.
      #
      # - "organization": the organization's billing details are used; no profile-level
      #   billing info needed.
      # - "profile": the profile is billed independently.
      # - "profile_and_organization": the profile is billed first with the organization
      #   as fallback.
      billing_model: nil,
        # Brand and KYC information for this profile (optional). When provided, creates
      # the brand associated with this profile. Cannot be set when inherit_tcr_brand is
      # true.
      brand: nil,
        # Profile description (optional)
      description: nil,
        # Profile icon URL (optional)
      icon: nil,
        inherit_contacts: nil,
        # Whether this profile inherits TCR brand from organization (default: false)
      inherit_tcr_brand: nil,
        # Whether this profile inherits TCR campaign from organization (default: false)
      inherit_tcr_campaign: nil,
        inherit_templates: nil,
        # Profile name (required)
      name: nil,
        # Deprecated. Omit this field. No card is registered or forwarded to a payment
      # processor.
      payment_details: nil,
        # Set to true to simulate this change. Validation can read live data. Rate limits
      # and replay handling still apply.
      sandbox: nil,
        # Profile short name/abbreviation (optional). Must be 3–11 characters, contain
      # only letters, numbers, and spaces, and include at least one letter. Example:
      # "SALES", "Mkt 2", "Support1".
      short_name: nil,
        # Direct WhatsApp Business Account credentials for this profile. When omitted, the
      # profile is created without a WhatsApp account.
      whatsapp_business_account: nil,
        idempotency_key: nil,
        x_profile_id: nil,
        request_options: {}
      ); end

      sig do
        override
          .returns(
            {
              allow_contact_sharing: T.nilable(T::Boolean),
              allow_template_sharing: T.nilable(T::Boolean),
              billing_contact: T.nilable(T.any(Sentdm::BillingContactInfo, T.anything)),
              billing_model: T.nilable(Sentdm::ProfileCreateParams::BillingModel::OrSymbol),
              brand: T.nilable(T.any(Sentdm::BrandsBrandData, T.anything)),
              description: T.nilable(String),
              icon: T.nilable(String),
              inherit_contacts: T.nilable(T::Boolean),
              inherit_tcr_brand: T.nilable(T::Boolean),
              inherit_tcr_campaign: T.nilable(T::Boolean),
              inherit_templates: T.nilable(T::Boolean),
              name: String,
              payment_details: T.nilable(T.any(Sentdm::PaymentDetails, T.anything)),
              sandbox: T::Boolean,
              short_name: T.nilable(String),
              whatsapp_business_account: T.nilable(
                T.any(
                  Sentdm::ProfileCreateParams::WhatsappBusinessAccount::SentDmServicesEndpointsCustomerApIv3ProfilesRequestsWhatsappBusinessAccountCredentials,
                  T.anything
                )
              ),
              idempotency_key: String,
              x_profile_id: String,
              request_options: Sentdm::RequestOptions
            }
          )
      end
      def to_hash; end

      # Required for validation when explicitly selecting profile or
      # profile_and_organization. This legacy field does not change the invoice
      # recipient.
      module BillingContact
        extend Sentdm::Internal::Type::Union

        Variants = T.type_alias { T.nilable(T.any(Sentdm::BillingContactInfo, T.anything)) }

        sig { override.returns(T::Array[Sentdm::ProfileCreateParams::BillingContact::Variants]) }
        def self.variants; end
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

        TaggedSymbol = T.type_alias { T.all(Symbol, Sentdm::ProfileCreateParams::BillingModel) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        PROFILE = T.let(:profile, Sentdm::ProfileCreateParams::BillingModel::TaggedSymbol)
        ORGANIZATION = T.let(:organization, Sentdm::ProfileCreateParams::BillingModel::TaggedSymbol)
        PROFILE_AND_ORGANIZATION =
          T.let(:profile_and_organization, Sentdm::ProfileCreateParams::BillingModel::TaggedSymbol)

        sig { override.returns(T::Array[Sentdm::ProfileCreateParams::BillingModel::TaggedSymbol]) }
        def self.values; end
      end

      # Brand and KYC information for this profile (optional). When provided, creates
      # the brand associated with this profile. Cannot be set when inherit_tcr_brand is
      # true.
      module Brand
        extend Sentdm::Internal::Type::Union

        Variants = T.type_alias { T.nilable(T.any(Sentdm::BrandsBrandData, T.anything)) }

        sig { override.returns(T::Array[Sentdm::ProfileCreateParams::Brand::Variants]) }
        def self.variants; end
      end

      # Deprecated. Omit this field. No card is registered or forwarded to a payment
      # processor.
      module PaymentDetails
        extend Sentdm::Internal::Type::Union

        Variants = T.type_alias { T.nilable(T.any(Sentdm::PaymentDetails, T.anything)) }

        sig { override.returns(T::Array[Sentdm::ProfileCreateParams::PaymentDetails::Variants]) }
        def self.variants; end
      end

      # Direct WhatsApp Business Account credentials for this profile. When omitted, the
      # profile is created without a WhatsApp account.
      module WhatsappBusinessAccount
        extend Sentdm::Internal::Type::Union

        Variants =
          T.type_alias do
            T.nilable(
              T.any(
                Sentdm::ProfileCreateParams::WhatsappBusinessAccount::SentDmServicesEndpointsCustomerApIv3ProfilesRequestsWhatsappBusinessAccountCredentials,
                T.anything
              )
            )
          end

        class SentDmServicesEndpointsCustomerApIv3ProfilesRequestsWhatsappBusinessAccountCredentials < Sentdm::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Sentdm::ProfileCreateParams::WhatsappBusinessAccount::SentDmServicesEndpointsCustomerApIv3ProfilesRequestsWhatsappBusinessAccountCredentials,
                Sentdm::Internal::AnyHash
              )
            end

          # WhatsApp Business Account ID from Meta Business Manager
          sig { returns(String) }
          attr_accessor :waba_id

          # Phone Number ID of an existing number already registered under this WABA in Meta
          # Business Manager. Optional — when omitted, a number will be provisioned from our
          # pool and registered in the WABA during the onboarding flow. When provided, the
          # number must already exist in the WABA.
          sig { returns(T.nilable(String)) }
          attr_accessor :phone_number_id

          # System User access token with whatsapp_business_messaging and
          # whatsapp_business_management permissions. This value is stored securely and
          # never returned in API responses.
          sig { returns(String) }
          attr_accessor :access_token

          # Direct WhatsApp Business Account credentials for a profile. An omitted account
          # leaves WhatsApp unconfigured; it is never inherited. Credentials must be
          # obtained from Meta Business Manager by creating a System User with
          # whatsapp_business_messaging and whatsapp_business_management scopes.
          sig do
            params(access_token: String, waba_id: String, phone_number_id: T.nilable(String)).returns(T.attached_class)
          end
          def self.new(
            # System User access token with whatsapp_business_messaging and
          # whatsapp_business_management permissions. This value is stored securely and
          # never returned in API responses.
          access_token:,
            # WhatsApp Business Account ID from Meta Business Manager
          waba_id:,
            # Phone Number ID of an existing number already registered under this WABA in Meta
          # Business Manager. Optional — when omitted, a number will be provisioned from our
          # pool and registered in the WABA during the onboarding flow. When provided, the
          # number must already exist in the WABA.
          phone_number_id: nil
          ); end

          sig { override.returns({access_token: String, waba_id: String, phone_number_id: T.nilable(String)}) }
          def to_hash; end
        end

        sig { override.returns(T::Array[Sentdm::ProfileCreateParams::WhatsappBusinessAccount::Variants]) }
        def self.variants; end
      end
    end
  end
end
