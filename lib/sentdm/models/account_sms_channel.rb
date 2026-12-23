# frozen_string_literal: true

module Sentdm
  module Models
    class AccountSMSChannel < Sentdm::Internal::Type::BaseModel
      # @!attribute configured
      #   Whether SMS is configured for this account
      #
      #   @return [Boolean, nil]
      optional :configured, Sentdm::Internal::Type::Boolean

      # @!attribute phone_number
      #   Configured SMS number, short code or alphanumeric sender ID. Omitted when unset.
      #
      #   @return [String, nil]
      optional :phone_number, String, nil?: true

      # @!method initialize(configured: nil, phone_number: nil)
      #   Some parameter documentations has been truncated, see
      #   {Sentdm::Models::AccountSMSChannel} for more details.
      #
      #   SMS channel configuration. When configured, includes the sending phone number.
      #
      #   @param configured [Boolean] Whether SMS is configured for this account
      #
      #   @param phone_number [String, nil] Configured SMS number, short code or alphanumeric sender ID. Omitted when unset.
    end
  end
end
