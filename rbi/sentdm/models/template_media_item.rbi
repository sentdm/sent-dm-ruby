# typed: strong

module Sentdm
  module Models
    class TemplateMediaItem < Sentdm::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Sentdm::TemplateMediaItem, Sentdm::Internal::AnyHash)
        end

      # Optional, case-insensitive: image, video, document or contact.
      sig { returns(T.nilable(String)) }
      attr_accessor :media_type

      # When supplied, use a public HTTPS URL with a DNS hostname. IP literals are
      # refused.
      sig { returns(T.nilable(String)) }
      attr_reader :url

      sig { params(url: String).void }
      attr_writer :url

      # One attachment on an MMS template body.
      sig do
        params(media_type: T.nilable(String), url: String).returns(
          T.attached_class
        )
      end
      def self.new(
        # Optional, case-insensitive: image, video, document or contact.
        media_type: nil,
        # When supplied, use a public HTTPS URL with a DNS hostname. IP literals are
        # refused.
        url: nil
      )
      end

      sig { override.returns({ media_type: T.nilable(String), url: String }) }
      def to_hash
      end
    end
  end
end
