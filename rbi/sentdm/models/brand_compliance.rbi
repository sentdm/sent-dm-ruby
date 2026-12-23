# typed: strong

module Sentdm
  module Models
    class BrandCompliance < Sentdm::Internal::Type::BaseModel
      OrHash = T.type_alias { T.any(Sentdm::BrandCompliance, Sentdm::Internal::AnyHash) }

      # Brand relationship level with TCR
      sig { returns(T.nilable(Sentdm::BrandCompliance::BrandRelationship::TaggedSymbol)) }
      attr_accessor :brand_relationship

      # List of destination countries for messaging
      sig { returns(T.nilable(T::Array[Sentdm::DestinationCountry])) }
      attr_reader :destination_countries

      sig { params(destination_countries: T::Array[Sentdm::DestinationCountry::OrHash]).void }
      attr_writer :destination_countries

      # Whether this is a TCR (Campaign Registry) application
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :is_tcr_application

      sig { params(is_tcr_application: T::Boolean).void }
      attr_writer :is_tcr_application

      # Additional notes about the business or use case
      sig { returns(T.nilable(String)) }
      attr_accessor :notes

      # Phone number prefix for messaging (e.g., "+1")
      sig { returns(T.nilable(String)) }
      attr_accessor :phone_number_prefix

      # Always null. The brand's free-text primary use case is no longer stored: it
      # reached neither TCR nor any decision, and its column is dropped with no
      # backfill, because the values were prose and the typed equivalent is the
      # campaign's MessagingUseCaseUS.
      #
      # Retained so existing v3 clients reading primary_use_case keep deserializing.
      # Unlike the profile sharing flags, which can answer false truthfully, there is no
      # value to report here — the field is present and empty rather than present and
      # wrong.
      sig { returns(T.nilable(String)) }
      attr_accessor :primary_use_case

      # Business vertical/industry category
      sig { returns(T.nilable(Sentdm::BrandCompliance::Vertical::TaggedSymbol)) }
      attr_accessor :vertical

      sig do
        params(
          brand_relationship: T.nilable(Sentdm::BrandCompliance::BrandRelationship::OrSymbol),
          destination_countries: T::Array[Sentdm::DestinationCountry::OrHash],
          is_tcr_application: T::Boolean,
          notes: T.nilable(String),
          phone_number_prefix: T.nilable(String),
          primary_use_case: T.nilable(String),
          vertical: T.nilable(Sentdm::BrandCompliance::Vertical::OrSymbol)
        )
          .returns(T.attached_class)
      end
      def self.new(
        # Brand relationship level with TCR
      brand_relationship: nil,
        # List of destination countries for messaging
      destination_countries: nil,
        # Whether this is a TCR (Campaign Registry) application
      is_tcr_application: nil,
        # Additional notes about the business or use case
      notes: nil,
        # Phone number prefix for messaging (e.g., "+1")
      phone_number_prefix: nil,
        # Always null. The brand's free-text primary use case is no longer stored: it
      # reached neither TCR nor any decision, and its column is dropped with no
      # backfill, because the values were prose and the typed equivalent is the
      # campaign's MessagingUseCaseUS.
      #
      # Retained so existing v3 clients reading primary_use_case keep deserializing.
      # Unlike the profile sharing flags, which can answer false truthfully, there is no
      # value to report here — the field is present and empty rather than present and
      # wrong.
      primary_use_case: nil,
        # Business vertical/industry category
      vertical: nil
      ); end

      sig do
        override
          .returns(
            {
              brand_relationship: T.nilable(Sentdm::BrandCompliance::BrandRelationship::TaggedSymbol),
              destination_countries: T::Array[Sentdm::DestinationCountry],
              is_tcr_application: T::Boolean,
              notes: T.nilable(String),
              phone_number_prefix: T.nilable(String),
              primary_use_case: T.nilable(String),
              vertical: T.nilable(Sentdm::BrandCompliance::Vertical::TaggedSymbol)
            }
          )
      end
      def to_hash; end

      # Brand relationship level with TCR
      module BrandRelationship
        extend Sentdm::Internal::Type::Enum

        TaggedSymbol = T.type_alias { T.all(Symbol, Sentdm::BrandCompliance::BrandRelationship) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        BASIC_ACCOUNT = T.let(:BASIC_ACCOUNT, Sentdm::BrandCompliance::BrandRelationship::TaggedSymbol)
        MEDIUM_ACCOUNT = T.let(:MEDIUM_ACCOUNT, Sentdm::BrandCompliance::BrandRelationship::TaggedSymbol)
        LARGE_ACCOUNT = T.let(:LARGE_ACCOUNT, Sentdm::BrandCompliance::BrandRelationship::TaggedSymbol)
        SMALL_ACCOUNT = T.let(:SMALL_ACCOUNT, Sentdm::BrandCompliance::BrandRelationship::TaggedSymbol)
        KEY_ACCOUNT = T.let(:KEY_ACCOUNT, Sentdm::BrandCompliance::BrandRelationship::TaggedSymbol)

        sig { override.returns(T::Array[Sentdm::BrandCompliance::BrandRelationship::TaggedSymbol]) }
        def self.values; end
      end

      # Business vertical/industry category
      module Vertical
        extend Sentdm::Internal::Type::Enum

        TaggedSymbol = T.type_alias { T.all(Symbol, Sentdm::BrandCompliance::Vertical) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        PROFESSIONAL = T.let(:PROFESSIONAL, Sentdm::BrandCompliance::Vertical::TaggedSymbol)
        REAL_ESTATE = T.let(:REAL_ESTATE, Sentdm::BrandCompliance::Vertical::TaggedSymbol)
        HEALTHCARE = T.let(:HEALTHCARE, Sentdm::BrandCompliance::Vertical::TaggedSymbol)
        HUMAN_RESOURCES = T.let(:HUMAN_RESOURCES, Sentdm::BrandCompliance::Vertical::TaggedSymbol)
        ENERGY = T.let(:ENERGY, Sentdm::BrandCompliance::Vertical::TaggedSymbol)
        ENTERTAINMENT = T.let(:ENTERTAINMENT, Sentdm::BrandCompliance::Vertical::TaggedSymbol)
        RETAIL = T.let(:RETAIL, Sentdm::BrandCompliance::Vertical::TaggedSymbol)
        TRANSPORTATION = T.let(:TRANSPORTATION, Sentdm::BrandCompliance::Vertical::TaggedSymbol)
        AGRICULTURE = T.let(:AGRICULTURE, Sentdm::BrandCompliance::Vertical::TaggedSymbol)
        INSURANCE = T.let(:INSURANCE, Sentdm::BrandCompliance::Vertical::TaggedSymbol)
        POSTAL = T.let(:POSTAL, Sentdm::BrandCompliance::Vertical::TaggedSymbol)
        EDUCATION = T.let(:EDUCATION, Sentdm::BrandCompliance::Vertical::TaggedSymbol)
        HOSPITALITY = T.let(:HOSPITALITY, Sentdm::BrandCompliance::Vertical::TaggedSymbol)
        FINANCIAL = T.let(:FINANCIAL, Sentdm::BrandCompliance::Vertical::TaggedSymbol)
        POLITICAL = T.let(:POLITICAL, Sentdm::BrandCompliance::Vertical::TaggedSymbol)
        GAMBLING = T.let(:GAMBLING, Sentdm::BrandCompliance::Vertical::TaggedSymbol)
        LEGAL = T.let(:LEGAL, Sentdm::BrandCompliance::Vertical::TaggedSymbol)
        CONSTRUCTION = T.let(:CONSTRUCTION, Sentdm::BrandCompliance::Vertical::TaggedSymbol)
        NGO = T.let(:NGO, Sentdm::BrandCompliance::Vertical::TaggedSymbol)
        MANUFACTURING = T.let(:MANUFACTURING, Sentdm::BrandCompliance::Vertical::TaggedSymbol)
        GOVERNMENT = T.let(:GOVERNMENT, Sentdm::BrandCompliance::Vertical::TaggedSymbol)
        TECHNOLOGY = T.let(:TECHNOLOGY, Sentdm::BrandCompliance::Vertical::TaggedSymbol)
        COMMUNICATION = T.let(:COMMUNICATION, Sentdm::BrandCompliance::Vertical::TaggedSymbol)

        sig { override.returns(T::Array[Sentdm::BrandCompliance::Vertical::TaggedSymbol]) }
        def self.values; end
      end
    end
  end
end
