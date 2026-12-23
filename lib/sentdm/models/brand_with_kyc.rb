# frozen_string_literal: true

module Sentdm
  module Models
    class BrandWithKYC < Sentdm::Internal::Type::BaseModel
      # @!attribute id
      #   Unique identifier for the brand
      #
      #   @return [String, nil]
      optional :id, String

      # @!attribute business
      #   Business details and address information
      #
      #   @return [Sentdm::Models::BrandBusiness, Object, nil]
      optional :business, union: -> { Sentdm::BrandWithKYC::Business }, nil?: true

      # @!attribute compliance
      #   Compliance and TCR-related information
      #
      #   @return [Sentdm::Models::BrandCompliance, Object, nil]
      optional :compliance, union: -> { Sentdm::BrandWithKYC::Compliance }, nil?: true

      # @!attribute contact
      #   Contact information for the brand
      #
      #   @return [Sentdm::Models::BrandContact, Object, nil]
      optional :contact, union: -> { Sentdm::BrandWithKYC::Contact }, nil?: true

      # @!attribute created_at
      #   When the brand was created
      #
      #   @return [Time, nil]
      optional :created_at, Time

      # @!attribute csp_id
      #   @deprecated
      #
      #   Deprecated and scheduled for removal. Identifies the Campaign Service Provider
      #   that registered the brand, which is Sent, so the value is the same for every
      #   brand and every account. Nothing on your side can act on it and there is no
      #   replacement. Stop reading it.
      #
      #   @return [String, nil]
      optional :csp_id, String, nil?: true

      # @!attribute identity_status
      #   TCR brand identity verification status
      #
      #   @return [Symbol, Sentdm::Models::BrandWithKYC::IdentityStatus, nil]
      optional :identity_status, enum: -> { Sentdm::BrandWithKYC::IdentityStatus }, nil?: true

      # @!attribute is_inherited
      #   Whether this brand is inherited from the parent organization
      #
      #   @return [Boolean, nil]
      optional :is_inherited, Sentdm::Internal::Type::Boolean

      # @!attribute status
      #   TCR brand status
      #
      #   @return [Symbol, Sentdm::Models::BrandWithKYC::Status, nil]
      optional :status, enum: -> { Sentdm::BrandWithKYC::Status }, nil?: true

      # @!attribute submitted_at
      #   When the brand was submitted to TCR
      #
      #   @return [Time, nil]
      optional :submitted_at, Time, nil?: true

      # @!attribute submitted_to_tcr
      #   Whether this brand has been submitted to TCR
      #
      #   @return [Boolean, nil]
      optional :submitted_to_tcr, Sentdm::Internal::Type::Boolean

      # @!attribute tcr_brand_id
      #   TCR brand ID (populated after TCR submission)
      #
      #   @return [String, nil]
      optional :tcr_brand_id, String, nil?: true

      # @!attribute universal_ein
      #   Universal EIN from TCR
      #
      #   @return [String, nil]
      optional :universal_ein, String, nil?: true

      # @!attribute updated_at
      #   When the brand was last updated
      #
      #   @return [Time, nil]
      optional :updated_at, Time, nil?: true

      # @!method initialize(id: nil, business: nil, compliance: nil, contact: nil, created_at: nil, csp_id: nil, identity_status: nil, is_inherited: nil, status: nil, submitted_at: nil, submitted_to_tcr: nil, tcr_brand_id: nil, universal_ein: nil, updated_at: nil)
      #   Some parameter documentations has been truncated, see
      #   {Sentdm::Models::BrandWithKYC} for more details.
      #
      #   Brand response with nested contact, business, and compliance sections — mirrors
      #   the request structure.
      #
      #   @param id [String] Unique identifier for the brand
      #
      #   @param business [Sentdm::Models::BrandBusiness, Object, nil] Business details and address information
      #
      #   @param compliance [Sentdm::Models::BrandCompliance, Object, nil] Compliance and TCR-related information
      #
      #   @param contact [Sentdm::Models::BrandContact, Object, nil] Contact information for the brand
      #
      #   @param created_at [Time] When the brand was created
      #
      #   @param csp_id [String, nil] Deprecated and scheduled for removal. Identifies the Campaign Service Provider t
      #
      #   @param identity_status [Symbol, Sentdm::Models::BrandWithKYC::IdentityStatus, nil] TCR brand identity verification status
      #
      #   @param is_inherited [Boolean] Whether this brand is inherited from the parent organization
      #
      #   @param status [Symbol, Sentdm::Models::BrandWithKYC::Status, nil] TCR brand status
      #
      #   @param submitted_at [Time, nil] When the brand was submitted to TCR
      #
      #   @param submitted_to_tcr [Boolean] Whether this brand has been submitted to TCR
      #
      #   @param tcr_brand_id [String, nil] TCR brand ID (populated after TCR submission)
      #
      #   @param universal_ein [String, nil] Universal EIN from TCR
      #
      #   @param updated_at [Time, nil] When the brand was last updated

      # Business details and address information
      #
      # @see Sentdm::Models::BrandWithKYC#business
      module Business
        extend Sentdm::Internal::Type::Union

        variant -> { Sentdm::BrandBusiness }

        variant Sentdm::Internal::Type::Unknown

        # @!method self.variants
        #   @return [Array(Sentdm::Models::BrandBusiness, Object)]
      end

      # Compliance and TCR-related information
      #
      # @see Sentdm::Models::BrandWithKYC#compliance
      module Compliance
        extend Sentdm::Internal::Type::Union

        variant -> { Sentdm::BrandCompliance }

        variant Sentdm::Internal::Type::Unknown

        # @!method self.variants
        #   @return [Array(Sentdm::Models::BrandCompliance, Object)]
      end

      # Contact information for the brand
      #
      # @see Sentdm::Models::BrandWithKYC#contact
      module Contact
        extend Sentdm::Internal::Type::Union

        variant -> { Sentdm::BrandContact }

        variant Sentdm::Internal::Type::Unknown

        # @!method self.variants
        #   @return [Array(Sentdm::Models::BrandContact, Object)]
      end

      # TCR brand identity verification status
      #
      # @see Sentdm::Models::BrandWithKYC#identity_status
      module IdentityStatus
        extend Sentdm::Internal::Type::Enum

        SELF_DECLARED = :SELF_DECLARED
        UNVERIFIED = :UNVERIFIED
        VERIFIED = :VERIFIED
        VETTED_VERIFIED = :VETTED_VERIFIED

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # TCR brand status
      #
      # @see Sentdm::Models::BrandWithKYC#status
      module Status
        extend Sentdm::Internal::Type::Enum

        ACTIVE = :ACTIVE
        INACTIVE = :INACTIVE
        SUSPENDED = :SUSPENDED

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
