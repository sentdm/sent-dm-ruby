# frozen_string_literal: true

module Sentdm
  module Models
    class StlTemplate < Sentdm::Internal::Type::BaseModel
      # @!attribute category
      #   Aliases: Template category. Group: Approved templates and free-form messages.
      #   Usage: Map it to the template category for review, and check category-only
      #   features against it (a carousel is marketing only; a location header is utility
      #   and marketing only). Drop it on free-form channels.
      #
      #   @return [Symbol, Sentdm::Models::StlTemplate::Category, nil]
      optional :category, enum: -> { Sentdm::StlTemplate::Category }

      # @!attribute name
      #   Aliases: Template name. Group: Approved templates and free-form messages. Usage:
      #   Map it to the template name when submitting for approval. Not used on free-form
      #   channels; drop it there.
      #
      #   @return [String, nil]
      optional :name, String

      # @!attribute variables
      #   Aliases: Variables. Group: Approved templates and free-form messages. Usage:
      #   Read it to find each {{name}} in the text and its example value; send the
      #   examples for template review and fill the real values at send time. Keep it on
      #   every channel that sends personalized text.
      #
      #   @return [Hash{Symbol=>Sentdm::Models::StlTemplate::Variable}, nil]
      optional :variables, -> { Sentdm::Internal::Type::HashOf[Sentdm::StlTemplate::Variable] }

      # @!method initialize(category: nil, name: nil, variables: nil)
      #   Some parameter documentations has been truncated, see
      #   {Sentdm::Models::StlTemplate} for more details.
      #
      #   Aliases: Message template, Templates. Group: Approved templates and free-form
      #   messages. Usage: Map it to the channel's template object where one exists
      #   (WhatsApp; Viber in Russia, Ukraine and Belarus) to submit for approval;
      #   free-form channels read only its variables. Leave it out for a free-form
      #   message.
      #
      #   @param category [Symbol, Sentdm::Models::StlTemplate::Category] Aliases: Template category. Group: Approved templates and free-form messages. Us
      #
      #   @param name [String] Aliases: Template name. Group: Approved templates and free-form messages. Usage:
      #
      #   @param variables [Hash{Symbol=>Sentdm::Models::StlTemplate::Variable}] Aliases: Variables. Group: Approved templates and free-form messages. Usage: Rea

      # Aliases: Template category. Group: Approved templates and free-form messages.
      # Usage: Map it to the template category for review, and check category-only
      # features against it (a carousel is marketing only; a location header is utility
      # and marketing only). Drop it on free-form channels.
      #
      # @see Sentdm::Models::StlTemplate#category
      module Category
        extend Sentdm::Internal::Type::Enum

        MARKETING = :marketing
        UTILITY = :utility
        AUTHENTICATION = :authentication

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      class Variable < Sentdm::Internal::Type::BaseModel
        # @!attribute example
        #   Aliases: Sample value. Group: Approved templates and free-form messages. Usage:
        #   Send it as the variable's sample for template review, and show it in previews.
        #   Not needed on free-form channels.
        #
        #   @return [String]
        required :example, String

        # @!attribute default
        #   Aliases: Fallback value, Saved value. Group: Approved templates and free-form
        #   messages. Usage: Fill the variable with it when a send gives no value, so the
        #   variable is optional; a send that gives one overrides it. Leave it out to make
        #   every send give a value.
        #
        #   @return [String, nil]
        optional :default, String

        # @!attribute pattern
        #   Aliases: Format, Validation, Regex. Group: Approved templates and free-form
        #   messages. Usage: Refuse a send whose value for the variable does not match this
        #   regular expression, which is not anchored: write ^ and $ to match the whole
        #   value. The example and the default must match it. Only for a variable standing
        #   for text; a file's address, a coordinate or a date-time has its own format.
        #
        #   @return [String, nil]
        optional :pattern, String

        # @!method initialize(example:, default: nil, pattern: nil)
        #   Some parameter documentations has been truncated, see
        #   {Sentdm::Models::StlTemplate::Variable} for more details.
        #
        #   @param example [String] Aliases: Sample value. Group: Approved templates and free-form messages. Usage:
        #
        #   @param default [String] Aliases: Fallback value, Saved value. Group: Approved templates and free-form me
        #
        #   @param pattern [String] Aliases: Format, Validation, Regex. Group: Approved templates and free-form mess
      end
    end
  end
end
