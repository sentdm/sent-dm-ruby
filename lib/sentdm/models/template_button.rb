# frozen_string_literal: true

module Sentdm
  module Models
    # Interactive button in a message template
    module TemplateButton
      extend Sentdm::Internal::Type::Union

      variant -> { Sentdm::TemplateButton::UnionMember0 }

      variant -> { Sentdm::TemplateButton::UnionMember1 }

      variant -> { Sentdm::TemplateButton::UnionMember2 }

      variant -> { Sentdm::TemplateButton::UnionMember3 }

      variant -> { Sentdm::TemplateButton::UnionMember4 }

      variant -> { Sentdm::TemplateButton::UnionMember5 }

      class UnionMember0 < Sentdm::Internal::Type::BaseModel
        # @!attribute props
        #
        #   @return [Object]
        required :props, Sentdm::Internal::Type::Unknown

        # @!attribute type
        #
        #   @return [Symbol, Sentdm::Models::TemplateButton::UnionMember0::Type]
        required :type, enum: -> { Sentdm::TemplateButton::UnionMember0::Type }

        # @!attribute id
        #   The button's identifier (1-based index), unique within the template.
        #
        #   Omitting it is only safe for a template holding a single button. The field is a
        #   non-nullable int, so every button that leaves it out defaults to 0, and two such
        #   buttons are refused by the unique-id rule ("Button IDs must be unique"). Number
        #   them from 1 in the order they should appear — order matters on RCS, where only
        #   the first four buttons render.
        #
        #   @return [Integer, nil]
        optional :id, Integer

        # @!method initialize(props:, type:, id: nil)
        #   Some parameter documentations has been truncated, see
        #   {Sentdm::Models::TemplateButton::UnionMember0} for more details.
        #
        #   @param props [Object]
        #
        #   @param type [Symbol, Sentdm::Models::TemplateButton::UnionMember0::Type]
        #
        #   @param id [Integer] The button's identifier (1-based index), unique within the template.

        # @see Sentdm::Models::TemplateButton::UnionMember0#type
        module Type
          extend Sentdm::Internal::Type::Enum

          QUICK_REPLY = :QUICK_REPLY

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
        #   @return [Symbol, Sentdm::Models::TemplateButton::UnionMember1::Type]
        required :type, enum: -> { Sentdm::TemplateButton::UnionMember1::Type }

        # @!attribute id
        #   The button's identifier (1-based index), unique within the template.
        #
        #   Omitting it is only safe for a template holding a single button. The field is a
        #   non-nullable int, so every button that leaves it out defaults to 0, and two such
        #   buttons are refused by the unique-id rule ("Button IDs must be unique"). Number
        #   them from 1 in the order they should appear — order matters on RCS, where only
        #   the first four buttons render.
        #
        #   @return [Integer, nil]
        optional :id, Integer

        # @!method initialize(props:, type:, id: nil)
        #   Some parameter documentations has been truncated, see
        #   {Sentdm::Models::TemplateButton::UnionMember1} for more details.
        #
        #   @param props [Object]
        #
        #   @param type [Symbol, Sentdm::Models::TemplateButton::UnionMember1::Type]
        #
        #   @param id [Integer] The button's identifier (1-based index), unique within the template.

        # @see Sentdm::Models::TemplateButton::UnionMember1#type
        module Type
          extend Sentdm::Internal::Type::Enum

          PHONE_NUMBER = :PHONE_NUMBER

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
        #   @return [Symbol, Sentdm::Models::TemplateButton::UnionMember2::Type]
        required :type, enum: -> { Sentdm::TemplateButton::UnionMember2::Type }

        # @!attribute id
        #   The button's identifier (1-based index), unique within the template.
        #
        #   Omitting it is only safe for a template holding a single button. The field is a
        #   non-nullable int, so every button that leaves it out defaults to 0, and two such
        #   buttons are refused by the unique-id rule ("Button IDs must be unique"). Number
        #   them from 1 in the order they should appear — order matters on RCS, where only
        #   the first four buttons render.
        #
        #   @return [Integer, nil]
        optional :id, Integer

        # @!method initialize(props:, type:, id: nil)
        #   Some parameter documentations has been truncated, see
        #   {Sentdm::Models::TemplateButton::UnionMember2} for more details.
        #
        #   @param props [Object]
        #
        #   @param type [Symbol, Sentdm::Models::TemplateButton::UnionMember2::Type]
        #
        #   @param id [Integer] The button's identifier (1-based index), unique within the template.

        # @see Sentdm::Models::TemplateButton::UnionMember2#type
        module Type
          extend Sentdm::Internal::Type::Enum

          COPY_CODE = :COPY_CODE

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      class UnionMember3 < Sentdm::Internal::Type::BaseModel
        # @!attribute props
        #
        #   @return [Object]
        required :props, Sentdm::Internal::Type::Unknown

        # @!attribute type
        #
        #   @return [Symbol, Sentdm::Models::TemplateButton::UnionMember3::Type]
        required :type, enum: -> { Sentdm::TemplateButton::UnionMember3::Type }

        # @!attribute id
        #   The button's identifier (1-based index), unique within the template.
        #
        #   Omitting it is only safe for a template holding a single button. The field is a
        #   non-nullable int, so every button that leaves it out defaults to 0, and two such
        #   buttons are refused by the unique-id rule ("Button IDs must be unique"). Number
        #   them from 1 in the order they should appear — order matters on RCS, where only
        #   the first four buttons render.
        #
        #   @return [Integer, nil]
        optional :id, Integer

        # @!method initialize(props:, type:, id: nil)
        #   Some parameter documentations has been truncated, see
        #   {Sentdm::Models::TemplateButton::UnionMember3} for more details.
        #
        #   @param props [Object]
        #
        #   @param type [Symbol, Sentdm::Models::TemplateButton::UnionMember3::Type]
        #
        #   @param id [Integer] The button's identifier (1-based index), unique within the template.

        # @see Sentdm::Models::TemplateButton::UnionMember3#type
        module Type
          extend Sentdm::Internal::Type::Enum

          VOICE_CALL = :VOICE_CALL

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      class UnionMember4 < Sentdm::Internal::Type::BaseModel
        # @!attribute props
        #
        #   @return [Object]
        required :props, Sentdm::Internal::Type::Unknown

        # @!attribute type
        #
        #   @return [Symbol, Sentdm::Models::TemplateButton::UnionMember4::Type]
        required :type, enum: -> { Sentdm::TemplateButton::UnionMember4::Type }

        # @!attribute id
        #   The button's identifier (1-based index), unique within the template.
        #
        #   Omitting it is only safe for a template holding a single button. The field is a
        #   non-nullable int, so every button that leaves it out defaults to 0, and two such
        #   buttons are refused by the unique-id rule ("Button IDs must be unique"). Number
        #   them from 1 in the order they should appear — order matters on RCS, where only
        #   the first four buttons render.
        #
        #   @return [Integer, nil]
        optional :id, Integer

        # @!method initialize(props:, type:, id: nil)
        #   Some parameter documentations has been truncated, see
        #   {Sentdm::Models::TemplateButton::UnionMember4} for more details.
        #
        #   @param props [Object]
        #
        #   @param type [Symbol, Sentdm::Models::TemplateButton::UnionMember4::Type]
        #
        #   @param id [Integer] The button's identifier (1-based index), unique within the template.

        # @see Sentdm::Models::TemplateButton::UnionMember4#type
        module Type
          extend Sentdm::Internal::Type::Enum

          OTP = :OTP

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      class UnionMember5 < Sentdm::Internal::Type::BaseModel
        # @!attribute props
        #
        #   @return [Sentdm::Models::TemplateButton::UnionMember5::Props::URLType, Sentdm::Models::TemplateButton::UnionMember5::Props::UnionMember1]
        required :props, union: -> { Sentdm::TemplateButton::UnionMember5::Props }

        # @!attribute type
        #
        #   @return [Symbol, Sentdm::Models::TemplateButton::UnionMember5::Type]
        required :type, enum: -> { Sentdm::TemplateButton::UnionMember5::Type }

        # @!attribute id
        #   The button's identifier (1-based index), unique within the template.
        #
        #   Omitting it is only safe for a template holding a single button. The field is a
        #   non-nullable int, so every button that leaves it out defaults to 0, and two such
        #   buttons are refused by the unique-id rule ("Button IDs must be unique"). Number
        #   them from 1 in the order they should appear — order matters on RCS, where only
        #   the first four buttons render.
        #
        #   @return [Integer, nil]
        optional :id, Integer

        # @!method initialize(props:, type:, id: nil)
        #   Some parameter documentations has been truncated, see
        #   {Sentdm::Models::TemplateButton::UnionMember5} for more details.
        #
        #   @param props [Sentdm::Models::TemplateButton::UnionMember5::Props::URLType, Sentdm::Models::TemplateButton::UnionMember5::Props::UnionMember1]
        #
        #   @param type [Symbol, Sentdm::Models::TemplateButton::UnionMember5::Type]
        #
        #   @param id [Integer] The button's identifier (1-based index), unique within the template.

        # @see Sentdm::Models::TemplateButton::UnionMember5#props
        module Props
          extend Sentdm::Internal::Type::Union

          variant -> { Sentdm::TemplateButton::UnionMember5::Props::URLType }

          variant -> { Sentdm::TemplateButton::UnionMember5::Props::UnionMember1 }

          class URLType < Sentdm::Internal::Type::BaseModel
            # @!attribute url_type
            #
            #   @return [Symbol, Sentdm::Models::TemplateButton::UnionMember5::Props::URLType::URLType]
            required :url_type,
                     enum: -> { Sentdm::TemplateButton::UnionMember5::Props::URLType::URLType },
                     api_name: :urlType

            # @!method initialize(url_type:)
            #   @param url_type [Symbol, Sentdm::Models::TemplateButton::UnionMember5::Props::URLType::URLType]

            # @see Sentdm::Models::TemplateButton::UnionMember5::Props::URLType#url_type
            module URLType
              extend Sentdm::Internal::Type::Enum

              STATIC = :static

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          class UnionMember1 < Sentdm::Internal::Type::BaseModel
            # @!attribute variables
            #
            #   @return [Array<Object>]
            required :variables, Sentdm::Internal::Type::ArrayOf[Sentdm::Internal::Type::Unknown]

            # @!attribute url
            #
            #   @return [String, nil]
            optional :url, String

            # @!attribute url_type
            #
            #   @return [Symbol, Sentdm::Models::TemplateButton::UnionMember5::Props::UnionMember1::URLType, nil]
            optional :url_type,
                     enum: -> { Sentdm::TemplateButton::UnionMember5::Props::UnionMember1::URLType },
                     api_name: :urlType

            # @!method initialize(variables:, url: nil, url_type: nil)
            #   @param variables [Array<Object>]
            #   @param url [String]
            #   @param url_type [Symbol, Sentdm::Models::TemplateButton::UnionMember5::Props::UnionMember1::URLType]

            # @see Sentdm::Models::TemplateButton::UnionMember5::Props::UnionMember1#url_type
            module URLType
              extend Sentdm::Internal::Type::Enum

              DYNAMIC = :dynamic

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # @!method self.variants
          #   @return [Array(Sentdm::Models::TemplateButton::UnionMember5::Props::URLType, Sentdm::Models::TemplateButton::UnionMember5::Props::UnionMember1)]
        end

        # @see Sentdm::Models::TemplateButton::UnionMember5#type
        module Type
          extend Sentdm::Internal::Type::Enum

          URL = :URL

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      # @!method self.variants
      #   @return [Array(Sentdm::Models::TemplateButton::UnionMember0, Sentdm::Models::TemplateButton::UnionMember1, Sentdm::Models::TemplateButton::UnionMember2, Sentdm::Models::TemplateButton::UnionMember3, Sentdm::Models::TemplateButton::UnionMember4, Sentdm::Models::TemplateButton::UnionMember5)]
    end
  end
end
