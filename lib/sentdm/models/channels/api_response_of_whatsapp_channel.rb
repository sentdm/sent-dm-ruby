# frozen_string_literal: true

module Sentdm
  module Models
    module Channels
      # @see Sentdm::Resources::Channels::Whatsapp#create
      class APIResponseOfWhatsappChannel < Sentdm::Internal::Type::BaseModel
        # @!attribute data
        #   The response data (null if error)
        #
        #   @return [Sentdm::Models::Channels::WhatsappChannel, Object, nil]
        optional :data, union: -> { Sentdm::Channels::APIResponseOfWhatsappChannel::Data }, nil?: true

        # @!attribute error
        #   Error details. Omitted on success.
        #
        #   @return [Sentdm::Models::ErrorDetail, Object, nil]
        optional :error, union: -> { Sentdm::Channels::APIResponseOfWhatsappChannel::Error }, nil?: true

        # @!attribute meta
        #   Request and response metadata
        #
        #   @return [Sentdm::Models::APIMeta, nil]
        optional :meta, -> { Sentdm::APIMeta }

        # @!attribute success
        #   Indicates whether the request was successful
        #
        #   @return [Boolean, nil]
        optional :success, Sentdm::Internal::Type::Boolean

        # @!method initialize(data: nil, error: nil, meta: nil, success: nil)
        #   Standard API response envelope for all v3 endpoints
        #
        #   @param data [Sentdm::Models::Channels::WhatsappChannel, Object, nil] The response data (null if error)
        #
        #   @param error [Sentdm::Models::ErrorDetail, Object, nil] Error details. Omitted on success.
        #
        #   @param meta [Sentdm::Models::APIMeta] Request and response metadata
        #
        #   @param success [Boolean] Indicates whether the request was successful

        # The response data (null if error)
        #
        # @see Sentdm::Models::Channels::APIResponseOfWhatsappChannel#data
        module Data
          extend Sentdm::Internal::Type::Union

          # Local WhatsApp status. An active row is ACTIVE. Otherwise, a missing account or
          #             phone number ID means ACTION_NEEDED, and having both means PROVISIONING.
          variant -> { Sentdm::Channels::WhatsappChannel }

          variant Sentdm::Internal::Type::Unknown

          # @!method self.variants
          #   @return [Array(Sentdm::Models::Channels::WhatsappChannel, Object)]
        end

        # Error details. Omitted on success.
        #
        # @see Sentdm::Models::Channels::APIResponseOfWhatsappChannel#error
        module Error
          extend Sentdm::Internal::Type::Union

          # Error information
          variant -> { Sentdm::ErrorDetail }

          variant Sentdm::Internal::Type::Unknown

          # @!method self.variants
          #   @return [Array(Sentdm::Models::ErrorDetail, Object)]
        end
      end
    end

    APIResponseOfWhatsappChannel = Channels::APIResponseOfWhatsappChannel
  end
end
