# frozen_string_literal: true

module Sentdm
  module Models
    class ChannelScore < Sentdm::Internal::Type::BaseModel
      # @!attribute channel
      #
      #   @return [String, nil]
      optional :channel, String

      # @!attribute fail_score
      #   Percentage ending in FAILED. Excludes FILTERED, BLOCKED, SCHEDULED and CANCELLED
      #   from the denominator.
      #
      #   @return [Integer, nil]
      optional :fail_score, Integer

      # @!attribute success_score
      #   Percentage reaching SENT/DELIVERED/READ outbound or RECEIVED inbound. Excludes
      #   FILTERED, BLOCKED, SCHEDULED and CANCELLED from the denominator.
      #
      #   @return [Integer, nil]
      optional :success_score, Integer

      # @!method initialize(channel: nil, fail_score: nil, success_score: nil)
      #   Some parameter documentations has been truncated, see
      #   {Sentdm::Models::ChannelScore} for more details.
      #
      #   @param channel [String]
      #
      #   @param fail_score [Integer] Percentage ending in FAILED. Excludes FILTERED, BLOCKED, SCHEDULED and CANCELLED
      #
      #   @param success_score [Integer] Percentage reaching SENT/DELIVERED/READ outbound or RECEIVED inbound. Excludes F
    end
  end
end
