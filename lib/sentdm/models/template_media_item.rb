# frozen_string_literal: true

module Sentdm
  module Models
    class TemplateMediaItem < Sentdm::Internal::Type::BaseModel
      # @!attribute media_type
      #   Optional, case-insensitive: image, video, document or contact.
      #
      #   @return [String, nil]
      optional :media_type, String, api_name: :mediaType, nil?: true

      # @!attribute url
      #   When supplied, use a public HTTPS URL with a DNS hostname. IP literals are
      #   refused.
      #
      #   @return [String, nil]
      optional :url, String

      # @!method initialize(media_type: nil, url: nil)
      #   Some parameter documentations has been truncated, see
      #   {Sentdm::Models::TemplateMediaItem} for more details.
      #
      #   One attachment on an MMS template body.
      #
      #   @param media_type [String, nil] Optional, case-insensitive: image, video, document or contact.
      #
      #   @param url [String] When supplied, use a public HTTPS URL with a DNS hostname. IP literals are refus
    end
  end
end
