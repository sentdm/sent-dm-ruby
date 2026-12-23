# frozen_string_literal: true

module Sentdm
  module Models
    class BrandsBrandData < Sentdm::Internal::Type::BaseModel
      # @!attribute compliance
      #   Compliance and TCR information for brand registration
      #
      #   @return [Sentdm::Models::BrandComplianceInfo]
      required :compliance, -> { Sentdm::BrandComplianceInfo }

      # @!attribute contact
      #   Contact information for brand KYC
      #
      #   @return [Sentdm::Models::BrandContactInfo]
      required :contact, -> { Sentdm::BrandContactInfo }

      # @!attribute business
      #   Business details and address information
      #
      #   @return [Sentdm::Models::BrandBusinessInfo, Object, nil]
      optional :business, union: -> { Sentdm::BrandsBrandData::Business }, nil?: true

      # @!method initialize(compliance:, contact:, business: nil)
      #   Brand and KYC data grouped into contact, business, and compliance sections
      #
      #   @param compliance [Sentdm::Models::BrandComplianceInfo] Compliance and TCR information for brand registration
      #
      #   @param contact [Sentdm::Models::BrandContactInfo] Contact information for brand KYC
      #
      #   @param business [Sentdm::Models::BrandBusinessInfo, Object, nil] Business details and address information

      # Business details and address information
      #
      # @see Sentdm::Models::BrandsBrandData#business
      module Business
        extend Sentdm::Internal::Type::Union

        # Business details and address for brand KYC
        variant -> { Sentdm::BrandBusinessInfo }

        variant Sentdm::Internal::Type::Unknown

        # @!method self.variants
        #   @return [Array(Sentdm::Models::BrandBusinessInfo, Object)]
      end
    end
  end
end
