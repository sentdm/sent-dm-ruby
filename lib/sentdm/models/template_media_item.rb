# frozen_string_literal: true

module Sentdm
  module Models
    class TemplateMediaItem < Sentdm::Internal::Type::BaseModel
      # @!attribute url
      #   Public HTTPS URL with a DNS hostname. IP literals are refused.
      #
      #   @return [String]
      required :url, String

      # @!attribute media_type
      #   Optional, case-insensitive: image, video, document or contact.
      #
      #   @return [Symbol, Sentdm::Models::TemplateMediaItem::MediaType, nil]
      optional :media_type, enum: -> { Sentdm::TemplateMediaItem::MediaType }, api_name: :mediaType, nil?: true

      # @!method initialize(url:, media_type: nil)
      #   One attachment on an MMS template body.
      #
      #   @param url [String] Public HTTPS URL with a DNS hostname. IP literals are refused.
      #
      #   @param media_type [Symbol, Sentdm::Models::TemplateMediaItem::MediaType, nil] Optional, case-insensitive: image, video, document or contact.

      # Optional, case-insensitive: image, video, document or contact.
      #
      # @see Sentdm::Models::TemplateMediaItem#media_type
      module MediaType
        extend Sentdm::Internal::Type::Enum

        IMAGE = :image
        VIDEO = :video
        DOCUMENT = :document
        CONTACT = :contact

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
