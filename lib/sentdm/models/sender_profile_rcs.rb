# frozen_string_literal: true

module Sentdm
  module Models
    # Asks for an RCS agent of the profile's own, optionally with the full order form
    # inline.
    #
    # Two modes, distinguished by whether any field is populated: "rcs": {} — intent
    # only. Records that the profile wants its own agent; the order form is submitted
    # separately through POST /v3/channels/rcs once the fields are ready. "rcs": {
    # ...fields... } — full form. All required fields must be present; the agent is
    # created alongside the profile in one call. Omitting opt_in_screenshot_url is
    # allowed.
    module SenderProfileRcs
      extend Sentdm::Internal::Type::Union

      variant -> { Sentdm::SenderProfileRcs::UnionMember0 }

      variant -> { Sentdm::SenderProfileRcs::UnionMember1 }

      class UnionMember0 < Sentdm::Internal::Type::BaseModel
        # @!attribute agent_use_case
        #
        #   @return [Symbol, Sentdm::Models::SenderProfileRcs::UnionMember0::AgentUseCase, nil]
        optional :agent_use_case, enum: -> { Sentdm::SenderProfileRcs::UnionMember0::AgentUseCase }

        # @!attribute banner_url
        #
        #   @return [String, nil]
        optional :banner_url, String

        # @!attribute billing_category
        #
        #   @return [Symbol, Sentdm::Models::SenderProfileRcs::UnionMember0::BillingCategory, nil]
        optional :billing_category,
                 enum: -> { Sentdm::SenderProfileRcs::UnionMember0::BillingCategory },
                 nil?: true

        # @!attribute brand_color
        #
        #   @return [String, nil]
        optional :brand_color, String

        # @!attribute brand_email
        #
        #   @return [String, nil]
        optional :brand_email, String

        # @!attribute brand_name
        #
        #   @return [String, nil]
        optional :brand_name, String

        # @!attribute brand_phone_number
        #
        #   @return [String, nil]
        optional :brand_phone_number, String

        # @!attribute brief_company_description
        #
        #   @return [String, nil]
        optional :brief_company_description, String

        # @!attribute company_ein
        #
        #   @return [String, nil]
        optional :company_ein, String

        # @!attribute contact_name_and_title
        #
        #   @return [String, nil]
        optional :contact_name_and_title, String

        # @!attribute customer_support_email
        #
        #   @return [String, nil]
        optional :customer_support_email, String

        # @!attribute customer_support_phone_number
        #
        #   @return [String, nil]
        optional :customer_support_phone_number, String

        # @!attribute description
        #
        #   @return [String, nil]
        optional :description, String

        # @!attribute display_name
        #
        #   @return [String, nil]
        optional :display_name, String

        # @!attribute entity_type
        #
        #   @return [String, nil]
        optional :entity_type, String

        # @!attribute help_message
        #
        #   @return [String, nil]
        optional :help_message, String

        # @!attribute hosting_region
        #
        #   @return [Symbol, Sentdm::Models::SenderProfileRcs::UnionMember0::HostingRegion, nil]
        optional :hosting_region, enum: -> { Sentdm::SenderProfileRcs::UnionMember0::HostingRegion }, nil?: true

        # @!attribute logo_url
        #
        #   @return [String, nil]
        optional :logo_url, String

        # @!attribute official_address
        #   The registered address of the company behind the agent.
        #
        #   @return [Sentdm::Models::Channels::RcsAddress, nil]
        optional :official_address, -> { Sentdm::Channels::RcsAddress }

        # @!attribute opt_in_process_description
        #
        #   @return [String, nil]
        optional :opt_in_process_description, String

        # @!attribute opt_in_screenshot_url
        #   Optional — uploaded separately and its URL may not be known at submission time.
        #
        #   @return [String, nil]
        optional :opt_in_screenshot_url, String, nil?: true

        # @!attribute privacy_policy_url
        #
        #   @return [String, nil]
        optional :privacy_policy_url, String

        # @!attribute sample_messages
        #
        #   @return [Array<String>, nil]
        optional :sample_messages, Sentdm::Internal::Type::ArrayOf[String]

        # @!attribute start_message
        #
        #   @return [String, nil]
        optional :start_message, String

        # @!attribute stop_message
        #
        #   @return [String, nil]
        optional :stop_message, String

        # @!attribute terms_and_conditions_url
        #
        #   @return [String, nil]
        optional :terms_and_conditions_url, String

        # @!attribute website_url
        #
        #   @return [String, nil]
        optional :website_url, String

        # @!method initialize(agent_use_case: nil, banner_url: nil, billing_category: nil, brand_color: nil, brand_email: nil, brand_name: nil, brand_phone_number: nil, brief_company_description: nil, company_ein: nil, contact_name_and_title: nil, customer_support_email: nil, customer_support_phone_number: nil, description: nil, display_name: nil, entity_type: nil, help_message: nil, hosting_region: nil, logo_url: nil, official_address: nil, opt_in_process_description: nil, opt_in_screenshot_url: nil, privacy_policy_url: nil, sample_messages: nil, start_message: nil, stop_message: nil, terms_and_conditions_url: nil, website_url: nil)
        #   @param agent_use_case [Symbol, Sentdm::Models::SenderProfileRcs::UnionMember0::AgentUseCase]
        #
        #   @param banner_url [String]
        #
        #   @param billing_category [Symbol, Sentdm::Models::SenderProfileRcs::UnionMember0::BillingCategory, nil]
        #
        #   @param brand_color [String]
        #
        #   @param brand_email [String]
        #
        #   @param brand_name [String]
        #
        #   @param brand_phone_number [String]
        #
        #   @param brief_company_description [String]
        #
        #   @param company_ein [String]
        #
        #   @param contact_name_and_title [String]
        #
        #   @param customer_support_email [String]
        #
        #   @param customer_support_phone_number [String]
        #
        #   @param description [String]
        #
        #   @param display_name [String]
        #
        #   @param entity_type [String]
        #
        #   @param help_message [String]
        #
        #   @param hosting_region [Symbol, Sentdm::Models::SenderProfileRcs::UnionMember0::HostingRegion, nil]
        #
        #   @param logo_url [String]
        #
        #   @param official_address [Sentdm::Models::Channels::RcsAddress] The registered address of the company behind the agent.
        #
        #   @param opt_in_process_description [String]
        #
        #   @param opt_in_screenshot_url [String, nil] Optional — uploaded separately and its URL may not be known at submission time.
        #
        #   @param privacy_policy_url [String]
        #
        #   @param sample_messages [Array<String>]
        #
        #   @param start_message [String]
        #
        #   @param stop_message [String]
        #
        #   @param terms_and_conditions_url [String]
        #
        #   @param website_url [String]

        # @see Sentdm::Models::SenderProfileRcs::UnionMember0#agent_use_case
        module AgentUseCase
          extend Sentdm::Internal::Type::Enum

          VERIFICATION = :VERIFICATION
          NOTIFICATIONS = :NOTIFICATIONS
          MARKETING = :MARKETING
          MULTI_USE = :MULTI_USE

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see Sentdm::Models::SenderProfileRcs::UnionMember0#billing_category
        module BillingCategory
          extend Sentdm::Internal::Type::Enum

          CONVERSATIONAL = :CONVERSATIONAL
          SINGLE_MESSAGE = :SINGLE_MESSAGE
          BASIC_MESSAGE = :BASIC_MESSAGE

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see Sentdm::Models::SenderProfileRcs::UnionMember0#hosting_region
        module HostingRegion
          extend Sentdm::Internal::Type::Enum

          US = :us
          EU = :eu

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      class UnionMember1 < Sentdm::Internal::Type::BaseModel
        # @!attribute agent_use_case
        #
        #   @return [Symbol, Sentdm::Models::SenderProfileRcs::UnionMember1::AgentUseCase]
        required :agent_use_case, enum: -> { Sentdm::SenderProfileRcs::UnionMember1::AgentUseCase }

        # @!attribute banner_url
        #
        #   @return [String]
        required :banner_url, String

        # @!attribute brand_color
        #
        #   @return [String]
        required :brand_color, String

        # @!attribute brand_email
        #
        #   @return [String]
        required :brand_email, String

        # @!attribute brand_name
        #
        #   @return [String]
        required :brand_name, String

        # @!attribute brand_phone_number
        #
        #   @return [String]
        required :brand_phone_number, String

        # @!attribute brief_company_description
        #
        #   @return [String]
        required :brief_company_description, String

        # @!attribute company_ein
        #
        #   @return [String]
        required :company_ein, String

        # @!attribute contact_name_and_title
        #
        #   @return [String]
        required :contact_name_and_title, String

        # @!attribute customer_support_email
        #
        #   @return [String]
        required :customer_support_email, String

        # @!attribute customer_support_phone_number
        #
        #   @return [String]
        required :customer_support_phone_number, String

        # @!attribute description
        #
        #   @return [String]
        required :description, String

        # @!attribute display_name
        #
        #   @return [String]
        required :display_name, String

        # @!attribute entity_type
        #
        #   @return [String]
        required :entity_type, String

        # @!attribute help_message
        #
        #   @return [String]
        required :help_message, String

        # @!attribute logo_url
        #
        #   @return [String]
        required :logo_url, String

        # @!attribute official_address
        #   The registered address of the company behind the agent.
        #
        #   @return [Sentdm::Models::Channels::RcsAddress]
        required :official_address, -> { Sentdm::Channels::RcsAddress }

        # @!attribute opt_in_process_description
        #
        #   @return [String]
        required :opt_in_process_description, String

        # @!attribute privacy_policy_url
        #
        #   @return [String]
        required :privacy_policy_url, String

        # @!attribute sample_messages
        #
        #   @return [Array<String>]
        required :sample_messages, Sentdm::Internal::Type::ArrayOf[String]

        # @!attribute start_message
        #
        #   @return [String]
        required :start_message, String

        # @!attribute stop_message
        #
        #   @return [String]
        required :stop_message, String

        # @!attribute terms_and_conditions_url
        #
        #   @return [String]
        required :terms_and_conditions_url, String

        # @!attribute website_url
        #
        #   @return [String]
        required :website_url, String

        # @!attribute billing_category
        #
        #   @return [Symbol, Sentdm::Models::SenderProfileRcs::UnionMember1::BillingCategory, nil]
        optional :billing_category,
                 enum: -> { Sentdm::SenderProfileRcs::UnionMember1::BillingCategory },
                 nil?: true

        # @!attribute hosting_region
        #
        #   @return [Symbol, Sentdm::Models::SenderProfileRcs::UnionMember1::HostingRegion, nil]
        optional :hosting_region, enum: -> { Sentdm::SenderProfileRcs::UnionMember1::HostingRegion }, nil?: true

        # @!attribute opt_in_screenshot_url
        #   Optional — uploaded separately and its URL may not be known at submission time.
        #
        #   @return [String, nil]
        optional :opt_in_screenshot_url, String, nil?: true

        # @!method initialize(agent_use_case:, banner_url:, brand_color:, brand_email:, brand_name:, brand_phone_number:, brief_company_description:, company_ein:, contact_name_and_title:, customer_support_email:, customer_support_phone_number:, description:, display_name:, entity_type:, help_message:, logo_url:, official_address:, opt_in_process_description:, privacy_policy_url:, sample_messages:, start_message:, stop_message:, terms_and_conditions_url:, website_url:, billing_category: nil, hosting_region: nil, opt_in_screenshot_url: nil)
        #   @param agent_use_case [Symbol, Sentdm::Models::SenderProfileRcs::UnionMember1::AgentUseCase]
        #
        #   @param banner_url [String]
        #
        #   @param brand_color [String]
        #
        #   @param brand_email [String]
        #
        #   @param brand_name [String]
        #
        #   @param brand_phone_number [String]
        #
        #   @param brief_company_description [String]
        #
        #   @param company_ein [String]
        #
        #   @param contact_name_and_title [String]
        #
        #   @param customer_support_email [String]
        #
        #   @param customer_support_phone_number [String]
        #
        #   @param description [String]
        #
        #   @param display_name [String]
        #
        #   @param entity_type [String]
        #
        #   @param help_message [String]
        #
        #   @param logo_url [String]
        #
        #   @param official_address [Sentdm::Models::Channels::RcsAddress] The registered address of the company behind the agent.
        #
        #   @param opt_in_process_description [String]
        #
        #   @param privacy_policy_url [String]
        #
        #   @param sample_messages [Array<String>]
        #
        #   @param start_message [String]
        #
        #   @param stop_message [String]
        #
        #   @param terms_and_conditions_url [String]
        #
        #   @param website_url [String]
        #
        #   @param billing_category [Symbol, Sentdm::Models::SenderProfileRcs::UnionMember1::BillingCategory, nil]
        #
        #   @param hosting_region [Symbol, Sentdm::Models::SenderProfileRcs::UnionMember1::HostingRegion, nil]
        #
        #   @param opt_in_screenshot_url [String, nil] Optional — uploaded separately and its URL may not be known at submission time.

        # @see Sentdm::Models::SenderProfileRcs::UnionMember1#agent_use_case
        module AgentUseCase
          extend Sentdm::Internal::Type::Enum

          VERIFICATION = :VERIFICATION
          NOTIFICATIONS = :NOTIFICATIONS
          MARKETING = :MARKETING
          MULTI_USE = :MULTI_USE

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see Sentdm::Models::SenderProfileRcs::UnionMember1#billing_category
        module BillingCategory
          extend Sentdm::Internal::Type::Enum

          CONVERSATIONAL = :CONVERSATIONAL
          SINGLE_MESSAGE = :SINGLE_MESSAGE
          BASIC_MESSAGE = :BASIC_MESSAGE

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see Sentdm::Models::SenderProfileRcs::UnionMember1#hosting_region
        module HostingRegion
          extend Sentdm::Internal::Type::Enum

          US = :us
          EU = :eu

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      # @!method self.variants
      #   @return [Array(Sentdm::Models::SenderProfileRcs::UnionMember0, Sentdm::Models::SenderProfileRcs::UnionMember1)]
    end
  end
end
