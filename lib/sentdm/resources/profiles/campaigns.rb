# frozen_string_literal: true

module Sentdm
  module Resources
    class Profiles
      # **Deprecated — use Sender Profiles.**
      #
      # The original profile resource, kept because it has live callers. It still works,
      # and its replacement is `/v3/sender-profiles`, which takes the identity and the
      # campaign in one call instead of across three.
      #
      # New integrations should not start here.
      class Campaigns
        # @deprecated
        #
        # Some parameter documentations has been truncated, see
        # {Sentdm::Models::Profiles::CampaignCreateParams} for more details.
        #
        # **Deprecated.** This endpoint is replaced by `/v3/sender-profiles` and will be
        # removed in a future release. It still behaves exactly as before, so nothing
        # needs to change today — but new integrations should use `/v3/sender-profiles`,
        # which models a profile's markets, compliance, brand, campaigns and billing
        # explicitly.
        #
        # Creates a new campaign scoped under the brand of the specified profile. Each
        # campaign must include at least one use case with sample messages.
        #
        # @overload create(profile_id, campaign:, sandbox: nil, idempotency_key: nil, x_profile_id: nil, request_options: {})
        #
        # @param profile_id [String] Path param: Profile ID from route
        #
        # @param campaign [Sentdm::Models::Profiles::CampaignData] Body param: Campaign data for create or update operation
        #
        # @param sandbox [Boolean] Body param: Set to true to simulate this change. Validation can read live data.
        #
        # @param idempotency_key [String] Header param: Use a fresh key per operation. Use 1–255 letters, decimal digits,
        #
        # @param x_profile_id [String] Header param: An organization can select one of its profiles. The caller's own U
        #
        # @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Sentdm::Models::Profiles::APIResponseOfBrandCampaign]
        #
        # @see Sentdm::Models::Profiles::CampaignCreateParams
        def create(profile_id, params)
          parsed, options = Sentdm::Profiles::CampaignCreateParams.dump_request(params)
          header_params = {idempotency_key: "idempotency-key", x_profile_id: "x-profile-id"}
          @client.request(
            method: :post,
            path: ["v3/profiles/%1$s/campaigns", profile_id],
            headers: parsed.slice(*header_params.keys).transform_keys(header_params),
            body: parsed.except(*header_params.keys),
            model: Sentdm::Profiles::APIResponseOfBrandCampaign,
            options: options
          )
        end

        # @deprecated
        #
        # Some parameter documentations has been truncated, see
        # {Sentdm::Models::Profiles::CampaignUpdateParams} for more details.
        #
        # **Deprecated.** This endpoint is replaced by `/v3/sender-profiles` and will be
        # removed in a future release. It still behaves exactly as before, so nothing
        # needs to change today — but new integrations should use `/v3/sender-profiles`,
        # which models a profile's markets, compliance, brand, campaigns and billing
        # explicitly.
        #
        # Updates an existing campaign under the brand of the specified profile. Once the
        # campaign has been submitted to TCR its volume can no longer move between low
        # volume (under 2,000 messages a day) and high volume.
        #
        # @overload update(campaign_id, profile_id:, campaign:, sandbox: nil, idempotency_key: nil, x_profile_id: nil, request_options: {})
        #
        # @param campaign_id [String] Path param: Campaign ID from route
        #
        # @param profile_id [String] Path param: Profile ID from route
        #
        # @param campaign [Sentdm::Models::Profiles::CampaignData] Body param: Campaign data for create or update operation
        #
        # @param sandbox [Boolean] Body param: Set to true to simulate this change. Validation can read live data.
        #
        # @param idempotency_key [String] Header param: Use a fresh key per operation. Use 1–255 letters, decimal digits,
        #
        # @param x_profile_id [String] Header param: An organization can select one of its profiles. The caller's own U
        #
        # @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Sentdm::Models::Profiles::APIResponseOfBrandCampaign]
        #
        # @see Sentdm::Models::Profiles::CampaignUpdateParams
        def update(campaign_id, params)
          parsed, options = Sentdm::Profiles::CampaignUpdateParams.dump_request(params)
          profile_id =
            parsed.delete(:profile_id) do
              raise ArgumentError.new("missing required path argument #{_1}")
            end
          header_params = {idempotency_key: "idempotency-key", x_profile_id: "x-profile-id"}
          @client.request(
            method: :put,
            path: ["v3/profiles/%1$s/campaigns/%2$s", profile_id, campaign_id],
            headers: parsed.slice(*header_params.keys).transform_keys(header_params),
            body: parsed.except(*header_params.keys),
            model: Sentdm::Profiles::APIResponseOfBrandCampaign,
            options: options
          )
        end

        # @deprecated
        #
        # Some parameter documentations has been truncated, see
        # {Sentdm::Models::Profiles::CampaignListParams} for more details.
        #
        # **Deprecated.** This endpoint is replaced by `/v3/sender-profiles` and will be
        # removed in a future release. It still behaves exactly as before, so nothing
        # needs to change today — but new integrations should use `/v3/sender-profiles`,
        # which models a profile's markets, compliance, brand, campaigns and billing
        # explicitly.
        #
        # Retrieves all campaigns linked to the profile's brand, including use cases and
        # sample messages. A profile with inherit_tcr_campaign=true gets its
        # organization's campaigns and, beside them, any campaign of its own (added with
        # POST /v3/channels/sms/US/TEN_DLC/campaigns); `isInherited` says which is which.
        #
        # @overload list(profile_id, x_profile_id: nil, request_options: {})
        #
        # @param profile_id [String] Profile ID from route
        #
        # @param x_profile_id [String] An organization can select one of its profiles. The caller's own UUID leaves sco
        #
        # @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [Sentdm::Models::Profiles::APIResponseOfListOfBrandCampaign]
        #
        # @see Sentdm::Models::Profiles::CampaignListParams
        def list(profile_id, params = {})
          parsed, options = Sentdm::Profiles::CampaignListParams.dump_request(params)
          @client.request(
            method: :get,
            path: ["v3/profiles/%1$s/campaigns", profile_id],
            headers: parsed.transform_keys(x_profile_id: "x-profile-id"),
            model: Sentdm::Profiles::APIResponseOfListOfBrandCampaign,
            options: options
          )
        end

        # @deprecated
        #
        # Some parameter documentations has been truncated, see
        # {Sentdm::Models::Profiles::CampaignDeleteParams} for more details.
        #
        # **Deprecated.** This endpoint is replaced by `/v3/sender-profiles` and will be
        # removed in a future release. It still behaves exactly as before, so nothing
        # needs to change today — but new integrations should use `/v3/sender-profiles`,
        # which models a profile's markets, compliance, brand, campaigns and billing
        # explicitly.
        #
        # Deletes a campaign from the profile's own brand. A profile with only an
        # inherited brand can list campaigns but gets 404 here. Numbers are detached
        # before deregistration. If some remain bound, the campaign stays and the request
        # can return 400 with other numbers already detached. Check assignments before
        # retrying.
        #
        # @overload delete(campaign_id, profile_id:, sandbox: nil, x_profile_id: nil, request_options: {})
        #
        # @param campaign_id [String] Path param: Campaign ID from route parameter
        #
        # @param profile_id [String] Path param: Profile ID from route parameter
        #
        # @param sandbox [Boolean] Body param: Set to true to simulate this change. Validation can read live data.
        #
        # @param x_profile_id [String] Header param: An organization can select one of its profiles. The caller's own U
        #
        # @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}, nil]
        #
        # @return [nil]
        #
        # @see Sentdm::Models::Profiles::CampaignDeleteParams
        def delete(campaign_id, params)
          parsed, options = Sentdm::Profiles::CampaignDeleteParams.dump_request(params)
          profile_id =
            parsed.delete(:profile_id) do
              raise ArgumentError.new("missing required path argument #{_1}")
            end
          header_params = {x_profile_id: "x-profile-id"}
          @client.request(
            method: :delete,
            path: ["v3/profiles/%1$s/campaigns/%2$s", profile_id, campaign_id],
            headers: parsed.slice(*header_params.keys).transform_keys(header_params),
            body: parsed.except(*header_params.keys),
            model: NilClass,
            options: options
          )
        end

        # @api private
        #
        # @param client [Sentdm::Client]
        def initialize(client:)
          @client = client
        end
      end
    end
  end
end
