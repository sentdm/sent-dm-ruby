# frozen_string_literal: true

module Sentdm
  module Models
    class BrandCompliance < Sentdm::Internal::Type::BaseModel
      # @!attribute brand_relationship
      #   Brand relationship level with TCR
      #
      #   @return [Symbol, Sentdm::Models::BrandCompliance::BrandRelationship, nil]
      optional :brand_relationship, enum: -> { Sentdm::BrandCompliance::BrandRelationship }, nil?: true

      # @!attribute destination_countries
      #   List of destination countries for messaging
      #
      #   @return [Array<Sentdm::Models::DestinationCountry>, nil]
      optional :destination_countries, -> { Sentdm::Internal::Type::ArrayOf[Sentdm::DestinationCountry] }

      # @!attribute is_tcr_application
      #   Whether this is a TCR (Campaign Registry) application
      #
      #   @return [Boolean, nil]
      optional :is_tcr_application, Sentdm::Internal::Type::Boolean

      # @!attribute notes
      #   Additional notes about the business or use case
      #
      #   @return [String, nil]
      optional :notes, String, nil?: true

      # @!attribute phone_number_prefix
      #   Phone number prefix for messaging (e.g., "+1")
      #
      #   @return [String, nil]
      optional :phone_number_prefix, String, nil?: true

      # @!attribute primary_use_case
      #   @deprecated
      #
      #   Always null. The brand's free-text primary use case is no longer stored: it
      #   reached neither TCR nor any decision, and its column is dropped with no
      #   backfill, because the values were prose and the typed equivalent is the
      #   campaign's MessagingUseCaseUS.
      #
      #   Retained so existing v3 clients reading primary_use_case keep deserializing.
      #   Unlike the profile sharing flags, which can answer false truthfully, there is no
      #   value to report here — the field is present and empty rather than present and
      #   wrong.
      #
      #   @return [String, nil]
      optional :primary_use_case, String, nil?: true

      # @!attribute vertical
      #   Business vertical/industry category
      #
      #   @return [Symbol, Sentdm::Models::BrandCompliance::Vertical, nil]
      optional :vertical, enum: -> { Sentdm::BrandCompliance::Vertical }, nil?: true

      # @!method initialize(brand_relationship: nil, destination_countries: nil, is_tcr_application: nil, notes: nil, phone_number_prefix: nil, primary_use_case: nil, vertical: nil)
      #   Some parameter documentations has been truncated, see
      #   {Sentdm::Models::BrandCompliance} for more details.
      #
      #   @param brand_relationship [Symbol, Sentdm::Models::BrandCompliance::BrandRelationship, nil] Brand relationship level with TCR
      #
      #   @param destination_countries [Array<Sentdm::Models::DestinationCountry>] List of destination countries for messaging
      #
      #   @param is_tcr_application [Boolean] Whether this is a TCR (Campaign Registry) application
      #
      #   @param notes [String, nil] Additional notes about the business or use case
      #
      #   @param phone_number_prefix [String, nil] Phone number prefix for messaging (e.g., "+1")
      #
      #   @param primary_use_case [String, nil] Always null. The brand's free-text primary use case is no longer stored: it reac
      #
      #   @param vertical [Symbol, Sentdm::Models::BrandCompliance::Vertical, nil] Business vertical/industry category

      # Brand relationship level with TCR
      #
      # @see Sentdm::Models::BrandCompliance#brand_relationship
      module BrandRelationship
        extend Sentdm::Internal::Type::Enum

        BASIC_ACCOUNT = :BASIC_ACCOUNT
        MEDIUM_ACCOUNT = :MEDIUM_ACCOUNT
        LARGE_ACCOUNT = :LARGE_ACCOUNT
        SMALL_ACCOUNT = :SMALL_ACCOUNT
        KEY_ACCOUNT = :KEY_ACCOUNT

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # Business vertical/industry category
      #
      # @see Sentdm::Models::BrandCompliance#vertical
      module Vertical
        extend Sentdm::Internal::Type::Enum

        PROFESSIONAL = :PROFESSIONAL
        REAL_ESTATE = :REAL_ESTATE
        HEALTHCARE = :HEALTHCARE
        HUMAN_RESOURCES = :HUMAN_RESOURCES
        ENERGY = :ENERGY
        ENTERTAINMENT = :ENTERTAINMENT
        RETAIL = :RETAIL
        TRANSPORTATION = :TRANSPORTATION
        AGRICULTURE = :AGRICULTURE
        INSURANCE = :INSURANCE
        POSTAL = :POSTAL
        EDUCATION = :EDUCATION
        HOSPITALITY = :HOSPITALITY
        FINANCIAL = :FINANCIAL
        POLITICAL = :POLITICAL
        GAMBLING = :GAMBLING
        LEGAL = :LEGAL
        CONSTRUCTION = :CONSTRUCTION
        NGO = :NGO
        MANUFACTURING = :MANUFACTURING
        GOVERNMENT = :GOVERNMENT
        TECHNOLOGY = :TECHNOLOGY
        COMMUNICATION = :COMMUNICATION

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
