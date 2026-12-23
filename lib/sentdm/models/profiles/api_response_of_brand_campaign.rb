# frozen_string_literal: true

module Sentdm
  module Models
    module Profiles
      # @see Sentdm::Resources::Profiles::Campaigns#create
      class APIResponseOfBrandCampaign < Sentdm::Internal::Type::BaseModel
        # @!attribute data
        #   The response data (null if error)
        #
        #   @return [Sentdm::Models::Profiles::BrandCampaign, Object, nil]
        optional :data, union: -> { Sentdm::Profiles::APIResponseOfBrandCampaign::Data }, nil?: true

        # @!attribute error
        #   Error details. Omitted on success.
        #
        #   @return [Sentdm::Models::ErrorDetail, Object, nil]
        optional :error, union: -> { Sentdm::Profiles::APIResponseOfBrandCampaign::Error }, nil?: true

        # @!attribute meta
        #   Request and response metadata
        #
        #   @return [Sentdm::Models::APIMeta, nil]
        optional :meta, -> { Sentdm::APIMeta }

        # @!attribute success
        #   Indicates whether the request was successful
        #
        #   @return [Boolean, nil]
        optional :success, Sentdm::Internal::Type::Boolean

        # @!method initialize(data: nil, error: nil, meta: nil, success: nil)
        #   Standard API response envelope for all v3 endpoints
        #
        #   @param data [Sentdm::Models::Profiles::BrandCampaign, Object, nil] The response data (null if error)
        #
        #   @param error [Sentdm::Models::ErrorDetail, Object, nil] Error details. Omitted on success.
        #
        #   @param meta [Sentdm::Models::APIMeta] Request and response metadata
        #
        #   @param success [Boolean] Indicates whether the request was successful

        # The response data (null if error)
        #
        # @see Sentdm::Models::Profiles::APIResponseOfBrandCampaign#data
        module Data
          extend Sentdm::Internal::Type::Union

          # A 10DLC campaign registered for a brand.
          variant -> { Sentdm::Profiles::BrandCampaign }

          variant Sentdm::Internal::Type::Unknown

          # @!method self.variants
          #   @return [Array(Sentdm::Models::Profiles::BrandCampaign, Object)]
        end

        # Error details. Omitted on success.
        #
        # @see Sentdm::Models::Profiles::APIResponseOfBrandCampaign#error
        module Error
          extend Sentdm::Internal::Type::Union

          # Error information
          variant -> { Sentdm::ErrorDetail }

          variant Sentdm::Internal::Type::Unknown

          # @!method self.variants
          #   @return [Array(Sentdm::Models::ErrorDetail, Object)]
        end
      end
    end
  end
end
