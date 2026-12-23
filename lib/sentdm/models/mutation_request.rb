# frozen_string_literal: true

module Sentdm
  module Models
    class MutationRequest < Sentdm::Internal::Type::BaseModel
      # @!attribute sandbox
      #   Set to true to simulate this change. Validation can read live data. Rate limits
      #   and replay handling still apply.
      #
      #   @return [Boolean, nil]
      optional :sandbox, Sentdm::Internal::Type::Boolean

      # @!method initialize(sandbox: nil)
      #   Some parameter documentations has been truncated, see
      #   {Sentdm::Models::MutationRequest} for more details.
      #
      #   Base request for mutations that support sandbox mode, including DELETE.
      #
      #   @param sandbox [Boolean] Set to true to simulate this change. Validation can read live data. Rate limits
    end
  end
end
