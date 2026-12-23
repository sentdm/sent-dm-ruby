# frozen_string_literal: true

module Sentdm
  module Models
    module Channels
      class RcsAddress < Sentdm::Internal::Type::BaseModel
        # @!attribute city
        #
        #   @return [String]
        required :city, String

        # @!attribute country
        #
        #   @return [String]
        required :country, String

        # @!attribute postal_code
        #
        #   @return [String]
        required :postal_code, String

        # @!attribute state
        #
        #   @return [String]
        required :state, String

        # @!attribute street
        #
        #   @return [String]
        required :street, String

        # @!method initialize(city:, country:, postal_code:, state:, street:)
        #   The registered address of the company behind the agent.
        #
        #   @param city [String]
        #   @param country [String]
        #   @param postal_code [String]
        #   @param state [String]
        #   @param street [String]
      end
    end
  end
end
