# frozen_string_literal: true

module Sentdm
  module Models
    class WebhookSenderProfileConfig < Sentdm::Internal::Type::BaseModel
      # @!attribute event_filters
      #   Keys must be recognized customer event parents. Values are subtype lists.
      #
      #   @return [Hash{Symbol=>Array<String>}, nil]
      optional :event_filters,
               Sentdm::Internal::Type::HashOf[Sentdm::Internal::Type::ArrayOf[String]],
               nil?: true

      # @!attribute event_types
      #
      #   @return [Array<String>, nil]
      optional :event_types, Sentdm::Internal::Type::ArrayOf[String]

      # @!method initialize(event_filters: nil, event_types: nil)
      #   Request-only, accepted and ignored: the selection sender profile copies of a
      #   webhook once received.
      #
      #   @param event_filters [Hash{Symbol=>Array<String>}, nil] Keys must be recognized customer event parents. Values are subtype lists.
      #
      #   @param event_types [Array<String>]
    end
  end
end
