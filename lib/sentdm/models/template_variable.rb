# frozen_string_literal: true

module Sentdm
  module Models
    module TemplateVariable
      extend Sentdm::Internal::Type::Union

      variant -> { Sentdm::TemplateVariable::UnionMember0 }

      variant -> { Sentdm::TemplateVariable::UnionMember1 }

      variant -> { Sentdm::TemplateVariable::UnionMember2 }

      class UnionMember0 < Sentdm::Internal::Type::BaseModel
        # @!attribute props
        #
        #   @return [Object]
        required :props, Sentdm::Internal::Type::Unknown

        # @!attribute type
        #
        #   @return [Symbol, Sentdm::Models::TemplateVariable::UnionMember0::Type]
        required :type, enum: -> { Sentdm::TemplateVariable::UnionMember0::Type }

        # @!attribute id
        #   The variable's index, and the number its {{index:variable}} placeholder refers
        #   to.
        #
        #   Omitting it is only safe for a section holding a single variable. The field is a
        #   non-nullable int, so every variable that leaves it out defaults to 0, and a
        #   section with two such variables is refused by the unique-id rule ("variables
        #   must have unique IDs"). Number them from 0 in the order they appear.
        #
        #   @return [Integer, nil]
        optional :id, Integer

        # @!attribute name
        #   The variable's name, and the key callers use for it in a send request's
        #   parameters object. Must start with a letter and hold only letters, digits and
        #   underscores.
        #
        #   @return [String, nil]
        optional :name, String

        # @!method initialize(props:, type:, id: nil, name: nil)
        #   Some parameter documentations has been truncated, see
        #   {Sentdm::Models::TemplateVariable::UnionMember0} for more details.
        #
        #   @param props [Object]
        #
        #   @param type [Symbol, Sentdm::Models::TemplateVariable::UnionMember0::Type]
        #
        #   @param id [Integer] The variable's index, and the number its {{index:variable}} placeholder refers t
        #
        #   @param name [String] The variable's name, and the key callers use for it in a send request's paramete

        # @see Sentdm::Models::TemplateVariable::UnionMember0#type
        module Type
          extend Sentdm::Internal::Type::Enum

          VARIABLE = :variable

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      class UnionMember1 < Sentdm::Internal::Type::BaseModel
        # @!attribute props
        #
        #   @return [Object]
        required :props, Sentdm::Internal::Type::Unknown

        # @!attribute type
        #
        #   @return [Symbol, Sentdm::Models::TemplateVariable::UnionMember1::Type]
        required :type, enum: -> { Sentdm::TemplateVariable::UnionMember1::Type }

        # @!attribute id
        #   The variable's index, and the number its {{index:variable}} placeholder refers
        #   to.
        #
        #   Omitting it is only safe for a section holding a single variable. The field is a
        #   non-nullable int, so every variable that leaves it out defaults to 0, and a
        #   section with two such variables is refused by the unique-id rule ("variables
        #   must have unique IDs"). Number them from 0 in the order they appear.
        #
        #   @return [Integer, nil]
        optional :id, Integer

        # @!attribute name
        #   The variable's name, and the key callers use for it in a send request's
        #   parameters object. Must start with a letter and hold only letters, digits and
        #   underscores.
        #
        #   @return [String, nil]
        optional :name, String

        # @!method initialize(props:, type:, id: nil, name: nil)
        #   Some parameter documentations has been truncated, see
        #   {Sentdm::Models::TemplateVariable::UnionMember1} for more details.
        #
        #   @param props [Object]
        #
        #   @param type [Symbol, Sentdm::Models::TemplateVariable::UnionMember1::Type]
        #
        #   @param id [Integer] The variable's index, and the number its {{index:variable}} placeholder refers t
        #
        #   @param name [String] The variable's name, and the key callers use for it in a send request's paramete

        # @see Sentdm::Models::TemplateVariable::UnionMember1#type
        module Type
          extend Sentdm::Internal::Type::Enum

          LINK = :link

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      class UnionMember2 < Sentdm::Internal::Type::BaseModel
        # @!attribute props
        #
        #   @return [Object]
        required :props, Sentdm::Internal::Type::Unknown

        # @!attribute type
        #
        #   @return [Symbol, Sentdm::Models::TemplateVariable::UnionMember2::Type]
        required :type, enum: -> { Sentdm::TemplateVariable::UnionMember2::Type }

        # @!attribute id
        #   The variable's index, and the number its {{index:variable}} placeholder refers
        #   to.
        #
        #   Omitting it is only safe for a section holding a single variable. The field is a
        #   non-nullable int, so every variable that leaves it out defaults to 0, and a
        #   section with two such variables is refused by the unique-id rule ("variables
        #   must have unique IDs"). Number them from 0 in the order they appear.
        #
        #   @return [Integer, nil]
        optional :id, Integer

        # @!attribute name
        #   The variable's name, and the key callers use for it in a send request's
        #   parameters object. Must start with a letter and hold only letters, digits and
        #   underscores.
        #
        #   @return [String, nil]
        optional :name, String

        # @!method initialize(props:, type:, id: nil, name: nil)
        #   Some parameter documentations has been truncated, see
        #   {Sentdm::Models::TemplateVariable::UnionMember2} for more details.
        #
        #   @param props [Object]
        #
        #   @param type [Symbol, Sentdm::Models::TemplateVariable::UnionMember2::Type]
        #
        #   @param id [Integer] The variable's index, and the number its {{index:variable}} placeholder refers t
        #
        #   @param name [String] The variable's name, and the key callers use for it in a send request's paramete

        # @see Sentdm::Models::TemplateVariable::UnionMember2#type
        module Type
          extend Sentdm::Internal::Type::Enum

          MEDIA = :media

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      # @!method self.variants
      #   @return [Array(Sentdm::Models::TemplateVariable::UnionMember0, Sentdm::Models::TemplateVariable::UnionMember1, Sentdm::Models::TemplateVariable::UnionMember2)]
    end
  end
end
