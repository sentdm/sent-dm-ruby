# frozen_string_literal: true

module Sentdm
  module Models
    module Voice
      module Calls
        # @see Sentdm::Resources::Voice::Calls::Participants#list
        class APIResponseOfListOfCallParticipant < Sentdm::Internal::Type::BaseModel
          # @!attribute data
          #   The response data (null if error)
          #
          #   @return [Array<Sentdm::Models::Voice::Calls::CallParticipant>, nil]
          optional :data, -> { Sentdm::Internal::Type::ArrayOf[Sentdm::Voice::Calls::CallParticipant] }, nil?: true

          # @!attribute error
          #   Error details. Omitted on success.
          #
          #   @return [Sentdm::Models::ErrorDetail, Object, nil]
          optional :error, union: -> { Sentdm::Voice::Calls::APIResponseOfListOfCallParticipant::Error }, nil?: true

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
          #   @param data [Array<Sentdm::Models::Voice::Calls::CallParticipant>, nil] The response data (null if error)
          #
          #   @param error [Sentdm::Models::ErrorDetail, Object, nil] Error details. Omitted on success.
          #
          #   @param meta [Sentdm::Models::APIMeta] Request and response metadata
          #
          #   @param success [Boolean] Indicates whether the request was successful

          # Error details. Omitted on success.
          #
          # @see Sentdm::Models::Voice::Calls::APIResponseOfListOfCallParticipant#error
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
    end
  end
end
