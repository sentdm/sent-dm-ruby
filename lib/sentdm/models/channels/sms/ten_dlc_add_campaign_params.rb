# frozen_string_literal: true

module Sentdm
  module Models
    module Channels
      module SMS
        # @see Sentdm::Resources::Channels::SMS::TenDlc#add_campaign
        class TenDlcAddCampaignParams < Sentdm::Internal::Type::BaseModel
          extend Sentdm::Internal::Type::RequestParameters::Converter
          include Sentdm::Internal::Type::RequestParameters

          # @!attribute description
          #   What this programme sends. TCR description: what recipients will get and why, in
          #   a sentence. The only one of these TCR takes verbatim as a description of the
          #   programme, which is why it is asked for rather than derived from the customer's
          #   name.
          #
          #   @return [String]
          required :description, String

          # @!attribute help_keywords
          #   Help keywords. TCR helpKeywords, comma separated, e.g. HELP,INFO.
          #
          #   @return [String]
          required :help_keywords, String

          # @!attribute help_message
          #   Help reply. TCR helpMessage. Its presence is what sets subscriberHelp.
          #
          #   @return [String]
          required :help_message, String

          # @!attribute message_flow
          #   Consent narrative. TCR messageFlow: how recipients opt in, in prose. Under 40
          #   characters is refused, and carriers reject vague descriptions — say where opt-in
          #   happens, that the box is unchecked by default, and that consent is not a
          #   condition of purchase.
          #
          #   @return [String]
          required :message_flow, String

          # @!attribute opt_in_keywords
          #   Opt-in keywords. TCR optinKeywords, comma separated, e.g. START,YES.
          #
          #   @return [String]
          required :opt_in_keywords, String

          # @!attribute opt_in_message
          #   Opt-in confirmation. TCR optinMessage. Should state message frequency and that
          #   rates may apply. Its presence is what sets subscriberOptin.
          #
          #   @return [String]
          required :opt_in_message, String

          # @!attribute opt_out_keywords
          #   Opt-out keywords. TCR optoutKeywords, comma separated. STOP, END, CANCEL,
          #   UNSUBSCRIBE and QUIT are honoured regardless of what is declared.
          #
          #   @return [String]
          required :opt_out_keywords, String

          # @!attribute opt_out_message
          #   Opt-out confirmation. TCR optoutMessage. Its presence is what sets
          #   subscriberOptout.
          #
          #   @return [String]
          required :opt_out_message, String

          # @!attribute privacy_policy_link
          #   Privacy policy URL. TCR privacyPolicyLink.
          #
          #   @return [String]
          required :privacy_policy_link, String

          # @!attribute terms_and_conditions_link
          #   Terms and conditions URL. TCR termsAndConditionsLink.
          #
          #   @return [String]
          required :terms_and_conditions_link, String

          # @!attribute use_cases
          #   Use cases. What the campaign sends, and an example of each. One to five entries;
          #   how they register is decided by volume, never declared.
          #
          #   @return [Array<Sentdm::Models::Channels::SMS::TenDlcCampaignUseCase>]
          required :use_cases, -> { Sentdm::Internal::Type::ArrayOf[Sentdm::Channels::SMS::TenDlcCampaignUseCase] }

          # @!attribute volume
          #   Expected daily volume. Required for a new campaign. Send the expected messages
          #   per day as a positive whole number in a string, e.g. "1000". Omit on a partial
          #   update to keep the stored value. Below 2000 messages per day the campaign
          #   registers as LOW_VOLUME. At or above that threshold the standard tier applies: a
          #   single use case or MIXED. Submission to TCR locks the volume tier.
          #
          #   @return [String]
          required :volume, String

          # @!attribute idempotency_key
          #
          #   @return [String]
          required :idempotency_key, String

          # @!attribute sandbox
          #   Set to true to simulate this change. Validation can read live data. Rate limits
          #   and replay handling still apply.
          #
          #   @return [Boolean, nil]
          optional :sandbox, Sentdm::Internal::Type::Boolean

          # @!attribute x_profile_id
          #
          #   @return [String, nil]
          optional :x_profile_id, String

          # @!method initialize(description:, help_keywords:, help_message:, message_flow:, opt_in_keywords:, opt_in_message:, opt_out_keywords:, opt_out_message:, privacy_policy_link:, terms_and_conditions_link:, use_cases:, volume:, idempotency_key:, sandbox: nil, x_profile_id: nil, request_options: {})
          #   Some parameter documentations has been truncated, see
          #   {Sentdm::Models::Channels::SMS::TenDlcAddCampaignParams} for more details.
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
          #   @param terms_and_conditions_link [String] Terms and conditions URL. TCR termsAndConditionsLink.
          #
          #   @param use_cases [Array<Sentdm::Models::Channels::SMS::TenDlcCampaignUseCase>] Use cases. What the campaign sends, and an example of each. One to five entries;
          #
          #   @param volume [String] Expected daily volume. Required for a new campaign. Send the expected messages p
          #
          #   @param idempotency_key [String]
          #
          #   @param sandbox [Boolean] Set to true to simulate this change. Validation can read live data. Rate limits
          #
          #   @param x_profile_id [String]
          #
          #   @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}]
        end
      end
    end
  end
end
