# typed: strong

module Sentdm
  module Models
    class StlTemplate < Sentdm::Internal::Type::BaseModel
      OrHash =
        T.type_alias { T.any(Sentdm::StlTemplate, Sentdm::Internal::AnyHash) }

      # Aliases: Template category. Group: Approved templates and free-form messages.
      # Usage: Map it to the template category for review, and check category-only
      # features against it (a carousel is marketing only; a location header is utility
      # and marketing only). Drop it on free-form channels.
      sig { returns(T.nilable(Sentdm::StlTemplate::Category::OrSymbol)) }
      attr_reader :category

      sig { params(category: Sentdm::StlTemplate::Category::OrSymbol).void }
      attr_writer :category

      # Aliases: Template name. Group: Approved templates and free-form messages. Usage:
      # Map it to the template name when submitting for approval. Not used on free-form
      # channels; drop it there.
      sig { returns(T.nilable(String)) }
      attr_reader :name

      sig { params(name: String).void }
      attr_writer :name

      # Aliases: Variables. Group: Approved templates and free-form messages. Usage:
      # Read it to find each {{name}} in the text and its example value; send the
      # examples for template review and fill the real values at send time. Keep it on
      # every channel that sends personalized text.
      sig { returns(T.nilable(T::Hash[Symbol, Sentdm::StlTemplate::Variable])) }
      attr_reader :variables

      sig do
        params(
          variables: T::Hash[Symbol, Sentdm::StlTemplate::Variable::OrHash]
        ).void
      end
      attr_writer :variables

      # Aliases: Message template, Templates. Group: Approved templates and free-form
      # messages. Usage: Map it to the channel's template object where one exists
      # (WhatsApp; Viber in Russia, Ukraine and Belarus) to submit for approval;
      # free-form channels read only its variables. Leave it out for a free-form
      # message.
      sig do
        params(
          category: Sentdm::StlTemplate::Category::OrSymbol,
          name: String,
          variables: T::Hash[Symbol, Sentdm::StlTemplate::Variable::OrHash]
        ).returns(T.attached_class)
      end
      def self.new(
        # Aliases: Template category. Group: Approved templates and free-form messages.
        # Usage: Map it to the template category for review, and check category-only
        # features against it (a carousel is marketing only; a location header is utility
        # and marketing only). Drop it on free-form channels.
        category: nil,
        # Aliases: Template name. Group: Approved templates and free-form messages. Usage:
        # Map it to the template name when submitting for approval. Not used on free-form
        # channels; drop it there.
        name: nil,
        # Aliases: Variables. Group: Approved templates and free-form messages. Usage:
        # Read it to find each {{name}} in the text and its example value; send the
        # examples for template review and fill the real values at send time. Keep it on
        # every channel that sends personalized text.
        variables: nil
      )
      end

      sig do
        override.returns(
          {
            category: Sentdm::StlTemplate::Category::OrSymbol,
            name: String,
            variables: T::Hash[Symbol, Sentdm::StlTemplate::Variable]
          }
        )
      end
      def to_hash
      end

      # Aliases: Template category. Group: Approved templates and free-form messages.
      # Usage: Map it to the template category for review, and check category-only
      # features against it (a carousel is marketing only; a location header is utility
      # and marketing only). Drop it on free-form channels.
      module Category
        extend Sentdm::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, Sentdm::StlTemplate::Category) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        MARKETING =
          T.let(:marketing, Sentdm::StlTemplate::Category::TaggedSymbol)
        UTILITY = T.let(:utility, Sentdm::StlTemplate::Category::TaggedSymbol)
        AUTHENTICATION =
          T.let(:authentication, Sentdm::StlTemplate::Category::TaggedSymbol)

        sig do
          override.returns(
            T::Array[Sentdm::StlTemplate::Category::TaggedSymbol]
          )
        end
        def self.values
        end
      end

      class Variable < Sentdm::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(Sentdm::StlTemplate::Variable, Sentdm::Internal::AnyHash)
          end

        # Aliases: Sample value. Group: Approved templates and free-form messages. Usage:
        # Send it as the variable's sample for template review, and show it in previews.
        # Not needed on free-form channels.
        sig { returns(String) }
        attr_accessor :example

        # Aliases: Fallback value, Saved value. Group: Approved templates and free-form
        # messages. Usage: Fill the variable with it when a send gives no value, so the
        # variable is optional; a send that gives one overrides it. Leave it out to make
        # every send give a value.
        sig { returns(T.nilable(String)) }
        attr_reader :default

        sig { params(default: String).void }
        attr_writer :default

        # Aliases: Format, Validation, Regex. Group: Approved templates and free-form
        # messages. Usage: Refuse a send whose value for the variable does not match this
        # regular expression, which is not anchored: write ^ and $ to match the whole
        # value. The example and the default must match it. Only for a variable standing
        # for text; a file's address, a coordinate or a date-time has its own format.
        sig { returns(T.nilable(String)) }
        attr_reader :pattern

        sig { params(pattern: String).void }
        attr_writer :pattern

        sig do
          params(example: String, default: String, pattern: String).returns(
            T.attached_class
          )
        end
        def self.new(
          # Aliases: Sample value. Group: Approved templates and free-form messages. Usage:
          # Send it as the variable's sample for template review, and show it in previews.
          # Not needed on free-form channels.
          example:,
          # Aliases: Fallback value, Saved value. Group: Approved templates and free-form
          # messages. Usage: Fill the variable with it when a send gives no value, so the
          # variable is optional; a send that gives one overrides it. Leave it out to make
          # every send give a value.
          default: nil,
          # Aliases: Format, Validation, Regex. Group: Approved templates and free-form
          # messages. Usage: Refuse a send whose value for the variable does not match this
          # regular expression, which is not anchored: write ^ and $ to match the whole
          # value. The example and the default must match it. Only for a variable standing
          # for text; a file's address, a coordinate or a date-time has its own format.
          pattern: nil
        )
        end

        sig do
          override.returns(
            { example: String, default: String, pattern: String }
          )
        end
        def to_hash
        end
      end
    end
  end
end
