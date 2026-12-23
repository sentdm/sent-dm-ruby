# typed: strong

module Sentdm
  module Models
    module Voice
      CallParticipantTarget = Calls::CallParticipantTarget

      module Calls
        # A participant to add to a call
        module CallParticipantTarget
          extend Sentdm::Internal::Type::Union

          Variants =
            T.type_alias do
              T.any(
                Sentdm::Voice::Calls::CallParticipantTarget::UnionMember0,
                Sentdm::Voice::Calls::CallParticipantTarget::UnionMember1
              )
            end

          class UnionMember0 < Sentdm::Internal::Type::BaseModel
            OrHash =
              T.type_alias { T.any(Sentdm::Voice::Calls::CallParticipantTarget::UnionMember0, Sentdm::Internal::AnyHash) }

            sig { returns(T.nilable(Sentdm::Voice::Calls::CallParticipantTarget::UnionMember0::Kind::OrSymbol)) }
            attr_reader :kind

            sig { params(kind: Sentdm::Voice::Calls::CallParticipantTarget::UnionMember0::Kind::OrSymbol).void }
            attr_writer :kind

            # For user, an identity matching ^[A-Za-z0-9_-]{1,200}$. For number, an E.164
            # phone number.
            sig { returns(T.nilable(String)) }
            attr_reader :value

            sig { params(value: String).void }
            attr_writer :value

            sig do
              params(kind: Sentdm::Voice::Calls::CallParticipantTarget::UnionMember0::Kind::OrSymbol, value: String)
                .returns(T.attached_class)
            end
            def self.new(
              kind: nil,
              # For user, an identity matching ^[A-Za-z0-9_-]{1,200}$. For number, an E.164
            # phone number.
            value: nil
            ); end

            sig do
              override
                .returns({kind: Sentdm::Voice::Calls::CallParticipantTarget::UnionMember0::Kind::OrSymbol, value: String})
            end
            def to_hash; end

            module Kind
              extend Sentdm::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias { T.all(Symbol, Sentdm::Voice::Calls::CallParticipantTarget::UnionMember0::Kind) }
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              NUMBER = T.let(:number, Sentdm::Voice::Calls::CallParticipantTarget::UnionMember0::Kind::TaggedSymbol)

              sig { override.returns(T::Array[Sentdm::Voice::Calls::CallParticipantTarget::UnionMember0::Kind::TaggedSymbol]) }
              def self.values; end
            end
          end

          class UnionMember1 < Sentdm::Internal::Type::BaseModel
            OrHash =
              T.type_alias { T.any(Sentdm::Voice::Calls::CallParticipantTarget::UnionMember1, Sentdm::Internal::AnyHash) }

            # user for one of your app users, number for a phone number
            sig { returns(T.nilable(Sentdm::Voice::Calls::CallParticipantTarget::UnionMember1::Kind::OrSymbol)) }
            attr_reader :kind

            sig { params(kind: Sentdm::Voice::Calls::CallParticipantTarget::UnionMember1::Kind::OrSymbol).void }
            attr_writer :kind

            sig { returns(T.nilable(String)) }
            attr_reader :value

            sig { params(value: String).void }
            attr_writer :value

            sig do
              params(kind: Sentdm::Voice::Calls::CallParticipantTarget::UnionMember1::Kind::OrSymbol, value: String)
                .returns(T.attached_class)
            end
            def self.new(
              # user for one of your app users, number for a phone number
            kind: nil,
              value: nil
            ); end

            sig do
              override
                .returns({kind: Sentdm::Voice::Calls::CallParticipantTarget::UnionMember1::Kind::OrSymbol, value: String})
            end
            def to_hash; end

            # user for one of your app users, number for a phone number
            module Kind
              extend Sentdm::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias { T.all(Symbol, Sentdm::Voice::Calls::CallParticipantTarget::UnionMember1::Kind) }
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              USER = T.let(:user, Sentdm::Voice::Calls::CallParticipantTarget::UnionMember1::Kind::TaggedSymbol)
              NUMBER = T.let(:number, Sentdm::Voice::Calls::CallParticipantTarget::UnionMember1::Kind::TaggedSymbol)

              sig { override.returns(T::Array[Sentdm::Voice::Calls::CallParticipantTarget::UnionMember1::Kind::TaggedSymbol]) }
              def self.values; end
            end
          end

          sig { override.returns(T::Array[Sentdm::Voice::Calls::CallParticipantTarget::Variants]) }
          def self.variants; end
        end
      end
    end
  end
end
