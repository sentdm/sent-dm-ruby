# frozen_string_literal: true

module Sentdm
  module Models
    class ProfileCompletionAccepted < Sentdm::Internal::Type::BaseModel
      # @!attribute message
      #   Human-readable message describing the accepted state.
      #
      #   @return [String, nil]
      optional :message, String

      # @!method initialize(message: nil)
      #   Response acknowledging that profile completion has been accepted and started in
      #   the background. Live setup attempts to report its outcome to the supplied
      #   webhook URL. Sandbox sends no callback.
      #
      #   @param message [String] Human-readable message describing the accepted state.
    end
  end
end
