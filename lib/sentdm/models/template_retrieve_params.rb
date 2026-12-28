# frozen_string_literal: true

module Sentdm
  module Models
    # @see Sentdm::Resources::Templates#retrieve
    class TemplateRetrieveParams < Sentdm::Internal::Type::BaseModel
      extend Sentdm::Internal::Type::RequestParameters::Converter
      include Sentdm::Internal::Type::RequestParameters

      # @!attribute id
      #
      #   @return [String]
      required :id, String

      # @!attribute version
      #   The one version to return in versions, a number from 1. Without it, the latest
      #   version and each older one a channel still needs. A legacy template has version
      #   1 only.
      #
      #   @return [Integer, nil]
      optional :version, Integer, nil?: true

      # @!attribute x_profile_id
      #
      #   @return [String, nil]
      optional :x_profile_id, String

      # @!method initialize(id:, version: nil, x_profile_id: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Sentdm::Models::TemplateRetrieveParams} for more details.
      #
      #   @param id [String]
      #
      #   @param version [Integer, nil] The one version to return in versions, a number from 1. Without it, the latest v
      #
      #   @param x_profile_id [String]
      #
      #   @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}]
    end
  end
end
