# typed: strong

module Sentdm
  module Models
    class TemplateVariableProps < Sentdm::Internal::Type::BaseModel
      OrHash = T.type_alias { T.any(Sentdm::TemplateVariableProps, Sentdm::Internal::AnyHash) }

      sig { returns(T.nilable(String)) }
      attr_accessor :alt

      # Media format. A header media slot can supply a sample without a static URL.
      sig { returns(T.nilable(String)) }
      attr_reader :media_type

      sig { params(media_type: String).void }
      attr_writer :media_type

      sig { returns(T.nilable(String)) }
      attr_accessor :regex

      # Example value substituted into the template when previewing it and when
      # submitting it to Meta for review. Free text by nature, so the converter accepts
      # a JSON number or boolean here and normalizes it — see
      # JsonScalarToStringConverter for why — and guarantees it is always serialized
      # back out as a JSON string.
      sig { returns(T.nilable(String)) }
      attr_reader :sample

      sig { params(sample: String).void }
      attr_writer :sample

      sig { returns(T.nilable(String)) }
      attr_accessor :short_url

      sig { returns(T.nilable(String)) }
      attr_reader :url

      sig { params(url: String).void }
      attr_writer :url

      sig { returns(T.nilable(Sentdm::TemplateVariableProps::VariableType::OrSymbol)) }
      attr_reader :variable_type

      sig { params(variable_type: Sentdm::TemplateVariableProps::VariableType::OrSymbol).void }
      attr_writer :variable_type

      sig do
        params(
          alt: T.nilable(String),
          media_type: String,
          regex: T.nilable(String),
          sample: String,
          short_url: T.nilable(String),
          url: String,
          variable_type: Sentdm::TemplateVariableProps::VariableType::OrSymbol
        )
          .returns(T.attached_class)
      end
      def self.new(
        alt: nil,
        # Media format. A header media slot can supply a sample without a static URL.
      media_type: nil,
        regex: nil,
        # Example value substituted into the template when previewing it and when
      # submitting it to Meta for review. Free text by nature, so the converter accepts
      # a JSON number or boolean here and normalizes it — see
      # JsonScalarToStringConverter for why — and guarantees it is always serialized
      # back out as a JSON string.
      sample: nil,
        short_url: nil,
        url: nil,
        variable_type: nil
      ); end

      sig do
        override
          .returns(
            {
              alt: T.nilable(String),
              media_type: String,
              regex: T.nilable(String),
              sample: String,
              short_url: T.nilable(String),
              url: String,
              variable_type: Sentdm::TemplateVariableProps::VariableType::OrSymbol
            }
          )
      end
      def to_hash; end

      module VariableType
        extend Sentdm::Internal::Type::Enum

        TaggedSymbol = T.type_alias { T.all(Symbol, Sentdm::TemplateVariableProps::VariableType) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        TEXT = T.let(:text, Sentdm::TemplateVariableProps::VariableType::TaggedSymbol)
        LINK = T.let(:link, Sentdm::TemplateVariableProps::VariableType::TaggedSymbol)
        IMAGE = T.let(:image, Sentdm::TemplateVariableProps::VariableType::TaggedSymbol)
        FILE = T.let(:file, Sentdm::TemplateVariableProps::VariableType::TaggedSymbol)

        sig { override.returns(T::Array[Sentdm::TemplateVariableProps::VariableType::TaggedSymbol]) }
        def self.values; end
      end
    end
  end
end
