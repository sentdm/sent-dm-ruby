# typed: strong

module Sentdm
  module Models
    module Profiles
      class CampaignData < Sentdm::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(Sentdm::Profiles::CampaignData, Sentdm::Internal::AnyHash)
          end

        # Campaign description
        sig { returns(String) }
        attr_accessor :description

        # Campaign name
        sig { returns(String) }
        attr_accessor :name

        # Campaign type (e.g., "KYC", "App").
        #
        # Still required of a caller, and consulted by nothing. It named the signup path
        # that produced the campaign, was written to a column no query filters on, no TCR
        # payload carries and no fee or status decision reads, and is now defaulted at the
        # entity instead. It stays required so that a request which was valid before is
        # still valid — dropping it would be the client-visible change, not keeping it.
        sig { returns(String) }
        attr_accessor :type

        # List of use cases with sample messages
        sig { returns(T::Array[Sentdm::Profiles::CampaignUseCaseData]) }
        attr_accessor :use_cases

        # Required and nonblank for TCR applications. Comma-separated keywords that
        # trigger help message (e.g., "HELP, INFO, SUPPORT")
        sig { returns(T.nilable(String)) }
        attr_accessor :help_keywords

        # Required and nonblank for TCR applications. Message sent when user requests help
        sig { returns(T.nilable(String)) }
        attr_accessor :help_message

        # Required and nonblank for TCR applications. Description of how messages flow in
        # the campaign
        sig { returns(T.nilable(String)) }
        attr_accessor :message_flow

        # Required and nonblank for TCR applications. Comma-separated keywords that
        # trigger opt-in (e.g., "YES, START, SUBSCRIBE")
        sig { returns(T.nilable(String)) }
        attr_accessor :optin_keywords

        # Required and nonblank for TCR applications. Message sent when user opts in
        sig { returns(T.nilable(String)) }
        attr_accessor :optin_message

        # Required and nonblank for TCR applications. Comma-separated keywords that
        # trigger opt-out (e.g., "STOP, UNSUBSCRIBE, END")
        sig { returns(T.nilable(String)) }
        attr_accessor :optout_keywords

        # Required and nonblank for TCR applications. Message sent when user opts out
        sig { returns(T.nilable(String)) }
        attr_accessor :optout_message

        # Required and nonblank for TCR applications. URL to privacy policy
        sig { returns(T.nilable(String)) }
        attr_accessor :privacy_policy_link

        # Required and nonblank for TCR applications. URL to terms and conditions
        sig { returns(T.nilable(String)) }
        attr_accessor :terms_and_conditions_link

        # Optional. If nonblank, supply a whole number from 1 through 2,147,483,647.
        sig { returns(T.nilable(String)) }
        attr_accessor :volume

        # Campaign data for create or update operation
        sig do
          params(
            description: String,
            name: String,
            type: String,
            use_cases: T::Array[Sentdm::Profiles::CampaignUseCaseData::OrHash],
            help_keywords: T.nilable(String),
            help_message: T.nilable(String),
            message_flow: T.nilable(String),
            optin_keywords: T.nilable(String),
            optin_message: T.nilable(String),
            optout_keywords: T.nilable(String),
            optout_message: T.nilable(String),
            privacy_policy_link: T.nilable(String),
            terms_and_conditions_link: T.nilable(String),
            volume: T.nilable(String)
          ).returns(T.attached_class)
        end
        def self.new(
          # Campaign description
          description:,
          # Campaign name
          name:,
          # Campaign type (e.g., "KYC", "App").
          #
          # Still required of a caller, and consulted by nothing. It named the signup path
          # that produced the campaign, was written to a column no query filters on, no TCR
          # payload carries and no fee or status decision reads, and is now defaulted at the
          # entity instead. It stays required so that a request which was valid before is
          # still valid — dropping it would be the client-visible change, not keeping it.
          type:,
          # List of use cases with sample messages
          use_cases:,
          # Required and nonblank for TCR applications. Comma-separated keywords that
          # trigger help message (e.g., "HELP, INFO, SUPPORT")
          help_keywords: nil,
          # Required and nonblank for TCR applications. Message sent when user requests help
          help_message: nil,
          # Required and nonblank for TCR applications. Description of how messages flow in
          # the campaign
          message_flow: nil,
          # Required and nonblank for TCR applications. Comma-separated keywords that
          # trigger opt-in (e.g., "YES, START, SUBSCRIBE")
          optin_keywords: nil,
          # Required and nonblank for TCR applications. Message sent when user opts in
          optin_message: nil,
          # Required and nonblank for TCR applications. Comma-separated keywords that
          # trigger opt-out (e.g., "STOP, UNSUBSCRIBE, END")
          optout_keywords: nil,
          # Required and nonblank for TCR applications. Message sent when user opts out
          optout_message: nil,
          # Required and nonblank for TCR applications. URL to privacy policy
          privacy_policy_link: nil,
          # Required and nonblank for TCR applications. URL to terms and conditions
          terms_and_conditions_link: nil,
          # Optional. If nonblank, supply a whole number from 1 through 2,147,483,647.
          volume: nil
        )
        end

        sig do
          override.returns(
            {
              description: String,
              name: String,
              type: String,
              use_cases: T::Array[Sentdm::Profiles::CampaignUseCaseData],
              help_keywords: T.nilable(String),
              help_message: T.nilable(String),
              message_flow: T.nilable(String),
              optin_keywords: T.nilable(String),
              optin_message: T.nilable(String),
              optout_keywords: T.nilable(String),
              optout_message: T.nilable(String),
              privacy_policy_link: T.nilable(String),
              terms_and_conditions_link: T.nilable(String),
              volume: T.nilable(String)
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end
