# frozen_string_literal: true

module Sentdm
  module Models
    module Profiles
      # @see Sentdm::Resources::Profiles::Campaigns#update
      class CampaignUpdateParams < Sentdm::Internal::Type::BaseModel
        extend Sentdm::Internal::Type::RequestParameters::Converter
        include Sentdm::Internal::Type::RequestParameters

        # @!attribute profile_id
        #
        #   @return [String]
        required :profile_id, String

        # @!attribute campaign_id
        #
        #   @return [String]
        required :campaign_id, String

        # @!attribute campaign
        #   Campaign data for create or update operation
        #
        #   @return [Sentdm::Models::Profiles::CampaignData]
        required :campaign, -> { Sentdm::Profiles::CampaignData }

        # @!attribute sandbox
        #   Set to true to simulate this change. Validation can read live data. Rate limits
        #   and replay handling still apply.
        #
        #   @return [Boolean, nil]
        optional :sandbox, Sentdm::Internal::Type::Boolean

        # @!attribute idempotency_key
        #
        #   @return [String, nil]
        optional :idempotency_key, String

        # @!attribute x_profile_id
        #
        #   @return [String, nil]
        optional :x_profile_id, String

        # @!method initialize(profile_id:, campaign_id:, campaign:, sandbox: nil, idempotency_key: nil, x_profile_id: nil, request_options: {})
        #   Some parameter documentations has been truncated, see
        #   {Sentdm::Models::Profiles::CampaignUpdateParams} for more details.
        #
        #   @param profile_id [String]
        #
        #   @param campaign_id [String]
        #
        #   @param campaign [Sentdm::Models::Profiles::CampaignData] Campaign data for create or update operation
        #
        #   @param sandbox [Boolean] Set to true to simulate this change. Validation can read live data. Rate limits
        #
        #   @param idempotency_key [String]
        #
        #   @param x_profile_id [String]
        #
        #   @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}]
      end
    end
  end
end
