# typed: strong

module Sentdm
  module Models
    # Interactive button in a message template
    module TemplateButton
      extend Sentdm::Internal::Type::Union

      Variants =
        T.type_alias do
          T.any(
            Sentdm::TemplateButton::UnionMember0,
            Sentdm::TemplateButton::UnionMember1,
            Sentdm::TemplateButton::UnionMember2,
            Sentdm::TemplateButton::UnionMember3,
            Sentdm::TemplateButton::UnionMember4,
            Sentdm::TemplateButton::UnionMember5
          )
        end

      class UnionMember0 < Sentdm::Internal::Type::BaseModel
        OrHash = T.type_alias { T.any(Sentdm::TemplateButton::UnionMember0, Sentdm::Internal::AnyHash) }

        sig { returns(T.anything) }
        attr_accessor :props

        sig { returns(Sentdm::TemplateButton::UnionMember0::Type::OrSymbol) }
        attr_accessor :type

        # The button's identifier (1-based index), unique within the template.
        #
        # Omitting it is only safe for a template holding a single button. The field is a
        # non-nullable int, so every button that leaves it out defaults to 0, and two such
        # buttons are refused by the unique-id rule ("Button IDs must be unique"). Number
        # them from 1 in the order they should appear — order matters on RCS, where only
        # the first four buttons render.
        sig { returns(T.nilable(Integer)) }
        attr_reader :id

        sig { params(id: Integer).void }
        attr_writer :id

        sig do
          params(props: T.anything, type: Sentdm::TemplateButton::UnionMember0::Type::OrSymbol, id: Integer)
            .returns(T.attached_class)
        end
        def self.new(
          props:,
          type:,
          # The button's identifier (1-based index), unique within the template.
        #
        # Omitting it is only safe for a template holding a single button. The field is a
        # non-nullable int, so every button that leaves it out defaults to 0, and two such
        # buttons are refused by the unique-id rule ("Button IDs must be unique"). Number
        # them from 1 in the order they should appear — order matters on RCS, where only
        # the first four buttons render.
        id: nil
        ); end

        sig do
          override
            .returns({props: T.anything, type: Sentdm::TemplateButton::UnionMember0::Type::OrSymbol, id: Integer})
        end
        def to_hash; end

        module Type
          extend Sentdm::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, Sentdm::TemplateButton::UnionMember0::Type) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          QUICK_REPLY = T.let(:QUICK_REPLY, Sentdm::TemplateButton::UnionMember0::Type::TaggedSymbol)

          sig { override.returns(T::Array[Sentdm::TemplateButton::UnionMember0::Type::TaggedSymbol]) }
          def self.values; end
        end
      end

      class UnionMember1 < Sentdm::Internal::Type::BaseModel
        OrHash = T.type_alias { T.any(Sentdm::TemplateButton::UnionMember1, Sentdm::Internal::AnyHash) }

        sig { returns(T.anything) }
        attr_accessor :props

        sig { returns(Sentdm::TemplateButton::UnionMember1::Type::OrSymbol) }
        attr_accessor :type

        # The button's identifier (1-based index), unique within the template.
        #
        # Omitting it is only safe for a template holding a single button. The field is a
        # non-nullable int, so every button that leaves it out defaults to 0, and two such
        # buttons are refused by the unique-id rule ("Button IDs must be unique"). Number
        # them from 1 in the order they should appear — order matters on RCS, where only
        # the first four buttons render.
        sig { returns(T.nilable(Integer)) }
        attr_reader :id

        sig { params(id: Integer).void }
        attr_writer :id

        sig do
          params(props: T.anything, type: Sentdm::TemplateButton::UnionMember1::Type::OrSymbol, id: Integer)
            .returns(T.attached_class)
        end
        def self.new(
          props:,
          type:,
          # The button's identifier (1-based index), unique within the template.
        #
        # Omitting it is only safe for a template holding a single button. The field is a
        # non-nullable int, so every button that leaves it out defaults to 0, and two such
        # buttons are refused by the unique-id rule ("Button IDs must be unique"). Number
        # them from 1 in the order they should appear — order matters on RCS, where only
        # the first four buttons render.
        id: nil
        ); end

        sig do
          override
            .returns({props: T.anything, type: Sentdm::TemplateButton::UnionMember1::Type::OrSymbol, id: Integer})
        end
        def to_hash; end

        module Type
          extend Sentdm::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, Sentdm::TemplateButton::UnionMember1::Type) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          PHONE_NUMBER = T.let(:PHONE_NUMBER, Sentdm::TemplateButton::UnionMember1::Type::TaggedSymbol)

          sig { override.returns(T::Array[Sentdm::TemplateButton::UnionMember1::Type::TaggedSymbol]) }
          def self.values; end
        end
      end

      class UnionMember2 < Sentdm::Internal::Type::BaseModel
        OrHash = T.type_alias { T.any(Sentdm::TemplateButton::UnionMember2, Sentdm::Internal::AnyHash) }

        sig { returns(T.anything) }
        attr_accessor :props

        sig { returns(Sentdm::TemplateButton::UnionMember2::Type::OrSymbol) }
        attr_accessor :type

        # The button's identifier (1-based index), unique within the template.
        #
        # Omitting it is only safe for a template holding a single button. The field is a
        # non-nullable int, so every button that leaves it out defaults to 0, and two such
        # buttons are refused by the unique-id rule ("Button IDs must be unique"). Number
        # them from 1 in the order they should appear — order matters on RCS, where only
        # the first four buttons render.
        sig { returns(T.nilable(Integer)) }
        attr_reader :id

        sig { params(id: Integer).void }
        attr_writer :id

        sig do
          params(props: T.anything, type: Sentdm::TemplateButton::UnionMember2::Type::OrSymbol, id: Integer)
            .returns(T.attached_class)
        end
        def self.new(
          props:,
          type:,
          # The button's identifier (1-based index), unique within the template.
        #
        # Omitting it is only safe for a template holding a single button. The field is a
        # non-nullable int, so every button that leaves it out defaults to 0, and two such
        # buttons are refused by the unique-id rule ("Button IDs must be unique"). Number
        # them from 1 in the order they should appear — order matters on RCS, where only
        # the first four buttons render.
        id: nil
        ); end

        sig do
          override
            .returns({props: T.anything, type: Sentdm::TemplateButton::UnionMember2::Type::OrSymbol, id: Integer})
        end
        def to_hash; end

        module Type
          extend Sentdm::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, Sentdm::TemplateButton::UnionMember2::Type) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          COPY_CODE = T.let(:COPY_CODE, Sentdm::TemplateButton::UnionMember2::Type::TaggedSymbol)

          sig { override.returns(T::Array[Sentdm::TemplateButton::UnionMember2::Type::TaggedSymbol]) }
          def self.values; end
        end
      end

      class UnionMember3 < Sentdm::Internal::Type::BaseModel
        OrHash = T.type_alias { T.any(Sentdm::TemplateButton::UnionMember3, Sentdm::Internal::AnyHash) }

        sig { returns(T.anything) }
        attr_accessor :props

        sig { returns(Sentdm::TemplateButton::UnionMember3::Type::OrSymbol) }
        attr_accessor :type

        # The button's identifier (1-based index), unique within the template.
        #
        # Omitting it is only safe for a template holding a single button. The field is a
        # non-nullable int, so every button that leaves it out defaults to 0, and two such
        # buttons are refused by the unique-id rule ("Button IDs must be unique"). Number
        # them from 1 in the order they should appear — order matters on RCS, where only
        # the first four buttons render.
        sig { returns(T.nilable(Integer)) }
        attr_reader :id

        sig { params(id: Integer).void }
        attr_writer :id

        sig do
          params(props: T.anything, type: Sentdm::TemplateButton::UnionMember3::Type::OrSymbol, id: Integer)
            .returns(T.attached_class)
        end
        def self.new(
          props:,
          type:,
          # The button's identifier (1-based index), unique within the template.
        #
        # Omitting it is only safe for a template holding a single button. The field is a
        # non-nullable int, so every button that leaves it out defaults to 0, and two such
        # buttons are refused by the unique-id rule ("Button IDs must be unique"). Number
        # them from 1 in the order they should appear — order matters on RCS, where only
        # the first four buttons render.
        id: nil
        ); end

        sig do
          override
            .returns({props: T.anything, type: Sentdm::TemplateButton::UnionMember3::Type::OrSymbol, id: Integer})
        end
        def to_hash; end

        module Type
          extend Sentdm::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, Sentdm::TemplateButton::UnionMember3::Type) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          VOICE_CALL = T.let(:VOICE_CALL, Sentdm::TemplateButton::UnionMember3::Type::TaggedSymbol)

          sig { override.returns(T::Array[Sentdm::TemplateButton::UnionMember3::Type::TaggedSymbol]) }
          def self.values; end
        end
      end

      class UnionMember4 < Sentdm::Internal::Type::BaseModel
        OrHash = T.type_alias { T.any(Sentdm::TemplateButton::UnionMember4, Sentdm::Internal::AnyHash) }

        sig { returns(T.anything) }
        attr_accessor :props

        sig { returns(Sentdm::TemplateButton::UnionMember4::Type::OrSymbol) }
        attr_accessor :type

        # The button's identifier (1-based index), unique within the template.
        #
        # Omitting it is only safe for a template holding a single button. The field is a
        # non-nullable int, so every button that leaves it out defaults to 0, and two such
        # buttons are refused by the unique-id rule ("Button IDs must be unique"). Number
        # them from 1 in the order they should appear — order matters on RCS, where only
        # the first four buttons render.
        sig { returns(T.nilable(Integer)) }
        attr_reader :id

        sig { params(id: Integer).void }
        attr_writer :id

        sig do
          params(props: T.anything, type: Sentdm::TemplateButton::UnionMember4::Type::OrSymbol, id: Integer)
            .returns(T.attached_class)
        end
        def self.new(
          props:,
          type:,
          # The button's identifier (1-based index), unique within the template.
        #
        # Omitting it is only safe for a template holding a single button. The field is a
        # non-nullable int, so every button that leaves it out defaults to 0, and two such
        # buttons are refused by the unique-id rule ("Button IDs must be unique"). Number
        # them from 1 in the order they should appear — order matters on RCS, where only
        # the first four buttons render.
        id: nil
        ); end

        sig do
          override
            .returns({props: T.anything, type: Sentdm::TemplateButton::UnionMember4::Type::OrSymbol, id: Integer})
        end
        def to_hash; end

        module Type
          extend Sentdm::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, Sentdm::TemplateButton::UnionMember4::Type) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          OTP = T.let(:OTP, Sentdm::TemplateButton::UnionMember4::Type::TaggedSymbol)

          sig { override.returns(T::Array[Sentdm::TemplateButton::UnionMember4::Type::TaggedSymbol]) }
          def self.values; end
        end
      end

      class UnionMember5 < Sentdm::Internal::Type::BaseModel
        OrHash = T.type_alias { T.any(Sentdm::TemplateButton::UnionMember5, Sentdm::Internal::AnyHash) }

        sig do
          returns(
            T.any(
              Sentdm::TemplateButton::UnionMember5::Props::URLType,
              Sentdm::TemplateButton::UnionMember5::Props::UnionMember1
            )
          )
        end
        attr_accessor :props

        sig { returns(Sentdm::TemplateButton::UnionMember5::Type::OrSymbol) }
        attr_accessor :type

        # The button's identifier (1-based index), unique within the template.
        #
        # Omitting it is only safe for a template holding a single button. The field is a
        # non-nullable int, so every button that leaves it out defaults to 0, and two such
        # buttons are refused by the unique-id rule ("Button IDs must be unique"). Number
        # them from 1 in the order they should appear — order matters on RCS, where only
        # the first four buttons render.
        sig { returns(T.nilable(Integer)) }
        attr_reader :id

        sig { params(id: Integer).void }
        attr_writer :id

        sig do
          params(
            props: T.any(
              Sentdm::TemplateButton::UnionMember5::Props::URLType::OrHash,
              Sentdm::TemplateButton::UnionMember5::Props::UnionMember1::OrHash
            ),
            type: Sentdm::TemplateButton::UnionMember5::Type::OrSymbol,
            id: Integer
          )
            .returns(T.attached_class)
        end
        def self.new(
          props:,
          type:,
          # The button's identifier (1-based index), unique within the template.
        #
        # Omitting it is only safe for a template holding a single button. The field is a
        # non-nullable int, so every button that leaves it out defaults to 0, and two such
        # buttons are refused by the unique-id rule ("Button IDs must be unique"). Number
        # them from 1 in the order they should appear — order matters on RCS, where only
        # the first four buttons render.
        id: nil
        ); end

        sig do
          override
            .returns(
              {
                props: T.any(
                  Sentdm::TemplateButton::UnionMember5::Props::URLType,
                  Sentdm::TemplateButton::UnionMember5::Props::UnionMember1
                ),
                type: Sentdm::TemplateButton::UnionMember5::Type::OrSymbol,
                id: Integer
              }
            )
        end
        def to_hash; end

        module Props
          extend Sentdm::Internal::Type::Union

          Variants =
            T.type_alias do
              T.any(
                Sentdm::TemplateButton::UnionMember5::Props::URLType,
                Sentdm::TemplateButton::UnionMember5::Props::UnionMember1
              )
            end

          class URLType < Sentdm::Internal::Type::BaseModel
            OrHash =
              T.type_alias { T.any(Sentdm::TemplateButton::UnionMember5::Props::URLType, Sentdm::Internal::AnyHash) }

            sig { returns(Sentdm::TemplateButton::UnionMember5::Props::URLType::URLType::OrSymbol) }
            attr_accessor :url_type

            sig do
              params(url_type: Sentdm::TemplateButton::UnionMember5::Props::URLType::URLType::OrSymbol)
                .returns(T.attached_class)
            end
            def self.new(url_type:); end

            sig { override.returns({url_type: Sentdm::TemplateButton::UnionMember5::Props::URLType::URLType::OrSymbol}) }
            def to_hash; end

            module URLType
              extend Sentdm::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias { T.all(Symbol, Sentdm::TemplateButton::UnionMember5::Props::URLType::URLType) }
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              STATIC = T.let(:static, Sentdm::TemplateButton::UnionMember5::Props::URLType::URLType::TaggedSymbol)

              sig { override.returns(T::Array[Sentdm::TemplateButton::UnionMember5::Props::URLType::URLType::TaggedSymbol]) }
              def self.values; end
            end
          end

          class UnionMember1 < Sentdm::Internal::Type::BaseModel
            OrHash =
              T.type_alias { T.any(Sentdm::TemplateButton::UnionMember5::Props::UnionMember1, Sentdm::Internal::AnyHash) }

            sig { returns(T::Array[T.anything]) }
            attr_accessor :variables

            sig { returns(T.nilable(String)) }
            attr_reader :url

            sig { params(url: String).void }
            attr_writer :url

            sig { returns(T.nilable(Sentdm::TemplateButton::UnionMember5::Props::UnionMember1::URLType::OrSymbol)) }
            attr_reader :url_type

            sig { params(url_type: Sentdm::TemplateButton::UnionMember5::Props::UnionMember1::URLType::OrSymbol).void }
            attr_writer :url_type

            sig do
              params(
                variables: T::Array[T.anything],
                url: String,
                url_type: Sentdm::TemplateButton::UnionMember5::Props::UnionMember1::URLType::OrSymbol
              )
                .returns(T.attached_class)
            end
            def self.new(variables:, url: nil, url_type: nil); end

            sig do
              override
                .returns(
                  {
                    variables: T::Array[T.anything],
                    url: String,
                    url_type: Sentdm::TemplateButton::UnionMember5::Props::UnionMember1::URLType::OrSymbol
                  }
                )
            end
            def to_hash; end

            module URLType
              extend Sentdm::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias { T.all(Symbol, Sentdm::TemplateButton::UnionMember5::Props::UnionMember1::URLType) }
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              DYNAMIC =
                T.let(:dynamic, Sentdm::TemplateButton::UnionMember5::Props::UnionMember1::URLType::TaggedSymbol)

              sig do
                override
                  .returns(T::Array[Sentdm::TemplateButton::UnionMember5::Props::UnionMember1::URLType::TaggedSymbol])
              end
              def self.values; end
            end
          end

          sig { override.returns(T::Array[Sentdm::TemplateButton::UnionMember5::Props::Variants]) }
          def self.variants; end
        end

        module Type
          extend Sentdm::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, Sentdm::TemplateButton::UnionMember5::Type) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          URL = T.let(:URL, Sentdm::TemplateButton::UnionMember5::Type::TaggedSymbol)

          sig { override.returns(T::Array[Sentdm::TemplateButton::UnionMember5::Type::TaggedSymbol]) }
          def self.values; end
        end
      end

      sig { override.returns(T::Array[Sentdm::TemplateButton::Variants]) }
      def self.variants; end
    end
  end
end
