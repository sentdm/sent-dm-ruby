# typed: strong

module Sentdm
  module Models
    class BrandWithKYC < Sentdm::Internal::Type::BaseModel
      OrHash = T.type_alias { T.any(Sentdm::BrandWithKYC, Sentdm::Internal::AnyHash) }

      # Unique identifier for the brand
      sig { returns(T.nilable(String)) }
      attr_reader :id

      sig { params(id: String).void }
      attr_writer :id

      # Business details and address information
      sig { returns(T.nilable(Sentdm::BrandWithKYC::Business::Variants)) }
      attr_accessor :business

      # Compliance and TCR-related information
      sig { returns(T.nilable(Sentdm::BrandWithKYC::Compliance::Variants)) }
      attr_accessor :compliance

      # Contact information for the brand
      sig { returns(T.nilable(Sentdm::BrandWithKYC::Contact::Variants)) }
      attr_accessor :contact

      # When the brand was created
      sig { returns(T.nilable(Time)) }
      attr_reader :created_at

      sig { params(created_at: Time).void }
      attr_writer :created_at

      # Deprecated and scheduled for removal. Identifies the Campaign Service Provider
      # that registered the brand, which is Sent, so the value is the same for every
      # brand and every account. Nothing on your side can act on it and there is no
      # replacement. Stop reading it.
      sig { returns(T.nilable(String)) }
      attr_accessor :csp_id

      # TCR brand identity verification status
      sig { returns(T.nilable(Sentdm::BrandWithKYC::IdentityStatus::TaggedSymbol)) }
      attr_accessor :identity_status

      # Whether this brand is inherited from the parent organization
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :is_inherited

      sig { params(is_inherited: T::Boolean).void }
      attr_writer :is_inherited

      # TCR brand status
      sig { returns(T.nilable(Sentdm::BrandWithKYC::Status::TaggedSymbol)) }
      attr_accessor :status

      # When the brand was submitted to TCR
      sig { returns(T.nilable(Time)) }
      attr_accessor :submitted_at

      # Whether this brand has been submitted to TCR
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :submitted_to_tcr

      sig { params(submitted_to_tcr: T::Boolean).void }
      attr_writer :submitted_to_tcr

      # TCR brand ID (populated after TCR submission)
      sig { returns(T.nilable(String)) }
      attr_accessor :tcr_brand_id

      # Universal EIN from TCR
      sig { returns(T.nilable(String)) }
      attr_accessor :universal_ein

      # When the brand was last updated
      sig { returns(T.nilable(Time)) }
      attr_accessor :updated_at

      # Brand response with nested contact, business, and compliance sections — mirrors
      # the request structure.
      sig do
        params(
          id: String,
          business: T.nilable(T.any(Sentdm::BrandBusiness::OrHash, T.anything)),
          compliance: T.nilable(T.any(Sentdm::BrandCompliance::OrHash, T.anything)),
          contact: T.nilable(T.any(Sentdm::BrandContact::OrHash, T.anything)),
          created_at: Time,
          csp_id: T.nilable(String),
          identity_status: T.nilable(Sentdm::BrandWithKYC::IdentityStatus::OrSymbol),
          is_inherited: T::Boolean,
          status: T.nilable(Sentdm::BrandWithKYC::Status::OrSymbol),
          submitted_at: T.nilable(Time),
          submitted_to_tcr: T::Boolean,
          tcr_brand_id: T.nilable(String),
          universal_ein: T.nilable(String),
          updated_at: T.nilable(Time)
        )
          .returns(T.attached_class)
      end
      def self.new(
        # Unique identifier for the brand
      id: nil,
        # Business details and address information
      business: nil,
        # Compliance and TCR-related information
      compliance: nil,
        # Contact information for the brand
      contact: nil,
        # When the brand was created
      created_at: nil,
        # Deprecated and scheduled for removal. Identifies the Campaign Service Provider
      # that registered the brand, which is Sent, so the value is the same for every
      # brand and every account. Nothing on your side can act on it and there is no
      # replacement. Stop reading it.
      csp_id: nil,
        # TCR brand identity verification status
      identity_status: nil,
        # Whether this brand is inherited from the parent organization
      is_inherited: nil,
        # TCR brand status
      status: nil,
        # When the brand was submitted to TCR
      submitted_at: nil,
        # Whether this brand has been submitted to TCR
      submitted_to_tcr: nil,
        # TCR brand ID (populated after TCR submission)
      tcr_brand_id: nil,
        # Universal EIN from TCR
      universal_ein: nil,
        # When the brand was last updated
      updated_at: nil
      ); end

      sig do
        override
          .returns(
            {
              id: String,
              business: T.nilable(Sentdm::BrandWithKYC::Business::Variants),
              compliance: T.nilable(Sentdm::BrandWithKYC::Compliance::Variants),
              contact: T.nilable(Sentdm::BrandWithKYC::Contact::Variants),
              created_at: Time,
              csp_id: T.nilable(String),
              identity_status: T.nilable(Sentdm::BrandWithKYC::IdentityStatus::TaggedSymbol),
              is_inherited: T::Boolean,
              status: T.nilable(Sentdm::BrandWithKYC::Status::TaggedSymbol),
              submitted_at: T.nilable(Time),
              submitted_to_tcr: T::Boolean,
              tcr_brand_id: T.nilable(String),
              universal_ein: T.nilable(String),
              updated_at: T.nilable(Time)
            }
          )
      end
      def to_hash; end

      # Business details and address information
      module Business
        extend Sentdm::Internal::Type::Union

        Variants = T.type_alias { T.nilable(T.any(Sentdm::BrandBusiness, T.anything)) }

        sig { override.returns(T::Array[Sentdm::BrandWithKYC::Business::Variants]) }
        def self.variants; end
      end

      # Compliance and TCR-related information
      module Compliance
        extend Sentdm::Internal::Type::Union

        Variants = T.type_alias { T.nilable(T.any(Sentdm::BrandCompliance, T.anything)) }

        sig { override.returns(T::Array[Sentdm::BrandWithKYC::Compliance::Variants]) }
        def self.variants; end
      end

      # Contact information for the brand
      module Contact
        extend Sentdm::Internal::Type::Union

        Variants = T.type_alias { T.nilable(T.any(Sentdm::BrandContact, T.anything)) }

        sig { override.returns(T::Array[Sentdm::BrandWithKYC::Contact::Variants]) }
        def self.variants; end
      end

      # TCR brand identity verification status
      module IdentityStatus
        extend Sentdm::Internal::Type::Enum

        TaggedSymbol = T.type_alias { T.all(Symbol, Sentdm::BrandWithKYC::IdentityStatus) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        SELF_DECLARED = T.let(:SELF_DECLARED, Sentdm::BrandWithKYC::IdentityStatus::TaggedSymbol)
        UNVERIFIED = T.let(:UNVERIFIED, Sentdm::BrandWithKYC::IdentityStatus::TaggedSymbol)
        VERIFIED = T.let(:VERIFIED, Sentdm::BrandWithKYC::IdentityStatus::TaggedSymbol)
        VETTED_VERIFIED = T.let(:VETTED_VERIFIED, Sentdm::BrandWithKYC::IdentityStatus::TaggedSymbol)

        sig { override.returns(T::Array[Sentdm::BrandWithKYC::IdentityStatus::TaggedSymbol]) }
        def self.values; end
      end

      # TCR brand status
      module Status
        extend Sentdm::Internal::Type::Enum

        TaggedSymbol = T.type_alias { T.all(Symbol, Sentdm::BrandWithKYC::Status) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        ACTIVE = T.let(:ACTIVE, Sentdm::BrandWithKYC::Status::TaggedSymbol)
        INACTIVE = T.let(:INACTIVE, Sentdm::BrandWithKYC::Status::TaggedSymbol)
        SUSPENDED = T.let(:SUSPENDED, Sentdm::BrandWithKYC::Status::TaggedSymbol)

        sig { override.returns(T::Array[Sentdm::BrandWithKYC::Status::TaggedSymbol]) }
        def self.values; end
      end
    end
  end
end
