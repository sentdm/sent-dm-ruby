# typed: strong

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
        # **Deprecated.** This endpoint is replaced by `/v3/sender-profiles` and will be
        # removed in a future release. It still behaves exactly as before, so nothing
        # needs to change today — but new integrations should use `/v3/sender-profiles`,
        # which models a profile's markets, compliance, brand, campaigns and billing
        # explicitly.
        #
        # Creates a new campaign scoped under the brand of the specified profile. Each
        # campaign must include at least one use case with sample messages.
        sig do
          params(
            profile_id: String,
            campaign: Sentdm::Profiles::CampaignData::OrHash,
            sandbox: T::Boolean,
            idempotency_key: String,
            x_profile_id: String,
            request_options: Sentdm::RequestOptions::OrHash
          )
            .returns(Sentdm::Profiles::APIResponseOfBrandCampaign)
        end
        def create(
          # Path param: Profile ID from route
        profile_id,
          # Body param: Campaign data for create or update operation
        campaign:,
          # Body param: Set to true to simulate this change. Validation can read live data.
        # Rate limits and replay handling still apply.
        sandbox: nil,
          # Header param: Use a fresh key per operation. Use 1–255 letters, decimal digits,
        # hyphens or underscores (ASCII recommended; the server also accepts Unicode
        # letters and decimal digits in a single UTF-16 unit). Other keys are ignored.
        # Eligible stored successes replay for 24 hours; see Idempotency.
        idempotency_key: nil,
          # Header param: An organization can select one of its profiles. The caller's own
        # UUID leaves scope unchanged. A profile key cannot select another account.
        x_profile_id: nil,
          request_options: {}
        ); end

        # **Deprecated.** This endpoint is replaced by `/v3/sender-profiles` and will be
        # removed in a future release. It still behaves exactly as before, so nothing
        # needs to change today — but new integrations should use `/v3/sender-profiles`,
        # which models a profile's markets, compliance, brand, campaigns and billing
        # explicitly.
        #
        # Updates an existing campaign under the brand of the specified profile. Once the
        # campaign has been submitted to TCR its volume can no longer move between low
        # volume (under 2,000 messages a day) and high volume.
        sig do
          params(
            campaign_id: String,
            profile_id: String,
            campaign: Sentdm::Profiles::CampaignData::OrHash,
            sandbox: T::Boolean,
            idempotency_key: String,
            x_profile_id: String,
            request_options: Sentdm::RequestOptions::OrHash
          )
            .returns(Sentdm::Profiles::APIResponseOfBrandCampaign)
        end
        def update(
          # Path param: Campaign ID from route
        campaign_id,
          # Path param: Profile ID from route
        profile_id:,
          # Body param: Campaign data for create or update operation
        campaign:,
          # Body param: Set to true to simulate this change. Validation can read live data.
        # Rate limits and replay handling still apply.
        sandbox: nil,
          # Header param: Use a fresh key per operation. Use 1–255 letters, decimal digits,
        # hyphens or underscores (ASCII recommended; the server also accepts Unicode
        # letters and decimal digits in a single UTF-16 unit). Other keys are ignored.
        # Eligible stored successes replay for 24 hours; see Idempotency.
        idempotency_key: nil,
          # Header param: An organization can select one of its profiles. The caller's own
        # UUID leaves scope unchanged. A profile key cannot select another account.
        x_profile_id: nil,
          request_options: {}
        ); end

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
        sig do
          params(profile_id: String, x_profile_id: String, request_options: Sentdm::RequestOptions::OrHash)
            .returns(Sentdm::Profiles::APIResponseOfListOfBrandCampaign)
        end
        def list(
          # Profile ID from route
        profile_id,
          # An organization can select one of its profiles. The caller's own UUID leaves
        # scope unchanged. A profile key cannot select another account.
        x_profile_id: nil,
          request_options: {}
        ); end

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
        sig do
          params(
            campaign_id: String,
            profile_id: String,
            sandbox: T::Boolean,
            x_profile_id: String,
            request_options: Sentdm::RequestOptions::OrHash
          )
            .void
        end
        def delete(
          # Path param: Campaign ID from route parameter
        campaign_id,
          # Path param: Profile ID from route parameter
        profile_id:,
          # Body param: Set to true to simulate this change. Validation can read live data.
        # Rate limits and replay handling still apply.
        sandbox: nil,
          # Header param: An organization can select one of its profiles. The caller's own
        # UUID leaves scope unchanged. A profile key cannot select another account.
        x_profile_id: nil,
          request_options: {}
        ); end

        # @api private
        sig { params(client: Sentdm::Client).returns(T.attached_class) }
        def self.new(client:); end
      end
    end
  end
end
