# typed: strong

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

      Variants =
        T.type_alias { T.any(Sentdm::SenderProfileRcs::UnionMember0, Sentdm::SenderProfileRcs::UnionMember1) }

      class UnionMember0 < Sentdm::Internal::Type::BaseModel
        OrHash = T.type_alias { T.any(Sentdm::SenderProfileRcs::UnionMember0, Sentdm::Internal::AnyHash) }

        sig { returns(T.nilable(Sentdm::SenderProfileRcs::UnionMember0::AgentUseCase::OrSymbol)) }
        attr_reader :agent_use_case

        sig { params(agent_use_case: Sentdm::SenderProfileRcs::UnionMember0::AgentUseCase::OrSymbol).void }
        attr_writer :agent_use_case

        sig { returns(T.nilable(String)) }
        attr_reader :banner_url

        sig { params(banner_url: String).void }
        attr_writer :banner_url

        sig { returns(T.nilable(Sentdm::SenderProfileRcs::UnionMember0::BillingCategory::OrSymbol)) }
        attr_accessor :billing_category

        sig { returns(T.nilable(String)) }
        attr_reader :brand_color

        sig { params(brand_color: String).void }
        attr_writer :brand_color

        sig { returns(T.nilable(String)) }
        attr_reader :brand_email

        sig { params(brand_email: String).void }
        attr_writer :brand_email

        sig { returns(T.nilable(String)) }
        attr_reader :brand_name

        sig { params(brand_name: String).void }
        attr_writer :brand_name

        sig { returns(T.nilable(String)) }
        attr_reader :brand_phone_number

        sig { params(brand_phone_number: String).void }
        attr_writer :brand_phone_number

        sig { returns(T.nilable(String)) }
        attr_reader :brief_company_description

        sig { params(brief_company_description: String).void }
        attr_writer :brief_company_description

        sig { returns(T.nilable(String)) }
        attr_reader :company_ein

        sig { params(company_ein: String).void }
        attr_writer :company_ein

        sig { returns(T.nilable(String)) }
        attr_reader :contact_name_and_title

        sig { params(contact_name_and_title: String).void }
        attr_writer :contact_name_and_title

        sig { returns(T.nilable(String)) }
        attr_reader :customer_support_email

        sig { params(customer_support_email: String).void }
        attr_writer :customer_support_email

        sig { returns(T.nilable(String)) }
        attr_reader :customer_support_phone_number

        sig { params(customer_support_phone_number: String).void }
        attr_writer :customer_support_phone_number

        sig { returns(T.nilable(String)) }
        attr_reader :description

        sig { params(description: String).void }
        attr_writer :description

        sig { returns(T.nilable(String)) }
        attr_reader :display_name

        sig { params(display_name: String).void }
        attr_writer :display_name

        sig { returns(T.nilable(String)) }
        attr_reader :entity_type

        sig { params(entity_type: String).void }
        attr_writer :entity_type

        sig { returns(T.nilable(String)) }
        attr_reader :help_message

        sig { params(help_message: String).void }
        attr_writer :help_message

        sig { returns(T.nilable(Sentdm::SenderProfileRcs::UnionMember0::HostingRegion::OrSymbol)) }
        attr_accessor :hosting_region

        sig { returns(T.nilable(String)) }
        attr_reader :logo_url

        sig { params(logo_url: String).void }
        attr_writer :logo_url

        # The registered address of the company behind the agent.
        sig { returns(T.nilable(Sentdm::Channels::RcsAddress)) }
        attr_reader :official_address

        sig { params(official_address: Sentdm::Channels::RcsAddress::OrHash).void }
        attr_writer :official_address

        sig { returns(T.nilable(String)) }
        attr_reader :opt_in_process_description

        sig { params(opt_in_process_description: String).void }
        attr_writer :opt_in_process_description

        # Optional — uploaded separately and its URL may not be known at submission time.
        sig { returns(T.nilable(String)) }
        attr_accessor :opt_in_screenshot_url

        sig { returns(T.nilable(String)) }
        attr_reader :privacy_policy_url

        sig { params(privacy_policy_url: String).void }
        attr_writer :privacy_policy_url

        sig { returns(T.nilable(T::Array[String])) }
        attr_reader :sample_messages

        sig { params(sample_messages: T::Array[String]).void }
        attr_writer :sample_messages

        sig { returns(T.nilable(String)) }
        attr_reader :start_message

        sig { params(start_message: String).void }
        attr_writer :start_message

        sig { returns(T.nilable(String)) }
        attr_reader :stop_message

        sig { params(stop_message: String).void }
        attr_writer :stop_message

        sig { returns(T.nilable(String)) }
        attr_reader :terms_and_conditions_url

        sig { params(terms_and_conditions_url: String).void }
        attr_writer :terms_and_conditions_url

        sig { returns(T.nilable(String)) }
        attr_reader :website_url

        sig { params(website_url: String).void }
        attr_writer :website_url

        sig do
          params(
            agent_use_case: Sentdm::SenderProfileRcs::UnionMember0::AgentUseCase::OrSymbol,
            banner_url: String,
            billing_category: T.nilable(Sentdm::SenderProfileRcs::UnionMember0::BillingCategory::OrSymbol),
            brand_color: String,
            brand_email: String,
            brand_name: String,
            brand_phone_number: String,
            brief_company_description: String,
            company_ein: String,
            contact_name_and_title: String,
            customer_support_email: String,
            customer_support_phone_number: String,
            description: String,
            display_name: String,
            entity_type: String,
            help_message: String,
            hosting_region: T.nilable(Sentdm::SenderProfileRcs::UnionMember0::HostingRegion::OrSymbol),
            logo_url: String,
            official_address: Sentdm::Channels::RcsAddress::OrHash,
            opt_in_process_description: String,
            opt_in_screenshot_url: T.nilable(String),
            privacy_policy_url: String,
            sample_messages: T::Array[String],
            start_message: String,
            stop_message: String,
            terms_and_conditions_url: String,
            website_url: String
          )
            .returns(T.attached_class)
        end
        def self.new(
          agent_use_case: nil,
          banner_url: nil,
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
          description: nil,
          display_name: nil,
          entity_type: nil,
          help_message: nil,
          hosting_region: nil,
          logo_url: nil,
          # The registered address of the company behind the agent.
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
        ); end

        sig do
          override
            .returns(
              {
                agent_use_case: Sentdm::SenderProfileRcs::UnionMember0::AgentUseCase::OrSymbol,
                banner_url: String,
                billing_category: T.nilable(Sentdm::SenderProfileRcs::UnionMember0::BillingCategory::OrSymbol),
                brand_color: String,
                brand_email: String,
                brand_name: String,
                brand_phone_number: String,
                brief_company_description: String,
                company_ein: String,
                contact_name_and_title: String,
                customer_support_email: String,
                customer_support_phone_number: String,
                description: String,
                display_name: String,
                entity_type: String,
                help_message: String,
                hosting_region: T.nilable(Sentdm::SenderProfileRcs::UnionMember0::HostingRegion::OrSymbol),
                logo_url: String,
                official_address: Sentdm::Channels::RcsAddress,
                opt_in_process_description: String,
                opt_in_screenshot_url: T.nilable(String),
                privacy_policy_url: String,
                sample_messages: T::Array[String],
                start_message: String,
                stop_message: String,
                terms_and_conditions_url: String,
                website_url: String
              }
            )
        end
        def to_hash; end

        module AgentUseCase
          extend Sentdm::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, Sentdm::SenderProfileRcs::UnionMember0::AgentUseCase) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          VERIFICATION = T.let(:VERIFICATION, Sentdm::SenderProfileRcs::UnionMember0::AgentUseCase::TaggedSymbol)
          NOTIFICATIONS = T.let(:NOTIFICATIONS, Sentdm::SenderProfileRcs::UnionMember0::AgentUseCase::TaggedSymbol)
          MARKETING = T.let(:MARKETING, Sentdm::SenderProfileRcs::UnionMember0::AgentUseCase::TaggedSymbol)
          MULTI_USE = T.let(:MULTI_USE, Sentdm::SenderProfileRcs::UnionMember0::AgentUseCase::TaggedSymbol)

          sig { override.returns(T::Array[Sentdm::SenderProfileRcs::UnionMember0::AgentUseCase::TaggedSymbol]) }
          def self.values; end
        end

        module BillingCategory
          extend Sentdm::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, Sentdm::SenderProfileRcs::UnionMember0::BillingCategory) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          CONVERSATIONAL =
            T.let(:CONVERSATIONAL, Sentdm::SenderProfileRcs::UnionMember0::BillingCategory::TaggedSymbol)
          SINGLE_MESSAGE =
            T.let(:SINGLE_MESSAGE, Sentdm::SenderProfileRcs::UnionMember0::BillingCategory::TaggedSymbol)
          BASIC_MESSAGE =
            T.let(:BASIC_MESSAGE, Sentdm::SenderProfileRcs::UnionMember0::BillingCategory::TaggedSymbol)

          sig { override.returns(T::Array[Sentdm::SenderProfileRcs::UnionMember0::BillingCategory::TaggedSymbol]) }
          def self.values; end
        end

        module HostingRegion
          extend Sentdm::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, Sentdm::SenderProfileRcs::UnionMember0::HostingRegion) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          US = T.let(:us, Sentdm::SenderProfileRcs::UnionMember0::HostingRegion::TaggedSymbol)
          EU = T.let(:eu, Sentdm::SenderProfileRcs::UnionMember0::HostingRegion::TaggedSymbol)

          sig { override.returns(T::Array[Sentdm::SenderProfileRcs::UnionMember0::HostingRegion::TaggedSymbol]) }
          def self.values; end
        end
      end

      class UnionMember1 < Sentdm::Internal::Type::BaseModel
        OrHash = T.type_alias { T.any(Sentdm::SenderProfileRcs::UnionMember1, Sentdm::Internal::AnyHash) }

        sig { returns(Sentdm::SenderProfileRcs::UnionMember1::AgentUseCase::OrSymbol) }
        attr_accessor :agent_use_case

        sig { returns(String) }
        attr_accessor :banner_url

        sig { returns(String) }
        attr_accessor :brand_color

        sig { returns(String) }
        attr_accessor :brand_email

        sig { returns(String) }
        attr_accessor :brand_name

        sig { returns(String) }
        attr_accessor :brand_phone_number

        sig { returns(String) }
        attr_accessor :brief_company_description

        sig { returns(String) }
        attr_accessor :company_ein

        sig { returns(String) }
        attr_accessor :contact_name_and_title

        sig { returns(String) }
        attr_accessor :customer_support_email

        sig { returns(String) }
        attr_accessor :customer_support_phone_number

        sig { returns(String) }
        attr_accessor :description

        sig { returns(String) }
        attr_accessor :display_name

        sig { returns(String) }
        attr_accessor :entity_type

        sig { returns(String) }
        attr_accessor :help_message

        sig { returns(String) }
        attr_accessor :logo_url

        # The registered address of the company behind the agent.
        sig { returns(Sentdm::Channels::RcsAddress) }
        attr_reader :official_address

        sig { params(official_address: Sentdm::Channels::RcsAddress::OrHash).void }
        attr_writer :official_address

        sig { returns(String) }
        attr_accessor :opt_in_process_description

        sig { returns(String) }
        attr_accessor :privacy_policy_url

        sig { returns(T::Array[String]) }
        attr_accessor :sample_messages

        sig { returns(String) }
        attr_accessor :start_message

        sig { returns(String) }
        attr_accessor :stop_message

        sig { returns(String) }
        attr_accessor :terms_and_conditions_url

        sig { returns(String) }
        attr_accessor :website_url

        sig { returns(T.nilable(Sentdm::SenderProfileRcs::UnionMember1::BillingCategory::OrSymbol)) }
        attr_accessor :billing_category

        sig { returns(T.nilable(Sentdm::SenderProfileRcs::UnionMember1::HostingRegion::OrSymbol)) }
        attr_accessor :hosting_region

        # Optional — uploaded separately and its URL may not be known at submission time.
        sig { returns(T.nilable(String)) }
        attr_accessor :opt_in_screenshot_url

        sig do
          params(
            agent_use_case: Sentdm::SenderProfileRcs::UnionMember1::AgentUseCase::OrSymbol,
            banner_url: String,
            brand_color: String,
            brand_email: String,
            brand_name: String,
            brand_phone_number: String,
            brief_company_description: String,
            company_ein: String,
            contact_name_and_title: String,
            customer_support_email: String,
            customer_support_phone_number: String,
            description: String,
            display_name: String,
            entity_type: String,
            help_message: String,
            logo_url: String,
            official_address: Sentdm::Channels::RcsAddress::OrHash,
            opt_in_process_description: String,
            privacy_policy_url: String,
            sample_messages: T::Array[String],
            start_message: String,
            stop_message: String,
            terms_and_conditions_url: String,
            website_url: String,
            billing_category: T.nilable(Sentdm::SenderProfileRcs::UnionMember1::BillingCategory::OrSymbol),
            hosting_region: T.nilable(Sentdm::SenderProfileRcs::UnionMember1::HostingRegion::OrSymbol),
            opt_in_screenshot_url: T.nilable(String)
          )
            .returns(T.attached_class)
        end
        def self.new(
          agent_use_case:,
          banner_url:,
          brand_color:,
          brand_email:,
          brand_name:,
          brand_phone_number:,
          brief_company_description:,
          company_ein:,
          contact_name_and_title:,
          customer_support_email:,
          customer_support_phone_number:,
          description:,
          display_name:,
          entity_type:,
          help_message:,
          logo_url:,
          # The registered address of the company behind the agent.
        official_address:,
          opt_in_process_description:,
          privacy_policy_url:,
          sample_messages:,
          start_message:,
          stop_message:,
          terms_and_conditions_url:,
          website_url:,
          billing_category: nil,
          hosting_region: nil,
          # Optional — uploaded separately and its URL may not be known at submission time.
        opt_in_screenshot_url: nil
        ); end

        sig do
          override
            .returns(
              {
                agent_use_case: Sentdm::SenderProfileRcs::UnionMember1::AgentUseCase::OrSymbol,
                banner_url: String,
                brand_color: String,
                brand_email: String,
                brand_name: String,
                brand_phone_number: String,
                brief_company_description: String,
                company_ein: String,
                contact_name_and_title: String,
                customer_support_email: String,
                customer_support_phone_number: String,
                description: String,
                display_name: String,
                entity_type: String,
                help_message: String,
                logo_url: String,
                official_address: Sentdm::Channels::RcsAddress,
                opt_in_process_description: String,
                privacy_policy_url: String,
                sample_messages: T::Array[String],
                start_message: String,
                stop_message: String,
                terms_and_conditions_url: String,
                website_url: String,
                billing_category: T.nilable(Sentdm::SenderProfileRcs::UnionMember1::BillingCategory::OrSymbol),
                hosting_region: T.nilable(Sentdm::SenderProfileRcs::UnionMember1::HostingRegion::OrSymbol),
                opt_in_screenshot_url: T.nilable(String)
              }
            )
        end
        def to_hash; end

        module AgentUseCase
          extend Sentdm::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, Sentdm::SenderProfileRcs::UnionMember1::AgentUseCase) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          VERIFICATION = T.let(:VERIFICATION, Sentdm::SenderProfileRcs::UnionMember1::AgentUseCase::TaggedSymbol)
          NOTIFICATIONS = T.let(:NOTIFICATIONS, Sentdm::SenderProfileRcs::UnionMember1::AgentUseCase::TaggedSymbol)
          MARKETING = T.let(:MARKETING, Sentdm::SenderProfileRcs::UnionMember1::AgentUseCase::TaggedSymbol)
          MULTI_USE = T.let(:MULTI_USE, Sentdm::SenderProfileRcs::UnionMember1::AgentUseCase::TaggedSymbol)

          sig { override.returns(T::Array[Sentdm::SenderProfileRcs::UnionMember1::AgentUseCase::TaggedSymbol]) }
          def self.values; end
        end

        module BillingCategory
          extend Sentdm::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, Sentdm::SenderProfileRcs::UnionMember1::BillingCategory) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          CONVERSATIONAL =
            T.let(:CONVERSATIONAL, Sentdm::SenderProfileRcs::UnionMember1::BillingCategory::TaggedSymbol)
          SINGLE_MESSAGE =
            T.let(:SINGLE_MESSAGE, Sentdm::SenderProfileRcs::UnionMember1::BillingCategory::TaggedSymbol)
          BASIC_MESSAGE =
            T.let(:BASIC_MESSAGE, Sentdm::SenderProfileRcs::UnionMember1::BillingCategory::TaggedSymbol)

          sig { override.returns(T::Array[Sentdm::SenderProfileRcs::UnionMember1::BillingCategory::TaggedSymbol]) }
          def self.values; end
        end

        module HostingRegion
          extend Sentdm::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, Sentdm::SenderProfileRcs::UnionMember1::HostingRegion) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          US = T.let(:us, Sentdm::SenderProfileRcs::UnionMember1::HostingRegion::TaggedSymbol)
          EU = T.let(:eu, Sentdm::SenderProfileRcs::UnionMember1::HostingRegion::TaggedSymbol)

          sig { override.returns(T::Array[Sentdm::SenderProfileRcs::UnionMember1::HostingRegion::TaggedSymbol]) }
          def self.values; end
        end
      end

      sig { override.returns(T::Array[Sentdm::SenderProfileRcs::Variants]) }
      def self.variants; end
    end
  end
end
