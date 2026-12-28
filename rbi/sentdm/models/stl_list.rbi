# typed: strong

module Sentdm
  module Models
    class StlList < Sentdm::Internal::Type::BaseModel
      OrHash =
        T.type_alias { T.any(Sentdm::StlList, Sentdm::Internal::AnyHash) }

      # Aliases: Sections. Group: Lists and pickers. Usage: Map each item to an Apple
      # list picker section; Viber takes one section. Group the options; merge them into
      # one section where a channel has no sections.
      sig { returns(T::Array[Sentdm::StlList::Section]) }
      attr_accessor :sections

      # Aliases: List message, List picker. Group: Lists and pickers. Usage: Map it to
      # the Viber list message or the Apple list picker; the body is the list's prompt.
      # Let the recipient pick from a menu; elsewhere a good candidate to simplify into
      # reply buttons or numbered lines in the body.
      sig do
        params(sections: T::Array[Sentdm::StlList::Section::OrHash]).returns(
          T.attached_class
        )
      end
      def self.new(
        # Aliases: Sections. Group: Lists and pickers. Usage: Map each item to an Apple
        # list picker section; Viber takes one section. Group the options; merge them into
        # one section where a channel has no sections.
        sections:
      )
      end

      sig { override.returns({ sections: T::Array[Sentdm::StlList::Section] }) }
      def to_hash
      end

      class Section < Sentdm::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(Sentdm::StlList::Section, Sentdm::Internal::AnyHash)
          end

        # Aliases: Selectable replies, Items. Group: Lists and pickers. Usage: Map each
        # item to one list option. Show the options to pick from; past a channel's count
        # (Viber 2–5), drop the last items.
        sig { returns(T::Array[Sentdm::StlList::Section::Item]) }
        attr_accessor :items

        # Aliases: Multi-select. Group: Lists and pickers. Usage: Map it to the Apple
        # per-section multi-select flag. Let the recipient pick more than one option;
        # where a channel allows one pick only, a good candidate to remove.
        sig { returns(T.nilable(T::Boolean)) }
        attr_reader :multiple

        sig { params(multiple: T::Boolean).void }
        attr_writer :multiple

        # Aliases: Section title. Group: Lists and pickers. Usage: Map it to the Apple
        # list picker section title. Name a group of options; drop it where a channel has
        # no sections.
        sig { returns(T.nilable(String)) }
        attr_reader :title

        sig { params(title: String).void }
        attr_writer :title

        sig do
          params(
            items: T::Array[Sentdm::StlList::Section::Item::OrHash],
            multiple: T::Boolean,
            title: String
          ).returns(T.attached_class)
        end
        def self.new(
          # Aliases: Selectable replies, Items. Group: Lists and pickers. Usage: Map each
          # item to one list option. Show the options to pick from; past a channel's count
          # (Viber 2–5), drop the last items.
          items:,
          # Aliases: Multi-select. Group: Lists and pickers. Usage: Map it to the Apple
          # per-section multi-select flag. Let the recipient pick more than one option;
          # where a channel allows one pick only, a good candidate to remove.
          multiple: nil,
          # Aliases: Section title. Group: Lists and pickers. Usage: Map it to the Apple
          # list picker section title. Name a group of options; drop it where a channel has
          # no sections.
          title: nil
        )
        end

        sig do
          override.returns(
            {
              items: T::Array[Sentdm::StlList::Section::Item],
              multiple: T::Boolean,
              title: String
            }
          )
        end
        def to_hash
        end

        class Item < Sentdm::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(Sentdm::StlList::Section::Item, Sentdm::Internal::AnyHash)
            end

          # Aliases: none. Group: Lists and pickers. Usage: Send it back as the answer when
          # the option is picked. Keep it on every channel that has lists.
          sig { returns(String) }
          attr_accessor :id

          # Aliases: Item title. Group: Lists and pickers. Usage: Map it to the option's
          # text. Name the option; never remove it.
          sig { returns(String) }
          attr_accessor :title

          # Aliases: Item image. Group: Lists and pickers. Usage: Map it to the Apple list
          # picker item image (60×60 pt, 180 px @3x). Show a picture beside the option; drop
          # it on Viber.
          sig { returns(T.nilable(String)) }
          attr_reader :image

          sig { params(image: String).void }
          attr_writer :image

          # Aliases: Item subtitle. Group: Lists and pickers. Usage: Map it to the WhatsApp
          # list row description (72 characters) or the Apple list picker item subtitle. Add
          # a second line to the option; drop it on Viber.
          sig { returns(T.nilable(String)) }
          attr_reader :subtitle

          sig { params(subtitle: String).void }
          attr_writer :subtitle

          sig do
            params(
              id: String,
              title: String,
              image: String,
              subtitle: String
            ).returns(T.attached_class)
          end
          def self.new(
            # Aliases: none. Group: Lists and pickers. Usage: Send it back as the answer when
            # the option is picked. Keep it on every channel that has lists.
            id:,
            # Aliases: Item title. Group: Lists and pickers. Usage: Map it to the option's
            # text. Name the option; never remove it.
            title:,
            # Aliases: Item image. Group: Lists and pickers. Usage: Map it to the Apple list
            # picker item image (60×60 pt, 180 px @3x). Show a picture beside the option; drop
            # it on Viber.
            image: nil,
            # Aliases: Item subtitle. Group: Lists and pickers. Usage: Map it to the WhatsApp
            # list row description (72 characters) or the Apple list picker item subtitle. Add
            # a second line to the option; drop it on Viber.
            subtitle: nil
          )
          end

          sig do
            override.returns(
              { id: String, title: String, image: String, subtitle: String }
            )
          end
          def to_hash
          end
        end
      end
    end
  end
end
