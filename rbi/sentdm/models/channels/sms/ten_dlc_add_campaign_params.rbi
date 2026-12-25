# typed: strong

module Sentdm
  module Models
    module Channels
      module SMS
        class TenDlcAddCampaignParams < Sentdm::Internal::Type::BaseModel
          extend Sentdm::Internal::Type::RequestParameters::Converter
          include Sentdm::Internal::Type::RequestParameters

          OrHash =
            T.type_alias do
              T.any(
                Sentdm::Channels::SMS::TenDlcAddCampaignParams,
                Sentdm::Internal::AnyHash
              )
            end

          # What this programme sends. TCR description: what recipients will get and why, in
          # a sentence. The only one of these TCR takes verbatim as a description of the
          # programme, which is why it is asked for rather than derived from the customer's
          # name.
          sig { returns(String) }
          attr_accessor :description

          # Help keywords. TCR helpKeywords, comma separated, e.g. HELP,INFO.
          sig { returns(String) }
          attr_accessor :help_keywords

          # Help reply. TCR helpMessage. Its presence is what sets subscriberHelp.
          sig { returns(String) }
          attr_accessor :help_message

          # Consent narrative. TCR messageFlow: how recipients opt in, in prose. Under 40
          # characters is refused, and carriers reject vague descriptions — say where opt-in
          # happens, that the box is unchecked by default, and that consent is not a
          # condition of purchase.
          sig { returns(String) }
          attr_accessor :message_flow

          # Opt-in keywords. TCR optinKeywords, comma separated, e.g. START,YES.
          sig { returns(String) }
          attr_accessor :opt_in_keywords

          # Opt-in confirmation. TCR optinMessage. Should state message frequency and that
          # rates may apply. Its presence is what sets subscriberOptin.
          sig { returns(String) }
          attr_accessor :opt_in_message

          # Opt-out keywords. TCR optoutKeywords, comma separated. STOP, END, CANCEL,
          # UNSUBSCRIBE and QUIT are honoured regardless of what is declared.
          sig { returns(String) }
          attr_accessor :opt_out_keywords

          # Opt-out confirmation. TCR optoutMessage. Its presence is what sets
          # subscriberOptout.
          sig { returns(String) }
          attr_accessor :opt_out_message

          # Privacy policy URL. TCR privacyPolicyLink.
          sig { returns(String) }
          attr_accessor :privacy_policy_link

          # Terms and conditions URL. TCR termsAndConditionsLink.
          sig { returns(String) }
          attr_accessor :terms_and_conditions_link

          # Use cases. What the campaign sends, and an example of each. One to five entries;
          # how they register is decided by volume, never declared.
          sig do
            returns(T::Array[Sentdm::Channels::SMS::TenDlcCampaignUseCase])
          end
          attr_accessor :use_cases

          # Expected daily volume. Required for a new campaign. Send the expected messages
          # per day as a positive whole number in a string, e.g. "1000". Omit on a partial
          # update to keep the stored value. Below 2000 messages per day the campaign
          # registers as LOW_VOLUME. At or above that threshold the standard tier applies: a
          # single use case or MIXED. Submission to TCR locks the volume tier.
          sig { returns(String) }
          attr_accessor :volume

          sig { returns(String) }
          attr_accessor :idempotency_key

          # Set to true to simulate this change. Validation can read live data. Rate limits
          # and replay handling still apply.
          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :sandbox

          sig { params(sandbox: T::Boolean).void }
          attr_writer :sandbox

          sig { returns(T.nilable(String)) }
          attr_reader :x_profile_id

          sig { params(x_profile_id: String).void }
          attr_writer :x_profile_id

          sig do
            params(
              description: String,
              help_keywords: String,
              help_message: String,
              message_flow: String,
              opt_in_keywords: String,
              opt_in_message: String,
              opt_out_keywords: String,
              opt_out_message: String,
              privacy_policy_link: String,
              terms_and_conditions_link: String,
              use_cases:
                T::Array[Sentdm::Channels::SMS::TenDlcCampaignUseCase::OrHash],
              volume: String,
              idempotency_key: String,
              sandbox: T::Boolean,
              x_profile_id: String,
              request_options: Sentdm::RequestOptions::OrHash
            ).returns(T.attached_class)
          end
          def self.new(
            # What this programme sends. TCR description: what recipients will get and why, in
            # a sentence. The only one of these TCR takes verbatim as a description of the
            # programme, which is why it is asked for rather than derived from the customer's
            # name.
            description:,
            # Help keywords. TCR helpKeywords, comma separated, e.g. HELP,INFO.
            help_keywords:,
            # Help reply. TCR helpMessage. Its presence is what sets subscriberHelp.
            help_message:,
            # Consent narrative. TCR messageFlow: how recipients opt in, in prose. Under 40
            # characters is refused, and carriers reject vague descriptions — say where opt-in
            # happens, that the box is unchecked by default, and that consent is not a
            # condition of purchase.
            message_flow:,
            # Opt-in keywords. TCR optinKeywords, comma separated, e.g. START,YES.
            opt_in_keywords:,
            # Opt-in confirmation. TCR optinMessage. Should state message frequency and that
            # rates may apply. Its presence is what sets subscriberOptin.
            opt_in_message:,
            # Opt-out keywords. TCR optoutKeywords, comma separated. STOP, END, CANCEL,
            # UNSUBSCRIBE and QUIT are honoured regardless of what is declared.
            opt_out_keywords:,
            # Opt-out confirmation. TCR optoutMessage. Its presence is what sets
            # subscriberOptout.
            opt_out_message:,
            # Privacy policy URL. TCR privacyPolicyLink.
            privacy_policy_link:,
            # Terms and conditions URL. TCR termsAndConditionsLink.
            terms_and_conditions_link:,
            # Use cases. What the campaign sends, and an example of each. One to five entries;
            # how they register is decided by volume, never declared.
            use_cases:,
            # Expected daily volume. Required for a new campaign. Send the expected messages
            # per day as a positive whole number in a string, e.g. "1000". Omit on a partial
            # update to keep the stored value. Below 2000 messages per day the campaign
            # registers as LOW_VOLUME. At or above that threshold the standard tier applies: a
            # single use case or MIXED. Submission to TCR locks the volume tier.
            volume:,
            idempotency_key:,
            # Set to true to simulate this change. Validation can read live data. Rate limits
            # and replay handling still apply.
            sandbox: nil,
            x_profile_id: nil,
            request_options: {}
          )
          end

          sig do
            override.returns(
              {
                description: String,
                help_keywords: String,
                help_message: String,
                message_flow: String,
                opt_in_keywords: String,
                opt_in_message: String,
                opt_out_keywords: String,
                opt_out_message: String,
                privacy_policy_link: String,
                terms_and_conditions_link: String,
                use_cases:
                  T::Array[Sentdm::Channels::SMS::TenDlcCampaignUseCase],
                volume: String,
                idempotency_key: String,
                sandbox: T::Boolean,
                x_profile_id: String,
                request_options: Sentdm::RequestOptions
              }
            )
          end
          def to_hash
          end
        end
      end
    end
  end
end
