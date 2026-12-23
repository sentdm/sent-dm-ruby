# frozen_string_literal: true

module Sentdm
  module Models
    module Channels
      module SMS
        # @see Sentdm::Resources::Channels::SMS::TenDlc#list_campaigns
        class TenDlcListCampaignsResponse < Sentdm::Internal::Type::BaseModel
          # @!attribute data
          #   The response data (null if error)
          #
          #   @return [Array<Hash{Symbol=>Object}>, nil]
          optional :data,
                   Sentdm::Internal::Type::ArrayOf[Sentdm::Internal::Type::HashOf[Sentdm::Internal::Type::Unknown]],
                   nil?: true

          # @!attribute error
          #   Error details. Omitted on success.
          #
          #   @return [Sentdm::Models::ErrorDetail, Object, nil]
          optional :error,
                   union: -> { Sentdm::Models::Channels::SMS::TenDlcListCampaignsResponse::Error },
                   nil?: true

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
          #   @param data [Array<Hash{Symbol=>Object}>, nil] The response data (null if error)
          #
          #   @param error [Sentdm::Models::ErrorDetail, Object, nil] Error details. Omitted on success.
          #
          #   @param meta [Sentdm::Models::APIMeta] Request and response metadata
          #
          #   @param success [Boolean] Indicates whether the request was successful

          # Error details. Omitted on success.
          #
          # @see Sentdm::Models::Channels::SMS::TenDlcListCampaignsResponse#error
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
end
