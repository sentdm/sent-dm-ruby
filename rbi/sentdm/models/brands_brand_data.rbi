# typed: strong

module Sentdm
  module Models
    class BrandsBrandData < Sentdm::Internal::Type::BaseModel
      OrHash = T.type_alias { T.any(Sentdm::BrandsBrandData, Sentdm::Internal::AnyHash) }

      # Compliance and TCR information for brand registration
      sig { returns(Sentdm::BrandComplianceInfo) }
      attr_reader :compliance

      sig { params(compliance: Sentdm::BrandComplianceInfo::OrHash).void }
      attr_writer :compliance

      # Contact information for brand KYC
      sig { returns(Sentdm::BrandContactInfo) }
      attr_reader :contact

      sig { params(contact: Sentdm::BrandContactInfo::OrHash).void }
      attr_writer :contact

      # Business details and address information
      sig { returns(T.nilable(T.any(Sentdm::BrandBusinessInfo, T.anything))) }
      attr_accessor :business

      # Brand and KYC data grouped into contact, business, and compliance sections
      sig do
        params(
          compliance: Sentdm::BrandComplianceInfo::OrHash,
          contact: Sentdm::BrandContactInfo::OrHash,
          business: T.nilable(T.any(Sentdm::BrandBusinessInfo::OrHash, T.anything))
        )
          .returns(T.attached_class)
      end
      def self.new(
        # Compliance and TCR information for brand registration
      compliance:,
        # Contact information for brand KYC
      contact:,
        # Business details and address information
      business: nil
      ); end

      sig do
        override
          .returns(
            {
              compliance: Sentdm::BrandComplianceInfo,
              contact: Sentdm::BrandContactInfo,
              business: T.nilable(T.any(Sentdm::BrandBusinessInfo, T.anything))
            }
          )
      end
      def to_hash; end

      # Business details and address information
      module Business
        extend Sentdm::Internal::Type::Union

        Variants = T.type_alias { T.nilable(T.any(Sentdm::BrandBusinessInfo, T.anything)) }

        sig { override.returns(T::Array[Sentdm::BrandsBrandData::Business::Variants]) }
        def self.variants; end
      end
    end
  end
end
