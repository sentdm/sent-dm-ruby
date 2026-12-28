# frozen_string_literal: true

module Sentdm
  module Models
    class StlList < Sentdm::Internal::Type::BaseModel
      # @!attribute sections
      #   Aliases: Sections. Group: Lists and pickers. Usage: Map each item to an Apple
      #   list picker section; Viber takes one section. Group the options; merge them into
      #   one section where a channel has no sections.
      #
      #   @return [Array<Sentdm::Models::StlList::Section>]
      required :sections, -> { Sentdm::Internal::Type::ArrayOf[Sentdm::StlList::Section] }

      # @!method initialize(sections:)
      #   Some parameter documentations has been truncated, see {Sentdm::Models::StlList}
      #   for more details.
      #
      #   Aliases: List message, List picker. Group: Lists and pickers. Usage: Map it to
      #   the Viber list message or the Apple list picker; the body is the list's prompt.
      #   Let the recipient pick from a menu; elsewhere a good candidate to simplify into
      #   reply buttons or numbered lines in the body.
      #
      #   @param sections [Array<Sentdm::Models::StlList::Section>] Aliases: Sections. Group: Lists and pickers. Usage: Map each item to an Apple li

      class Section < Sentdm::Internal::Type::BaseModel
        # @!attribute items
        #   Aliases: Selectable replies, Items. Group: Lists and pickers. Usage: Map each
        #   item to one list option. Show the options to pick from; past a channel's count
        #   (Viber 2–5), drop the last items.
        #
        #   @return [Array<Sentdm::Models::StlList::Section::Item>]
        required :items, -> { Sentdm::Internal::Type::ArrayOf[Sentdm::StlList::Section::Item] }

        # @!attribute multiple
        #   Aliases: Multi-select. Group: Lists and pickers. Usage: Map it to the Apple
        #   per-section multi-select flag. Let the recipient pick more than one option;
        #   where a channel allows one pick only, a good candidate to remove.
        #
        #   @return [Boolean, nil]
        optional :multiple, Sentdm::Internal::Type::Boolean

        # @!attribute title
        #   Aliases: Section title. Group: Lists and pickers. Usage: Map it to the Apple
        #   list picker section title. Name a group of options; drop it where a channel has
        #   no sections.
        #
        #   @return [String, nil]
        optional :title, String

        # @!method initialize(items:, multiple: nil, title: nil)
        #   Some parameter documentations has been truncated, see
        #   {Sentdm::Models::StlList::Section} for more details.
        #
        #   @param items [Array<Sentdm::Models::StlList::Section::Item>] Aliases: Selectable replies, Items. Group: Lists and pickers. Usage: Map each it
        #
        #   @param multiple [Boolean] Aliases: Multi-select. Group: Lists and pickers. Usage: Map it to the Apple per-
        #
        #   @param title [String] Aliases: Section title. Group: Lists and pickers. Usage: Map it to the Apple lis

        class Item < Sentdm::Internal::Type::BaseModel
          # @!attribute id
          #   Aliases: none. Group: Lists and pickers. Usage: Send it back as the answer when
          #   the option is picked. Keep it on every channel that has lists.
          #
          #   @return [String]
          required :id, String

          # @!attribute title
          #   Aliases: Item title. Group: Lists and pickers. Usage: Map it to the option's
          #   text. Name the option; never remove it.
          #
          #   @return [String]
          required :title, String

          # @!attribute image
          #   Aliases: Item image. Group: Lists and pickers. Usage: Map it to the Apple list
          #   picker item image (60×60 pt, 180 px @3x). Show a picture beside the option; drop
          #   it on Viber.
          #
          #   @return [String, nil]
          optional :image, String

          # @!attribute subtitle
          #   Aliases: Item subtitle. Group: Lists and pickers. Usage: Map it to the WhatsApp
          #   list row description (72 characters) or the Apple list picker item subtitle. Add
          #   a second line to the option; drop it on Viber.
          #
          #   @return [String, nil]
          optional :subtitle, String

          # @!method initialize(id:, title:, image: nil, subtitle: nil)
          #   Some parameter documentations has been truncated, see
          #   {Sentdm::Models::StlList::Section::Item} for more details.
          #
          #   @param id [String] Aliases: none. Group: Lists and pickers. Usage: Send it back as the answer when
          #
          #   @param title [String] Aliases: Item title. Group: Lists and pickers. Usage: Map it to the option's tex
          #
          #   @param image [String] Aliases: Item image. Group: Lists and pickers. Usage: Map it to the Apple list p
          #
          #   @param subtitle [String] Aliases: Item subtitle. Group: Lists and pickers. Usage: Map it to the WhatsApp
        end
      end
    end
  end
end
