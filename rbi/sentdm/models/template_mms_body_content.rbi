# typed: strong

module Sentdm
  module Models
    class TemplateMmsBodyContent < Sentdm::Models::TemplateBodyContent
      OrHash = T.type_alias { T.any(Sentdm::TemplateMmsBodyContent, Sentdm::Internal::AnyHash) }

      # Attachments carried by every send on this template, in order. A per-send
      # media_urls on the request replaces this list rather than adding to it, so a
      # template can hold a default creative and a caller can still send something
      # recipient-specific.
      sig { returns(T.nilable(T::Array[Sentdm::TemplateMediaItem])) }
      attr_accessor :media

      # MMS subject line. Optional — most handsets render it above the body, some ignore
      # it entirely. Deliberately its own field rather than riding TemplateHeader: the
      # header is authored once and shared across every channel, and carries Meta's
      # 60-character cap plus its no-newline, no-emoji text rules, none of which
      # describe an MMS subject.
      sig { returns(T.nilable(String)) }
      attr_accessor :subject

      sig { returns(T.nilable(String)) }
      attr_reader :template

      sig { params(template: String).void }
      attr_writer :template

      sig do
        params(
          media: T.nilable(T::Array[Sentdm::TemplateMediaItem::OrHash]),
          subject: T.nilable(String),
          template: String
        )
          .returns(T.attached_class)
      end
      def self.new(
        # Attachments carried by every send on this template, in order. A per-send
      # media_urls on the request replaces this list rather than adding to it, so a
      # template can hold a default creative and a caller can still send something
      # recipient-specific.
      media: nil,
        # MMS subject line. Optional — most handsets render it above the body, some ignore
      # it entirely. Deliberately its own field rather than riding TemplateHeader: the
      # header is authored once and shared across every channel, and carries Meta's
      # 60-character cap plus its no-newline, no-emoji text rules, none of which
      # describe an MMS subject.
      subject: nil,
        template: nil
      ); end

      sig do
        override
          .returns(
            {media: T.nilable(T::Array[Sentdm::TemplateMediaItem]), subject: T.nilable(String), template: String}
          )
      end
      def to_hash; end
    end
  end
end
