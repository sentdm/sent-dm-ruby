# frozen_string_literal: true

module Sentdm
  module Models
    module Voice
      module Calls
        class CallParticipantTarget < Sentdm::Internal::Type::BaseModel
          # @!attribute kind
          #   user for one of your app users, number for a phone number
          #
          #   @return [String, nil]
          optional :kind, String

          # @!attribute value
          #   For user, an identity matching ^[A-Za-z0-9_-]{1,200}$. For number, an E.164
          #   phone number.
          #
          #   @return [String, nil]
          optional :value, String

          # @!method initialize(kind: nil, value: nil)
          #   Some parameter documentations has been truncated, see
          #   {Sentdm::Models::Voice::Calls::CallParticipantTarget} for more details.
          #
          #   A participant to add to a call
          #
          #   @param kind [String] user for one of your app users, number for a phone number
          #
          #   @param value [String] For user, an identity matching ^[A-Za-z0-9_-]{1,200}$. For number, an E.164 phon
        end
      end

      CallParticipantTarget = Calls::CallParticipantTarget
    end
  end
end
