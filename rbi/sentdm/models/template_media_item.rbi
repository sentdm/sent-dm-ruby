# typed: strong

module Sentdm
  module Models
    class TemplateMediaItem < Sentdm::Internal::Type::BaseModel
      OrHash = T.type_alias { T.any(Sentdm::TemplateMediaItem, Sentdm::Internal::AnyHash) }

      # Public HTTPS URL with a DNS hostname. IP literals are refused.
      sig { returns(String) }
      attr_accessor :url

      # Optional, case-insensitive: image, video, document or contact.
      sig { returns(T.nilable(Sentdm::TemplateMediaItem::MediaType::OrSymbol)) }
      attr_accessor :media_type

      # One attachment on an MMS template body.
      sig do
        params(url: String, media_type: T.nilable(Sentdm::TemplateMediaItem::MediaType::OrSymbol))
          .returns(T.attached_class)
      end
      def self.new(
        # Public HTTPS URL with a DNS hostname. IP literals are refused.
      url:,
        # Optional, case-insensitive: image, video, document or contact.
      media_type: nil
      ); end

      sig { override.returns({url: String, media_type: T.nilable(Sentdm::TemplateMediaItem::MediaType::OrSymbol)}) }
      def to_hash; end

      # Optional, case-insensitive: image, video, document or contact.
      module MediaType
        extend Sentdm::Internal::Type::Enum

        TaggedSymbol = T.type_alias { T.all(Symbol, Sentdm::TemplateMediaItem::MediaType) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        IMAGE = T.let(:image, Sentdm::TemplateMediaItem::MediaType::TaggedSymbol)
        VIDEO = T.let(:video, Sentdm::TemplateMediaItem::MediaType::TaggedSymbol)
        DOCUMENT = T.let(:document, Sentdm::TemplateMediaItem::MediaType::TaggedSymbol)
        CONTACT = T.let(:contact, Sentdm::TemplateMediaItem::MediaType::TaggedSymbol)

        sig { override.returns(T::Array[Sentdm::TemplateMediaItem::MediaType::TaggedSymbol]) }
        def self.values; end
      end
    end
  end
end
