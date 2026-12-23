# frozen_string_literal: true

module Sentdm
  module Models
    module Channels
      module SMS
        # @see Sentdm::Resources::Channels::SMS::TenDlc#update_campaign
        class TenDlcUpdateCampaignParams < Sentdm::Internal::Type::BaseModel
          extend Sentdm::Internal::Type::RequestParameters::Converter
          include Sentdm::Internal::Type::RequestParameters

          # @!attribute campaign_id
          #
          #   @return [String]
          required :campaign_id, String

          # @!attribute body
          #   The fields to change, at the top level. Partial: a field left out keeps its
          #   value.
          #
          #   @return [Sentdm::Models::Channels::SMS::TenDlcUpdateCampaignParams::Body]
          required :body, -> { Sentdm::Channels::SMS::TenDlcUpdateCampaignParams::Body }

          # @!attribute idempotency_key
          #
          #   @return [String, nil]
          optional :idempotency_key, String

          # @!attribute x_profile_id
          #
          #   @return [String, nil]
          optional :x_profile_id, String

          # @!method initialize(campaign_id:, body:, idempotency_key: nil, x_profile_id: nil, request_options: {})
          #   Some parameter documentations has been truncated, see
          #   {Sentdm::Models::Channels::SMS::TenDlcUpdateCampaignParams} for more details.
          #
          #   @param campaign_id [String]
          #
          #   @param body [Sentdm::Models::Channels::SMS::TenDlcUpdateCampaignParams::Body] The fields to change, at the top level. Partial: a field left out keeps its valu
          #
          #   @param idempotency_key [String]
          #
          #   @param x_profile_id [String]
          #
          #   @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}]

          class Body < Sentdm::Internal::Type::BaseModel
            # @!attribute description
            #   What this programme sends. TCR description: what recipients will get and why, in
            #   a sentence. The only one of these TCR takes verbatim as a description of the
            #   programme, which is why it is asked for rather than derived from the customer's
            #   name.
            #
            #   @return [String, nil]
            optional :description, String

            # @!attribute help_keywords
            #   Help keywords. TCR helpKeywords, comma separated, e.g. HELP,INFO.
            #
            #   @return [String, nil]
            optional :help_keywords, String

            # @!attribute help_message
            #   Help reply. TCR helpMessage. Its presence is what sets subscriberHelp.
            #
            #   @return [String, nil]
            optional :help_message, String

            # @!attribute message_flow
            #   Consent narrative. TCR messageFlow: how recipients opt in, in prose. Under 40
            #   characters is refused, and carriers reject vague descriptions — say where opt-in
            #   happens, that the box is unchecked by default, and that consent is not a
            #   condition of purchase.
            #
            #   @return [String, nil]
            optional :message_flow, String

            # @!attribute opt_in_keywords
            #   Opt-in keywords. TCR optinKeywords, comma separated, e.g. START,YES.
            #
            #   @return [String, nil]
            optional :opt_in_keywords, String

            # @!attribute opt_in_message
            #   Opt-in confirmation. TCR optinMessage. Should state message frequency and that
            #   rates may apply. Its presence is what sets subscriberOptin.
            #
            #   @return [String, nil]
            optional :opt_in_message, String

            # @!attribute opt_out_keywords
            #   Opt-out keywords. TCR optoutKeywords, comma separated. STOP, END, CANCEL,
            #   UNSUBSCRIBE and QUIT are honoured regardless of what is declared.
            #
            #   @return [String, nil]
            optional :opt_out_keywords, String

            # @!attribute opt_out_message
            #   Opt-out confirmation. TCR optoutMessage. Its presence is what sets
            #   subscriberOptout.
            #
            #   @return [String, nil]
            optional :opt_out_message, String

            # @!attribute privacy_policy_link
            #   Privacy policy URL. TCR privacyPolicyLink.
            #
            #   @return [String, nil]
            optional :privacy_policy_link, String

            # @!attribute sandbox
            #   Set to true to simulate this change. Validation can read live data. Rate limits
            #   and replay handling still apply.
            #
            #   @return [Boolean, nil]
            optional :sandbox, Sentdm::Internal::Type::Boolean

            # @!attribute terms_and_conditions_link
            #   Terms and conditions URL. TCR termsAndConditionsLink.
            #
            #   @return [String, nil]
            optional :terms_and_conditions_link, String

            # @!attribute use_cases
            #   Use cases. What the campaign sends, and an example of each. One to five entries;
            #   how they register is decided by volume, never declared.
            #
            #   @return [Array<Sentdm::Models::Channels::SMS::TenDlcCampaignUseCase>, nil]
            optional :use_cases, -> { Sentdm::Internal::Type::ArrayOf[Sentdm::Channels::SMS::TenDlcCampaignUseCase] }

            # @!attribute volume
            #   Expected monthly volume. Required when submitting a campaign. Omit on a partial
            #   update to keep the stored value. A whole number of messages, e.g. 1000 or 10000.
            #   Decides how the campaign registers and which fee tier applies: below the
            #   low-volume threshold it registers as LOW_VOLUME with sub-use-cases, above it as
            #   a single use case or MIXED.
            #
            #   @return [String, nil]
            optional :volume, String

            # @!method initialize(description: nil, help_keywords: nil, help_message: nil, message_flow: nil, opt_in_keywords: nil, opt_in_message: nil, opt_out_keywords: nil, opt_out_message: nil, privacy_policy_link: nil, sandbox: nil, terms_and_conditions_link: nil, use_cases: nil, volume: nil)
            #   Some parameter documentations has been truncated, see
            #   {Sentdm::Models::Channels::SMS::TenDlcUpdateCampaignParams::Body} for more
            #   details.
            #
            #   The fields to change, at the top level. Partial: a field left out keeps its
            #   value.
            #
            #   @param description [String] What this programme sends. TCR description: what recipients will get and why, in
            #
            #   @param help_keywords [String] Help keywords. TCR helpKeywords, comma separated, e.g. HELP,INFO.
            #
            #   @param help_message [String] Help reply. TCR helpMessage. Its presence is what sets subscriberHelp.
            #
            #   @param message_flow [String] Consent narrative. TCR messageFlow: how recipients opt in, in prose. Under 40 ch
            #
            #   @param opt_in_keywords [String] Opt-in keywords. TCR optinKeywords, comma separated, e.g. START,YES.
            #
            #   @param opt_in_message [String] Opt-in confirmation. TCR optinMessage. Should state message frequency and that r
            #
            #   @param opt_out_keywords [String] Opt-out keywords. TCR optoutKeywords, comma separated. STOP, END, CANCEL, UNSUBS
            #
            #   @param opt_out_message [String] Opt-out confirmation. TCR optoutMessage. Its presence is what sets subscriberOpt
            #
            #   @param privacy_policy_link [String] Privacy policy URL. TCR privacyPolicyLink.
            #
            #   @param sandbox [Boolean] Set to true to simulate this change. Validation can read live data. Rate limits
            #
            #   @param terms_and_conditions_link [String] Terms and conditions URL. TCR termsAndConditionsLink.
            #
            #   @param use_cases [Array<Sentdm::Models::Channels::SMS::TenDlcCampaignUseCase>] Use cases. What the campaign sends, and an example of each. One to five entries;
            #
            #   @param volume [String] Expected monthly volume. Required when submitting a campaign. Omit on a partial
          end
        end
      end
    end
  end
end
