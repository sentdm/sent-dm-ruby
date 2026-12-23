# typed: strong

module Sentdm
  module Models
    module TemplateVariable
      extend Sentdm::Internal::Type::Union

      Variants =
        T.type_alias do
          T.any(
            Sentdm::TemplateVariable::UnionMember0,
            Sentdm::TemplateVariable::UnionMember1,
            Sentdm::TemplateVariable::UnionMember2
          )
        end

      class UnionMember0 < Sentdm::Internal::Type::BaseModel
        OrHash = T.type_alias { T.any(Sentdm::TemplateVariable::UnionMember0, Sentdm::Internal::AnyHash) }

        sig { returns(T.anything) }
        attr_accessor :props

        sig { returns(Sentdm::TemplateVariable::UnionMember0::Type::OrSymbol) }
        attr_accessor :type

        # The variable's index, and the number its {{index:variable}} placeholder refers
        # to.
        #
        # Omitting it is only safe for a section holding a single variable. The field is a
        # non-nullable int, so every variable that leaves it out defaults to 0, and a
        # section with two such variables is refused by the unique-id rule ("variables
        # must have unique IDs"). Number them from 0 in the order they appear.
        sig { returns(T.nilable(Integer)) }
        attr_reader :id

        sig { params(id: Integer).void }
        attr_writer :id

        # The variable's name, and the key callers use for it in a send request's
        # parameters object. Must start with a letter and hold only letters, digits and
        # underscores.
        sig { returns(T.nilable(String)) }
        attr_reader :name

        sig { params(name: String).void }
        attr_writer :name

        sig do
          params(
            props: T.anything,
            type: Sentdm::TemplateVariable::UnionMember0::Type::OrSymbol,
            id: Integer,
            name: String
          )
            .returns(T.attached_class)
        end
        def self.new(
          props:,
          type:,
          # The variable's index, and the number its {{index:variable}} placeholder refers
        # to.
        #
        # Omitting it is only safe for a section holding a single variable. The field is a
        # non-nullable int, so every variable that leaves it out defaults to 0, and a
        # section with two such variables is refused by the unique-id rule ("variables
        # must have unique IDs"). Number them from 0 in the order they appear.
        id: nil,
          # The variable's name, and the key callers use for it in a send request's
        # parameters object. Must start with a letter and hold only letters, digits and
        # underscores.
        name: nil
        ); end

        sig do
          override
            .returns(
              {props: T.anything, type: Sentdm::TemplateVariable::UnionMember0::Type::OrSymbol, id: Integer, name: String}
            )
        end
        def to_hash; end

        module Type
          extend Sentdm::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, Sentdm::TemplateVariable::UnionMember0::Type) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          VARIABLE = T.let(:variable, Sentdm::TemplateVariable::UnionMember0::Type::TaggedSymbol)

          sig { override.returns(T::Array[Sentdm::TemplateVariable::UnionMember0::Type::TaggedSymbol]) }
          def self.values; end
        end
      end

      class UnionMember1 < Sentdm::Internal::Type::BaseModel
        OrHash = T.type_alias { T.any(Sentdm::TemplateVariable::UnionMember1, Sentdm::Internal::AnyHash) }

        sig { returns(T.anything) }
        attr_accessor :props

        sig { returns(Sentdm::TemplateVariable::UnionMember1::Type::OrSymbol) }
        attr_accessor :type

        # The variable's index, and the number its {{index:variable}} placeholder refers
        # to.
        #
        # Omitting it is only safe for a section holding a single variable. The field is a
        # non-nullable int, so every variable that leaves it out defaults to 0, and a
        # section with two such variables is refused by the unique-id rule ("variables
        # must have unique IDs"). Number them from 0 in the order they appear.
        sig { returns(T.nilable(Integer)) }
        attr_reader :id

        sig { params(id: Integer).void }
        attr_writer :id

        # The variable's name, and the key callers use for it in a send request's
        # parameters object. Must start with a letter and hold only letters, digits and
        # underscores.
        sig { returns(T.nilable(String)) }
        attr_reader :name

        sig { params(name: String).void }
        attr_writer :name

        sig do
          params(
            props: T.anything,
            type: Sentdm::TemplateVariable::UnionMember1::Type::OrSymbol,
            id: Integer,
            name: String
          )
            .returns(T.attached_class)
        end
        def self.new(
          props:,
          type:,
          # The variable's index, and the number its {{index:variable}} placeholder refers
        # to.
        #
        # Omitting it is only safe for a section holding a single variable. The field is a
        # non-nullable int, so every variable that leaves it out defaults to 0, and a
        # section with two such variables is refused by the unique-id rule ("variables
        # must have unique IDs"). Number them from 0 in the order they appear.
        id: nil,
          # The variable's name, and the key callers use for it in a send request's
        # parameters object. Must start with a letter and hold only letters, digits and
        # underscores.
        name: nil
        ); end

        sig do
          override
            .returns(
              {props: T.anything, type: Sentdm::TemplateVariable::UnionMember1::Type::OrSymbol, id: Integer, name: String}
            )
        end
        def to_hash; end

        module Type
          extend Sentdm::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, Sentdm::TemplateVariable::UnionMember1::Type) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          LINK = T.let(:link, Sentdm::TemplateVariable::UnionMember1::Type::TaggedSymbol)

          sig { override.returns(T::Array[Sentdm::TemplateVariable::UnionMember1::Type::TaggedSymbol]) }
          def self.values; end
        end
      end

      class UnionMember2 < Sentdm::Internal::Type::BaseModel
        OrHash = T.type_alias { T.any(Sentdm::TemplateVariable::UnionMember2, Sentdm::Internal::AnyHash) }

        sig { returns(T.anything) }
        attr_accessor :props

        sig { returns(Sentdm::TemplateVariable::UnionMember2::Type::OrSymbol) }
        attr_accessor :type

        # The variable's index, and the number its {{index:variable}} placeholder refers
        # to.
        #
        # Omitting it is only safe for a section holding a single variable. The field is a
        # non-nullable int, so every variable that leaves it out defaults to 0, and a
        # section with two such variables is refused by the unique-id rule ("variables
        # must have unique IDs"). Number them from 0 in the order they appear.
        sig { returns(T.nilable(Integer)) }
        attr_reader :id

        sig { params(id: Integer).void }
        attr_writer :id

        # The variable's name, and the key callers use for it in a send request's
        # parameters object. Must start with a letter and hold only letters, digits and
        # underscores.
        sig { returns(T.nilable(String)) }
        attr_reader :name

        sig { params(name: String).void }
        attr_writer :name

        sig do
          params(
            props: T.anything,
            type: Sentdm::TemplateVariable::UnionMember2::Type::OrSymbol,
            id: Integer,
            name: String
          )
            .returns(T.attached_class)
        end
        def self.new(
          props:,
          type:,
          # The variable's index, and the number its {{index:variable}} placeholder refers
        # to.
        #
        # Omitting it is only safe for a section holding a single variable. The field is a
        # non-nullable int, so every variable that leaves it out defaults to 0, and a
        # section with two such variables is refused by the unique-id rule ("variables
        # must have unique IDs"). Number them from 0 in the order they appear.
        id: nil,
          # The variable's name, and the key callers use for it in a send request's
        # parameters object. Must start with a letter and hold only letters, digits and
        # underscores.
        name: nil
        ); end

        sig do
          override
            .returns(
              {props: T.anything, type: Sentdm::TemplateVariable::UnionMember2::Type::OrSymbol, id: Integer, name: String}
            )
        end
        def to_hash; end

        module Type
          extend Sentdm::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, Sentdm::TemplateVariable::UnionMember2::Type) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          MEDIA = T.let(:media, Sentdm::TemplateVariable::UnionMember2::Type::TaggedSymbol)

          sig { override.returns(T::Array[Sentdm::TemplateVariable::UnionMember2::Type::TaggedSymbol]) }
          def self.values; end
        end
      end

      sig { override.returns(T::Array[Sentdm::TemplateVariable::Variants]) }
      def self.variants; end
    end
  end
end
