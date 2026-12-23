# typed: strong

module Sentdm
  module Models
    class SenderProfileRcs < Sentdm::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Sentdm::SenderProfileRcs, Sentdm::Internal::AnyHash)
        end

      sig { returns(T.nilable(String)) }
      attr_accessor :description

      # Use case after trimming, case-insensitive: VERIFICATION, NOTIFICATIONS,
      # MARKETING, MULTI_USE.
      sig { returns(T.nilable(String)) }
      attr_accessor :agent_use_case

      sig { returns(T.nilable(String)) }
      attr_accessor :banner_url

      # Billing category after trimming, case-insensitive: CONVERSATIONAL,
      # SINGLE_MESSAGE, BASIC_MESSAGE.
      sig { returns(T.nilable(String)) }
      attr_accessor :billing_category

      sig { returns(T.nilable(String)) }
      attr_accessor :brand_color

      sig { returns(T.nilable(String)) }
      attr_accessor :brand_email

      sig { returns(T.nilable(String)) }
      attr_accessor :brand_name

      sig { returns(T.nilable(String)) }
      attr_accessor :brand_phone_number

      sig { returns(T.nilable(String)) }
      attr_accessor :brief_company_description

      sig { returns(T.nilable(String)) }
      attr_accessor :company_ein

      sig { returns(T.nilable(String)) }
      attr_accessor :contact_name_and_title

      sig { returns(T.nilable(String)) }
      attr_accessor :customer_support_email

      sig { returns(T.nilable(String)) }
      attr_accessor :customer_support_phone_number

      sig { returns(T.nilable(String)) }
      attr_accessor :display_name

      sig { returns(T.nilable(String)) }
      attr_accessor :entity_type

      sig { returns(T.nilable(String)) }
      attr_accessor :help_message

      # Region after trimming, case-insensitive: us, eu.
      sig { returns(T.nilable(String)) }
      attr_accessor :hosting_region

      sig { returns(T.nilable(String)) }
      attr_accessor :logo_url

      # For a new application supply street, city, state, postal_code and country. Older
      # records may omit address fields.
      sig { returns(T.nilable(Sentdm::Channels::RcsAddress)) }
      attr_reader :official_address

      sig do
        params(
          official_address: T.nilable(Sentdm::Channels::RcsAddress::OrHash)
        ).void
      end
      attr_writer :official_address

      sig { returns(T.nilable(String)) }
      attr_accessor :opt_in_process_description

      # Optional — uploaded separately and its URL may not be known at submission time.
      sig { returns(T.nilable(String)) }
      attr_accessor :opt_in_screenshot_url

      sig { returns(T.nilable(String)) }
      attr_accessor :privacy_policy_url

      sig { returns(T.nilable(T::Array[String])) }
      attr_accessor :sample_messages

      sig { returns(T.nilable(String)) }
      attr_accessor :start_message

      sig { returns(T.nilable(String)) }
      attr_accessor :stop_message

      sig { returns(T.nilable(String)) }
      attr_accessor :terms_and_conditions_url

      sig { returns(T.nilable(String)) }
      attr_accessor :website_url

      # An empty object or an object with only null values defers setup. For a full
      # application supply every field except hosting_region, billing_category and
      # opt_in_screenshot_url. Supply nonblank text, a complete official address, HTTP
      # or HTTPS URLs and at least one sample message.
      sig do
        params(
          description: T.nilable(String),
          agent_use_case: T.nilable(String),
          banner_url: T.nilable(String),
          billing_category: T.nilable(String),
          brand_color: T.nilable(String),
          brand_email: T.nilable(String),
          brand_name: T.nilable(String),
          brand_phone_number: T.nilable(String),
          brief_company_description: T.nilable(String),
          company_ein: T.nilable(String),
          contact_name_and_title: T.nilable(String),
          customer_support_email: T.nilable(String),
          customer_support_phone_number: T.nilable(String),
          display_name: T.nilable(String),
          entity_type: T.nilable(String),
          help_message: T.nilable(String),
          hosting_region: T.nilable(String),
          logo_url: T.nilable(String),
          official_address: T.nilable(Sentdm::Channels::RcsAddress::OrHash),
          opt_in_process_description: T.nilable(String),
          opt_in_screenshot_url: T.nilable(String),
          privacy_policy_url: T.nilable(String),
          sample_messages: T.nilable(T::Array[String]),
          start_message: T.nilable(String),
          stop_message: T.nilable(String),
          terms_and_conditions_url: T.nilable(String),
          website_url: T.nilable(String)
        ).returns(T.attached_class)
      end
      def self.new(
        description:,
        # Use case after trimming, case-insensitive: VERIFICATION, NOTIFICATIONS,
        # MARKETING, MULTI_USE.
        agent_use_case: nil,
        banner_url: nil,
        # Billing category after trimming, case-insensitive: CONVERSATIONAL,
        # SINGLE_MESSAGE, BASIC_MESSAGE.
        billing_category: nil,
        brand_color: nil,
        brand_email: nil,
        brand_name: nil,
        brand_phone_number: nil,
        brief_company_description: nil,
        company_ein: nil,
        contact_name_and_title: nil,
        customer_support_email: nil,
        customer_support_phone_number: nil,
        display_name: nil,
        entity_type: nil,
        help_message: nil,
        # Region after trimming, case-insensitive: us, eu.
        hosting_region: nil,
        logo_url: nil,
        # For a new application supply street, city, state, postal_code and country. Older
        # records may omit address fields.
        official_address: nil,
        opt_in_process_description: nil,
        # Optional — uploaded separately and its URL may not be known at submission time.
        opt_in_screenshot_url: nil,
        privacy_policy_url: nil,
        sample_messages: nil,
        start_message: nil,
        stop_message: nil,
        terms_and_conditions_url: nil,
        website_url: nil
      )
      end

      sig do
        override.returns(
          {
            description: T.nilable(String),
            agent_use_case: T.nilable(String),
            banner_url: T.nilable(String),
            billing_category: T.nilable(String),
            brand_color: T.nilable(String),
            brand_email: T.nilable(String),
            brand_name: T.nilable(String),
            brand_phone_number: T.nilable(String),
            brief_company_description: T.nilable(String),
            company_ein: T.nilable(String),
            contact_name_and_title: T.nilable(String),
            customer_support_email: T.nilable(String),
            customer_support_phone_number: T.nilable(String),
            display_name: T.nilable(String),
            entity_type: T.nilable(String),
            help_message: T.nilable(String),
            hosting_region: T.nilable(String),
            logo_url: T.nilable(String),
            official_address: T.nilable(Sentdm::Channels::RcsAddress),
            opt_in_process_description: T.nilable(String),
            opt_in_screenshot_url: T.nilable(String),
            privacy_policy_url: T.nilable(String),
            sample_messages: T.nilable(T::Array[String]),
            start_message: T.nilable(String),
            stop_message: T.nilable(String),
            terms_and_conditions_url: T.nilable(String),
            website_url: T.nilable(String)
          }
        )
      end
      def to_hash
      end
    end
  end
end
