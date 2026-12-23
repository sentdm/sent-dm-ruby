# frozen_string_literal: true

module Sentdm
  module Models
    module Voice
      module Calls
        # A participant to add to a call
        module CallParticipantTarget
          extend Sentdm::Internal::Type::Union

          variant -> { Sentdm::Voice::Calls::CallParticipantTarget::UnionMember0 }

          variant -> { Sentdm::Voice::Calls::CallParticipantTarget::UnionMember1 }

          class UnionMember0 < Sentdm::Internal::Type::BaseModel
            # @!attribute kind
            #
            #   @return [Symbol, Sentdm::Models::Voice::Calls::CallParticipantTarget::UnionMember0::Kind, nil]
            optional :kind, enum: -> { Sentdm::Voice::Calls::CallParticipantTarget::UnionMember0::Kind }

            # @!attribute value
            #   For user, an identity matching ^[A-Za-z0-9_-]{1,200}$. For number, an E.164
            #   phone number.
            #
            #   @return [String, nil]
            optional :value, String

            # @!method initialize(kind: nil, value: nil)
            #   Some parameter documentations has been truncated, see
            #   {Sentdm::Models::Voice::Calls::CallParticipantTarget::UnionMember0} for more
            #   details.
            #
            #   @param kind [Symbol, Sentdm::Models::Voice::Calls::CallParticipantTarget::UnionMember0::Kind]
            #
            #   @param value [String] For user, an identity matching ^[A-Za-z0-9_-]{1,200}$. For number, an E.164 phon

            # @see Sentdm::Models::Voice::Calls::CallParticipantTarget::UnionMember0#kind
            module Kind
              extend Sentdm::Internal::Type::Enum

              NUMBER = :number

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          class UnionMember1 < Sentdm::Internal::Type::BaseModel
            # @!attribute kind
            #   user for one of your app users, number for a phone number
            #
            #   @return [Symbol, Sentdm::Models::Voice::Calls::CallParticipantTarget::UnionMember1::Kind, nil]
            optional :kind, enum: -> { Sentdm::Voice::Calls::CallParticipantTarget::UnionMember1::Kind }

            # @!attribute value
            #
            #   @return [String, nil]
            optional :value, String

            # @!method initialize(kind: nil, value: nil)
            #   @param kind [Symbol, Sentdm::Models::Voice::Calls::CallParticipantTarget::UnionMember1::Kind] user for one of your app users, number for a phone number
            #
            #   @param value [String]

            # user for one of your app users, number for a phone number
            #
            # @see Sentdm::Models::Voice::Calls::CallParticipantTarget::UnionMember1#kind
            module Kind
              extend Sentdm::Internal::Type::Enum

              USER = :user
              NUMBER = :number

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # @!method self.variants
          #   @return [Array(Sentdm::Models::Voice::Calls::CallParticipantTarget::UnionMember0, Sentdm::Models::Voice::Calls::CallParticipantTarget::UnionMember1)]
        end
      end

      CallParticipantTarget = Calls::CallParticipantTarget
    end
  end
end
