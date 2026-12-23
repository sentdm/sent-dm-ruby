# frozen_string_literal: true

module Sentdm
  module Models
    class TemplateVariableProps < Sentdm::Internal::Type::BaseModel
      # @!attribute alt
      #
      #   @return [String, nil]
      optional :alt, String, nil?: true

      # @!attribute media_type
      #   Media format. A header media slot can supply a sample without a static URL.
      #
      #   @return [String, nil]
      optional :media_type, String, api_name: :mediaType

      # @!attribute regex
      #
      #   @return [String, nil]
      optional :regex, String, nil?: true

      # @!attribute sample
      #   Example value substituted into the template when previewing it and when
      #   submitting it to Meta for review. Free text by nature, so the converter accepts
      #   a JSON number or boolean here and normalizes it — see
      #   JsonScalarToStringConverter for why — and guarantees it is always serialized
      #   back out as a JSON string.
      #
      #   @return [String, nil]
      optional :sample, String

      # @!attribute short_url
      #
      #   @return [String, nil]
      optional :short_url, String, api_name: :shortUrl, nil?: true

      # @!attribute url
      #
      #   @return [String, nil]
      optional :url, String

      # @!attribute variable_type
      #
      #   @return [Symbol, Sentdm::Models::TemplateVariableProps::VariableType, nil]
      optional :variable_type, enum: -> { Sentdm::TemplateVariableProps::VariableType }, api_name: :variableType

      # @!method initialize(alt: nil, media_type: nil, regex: nil, sample: nil, short_url: nil, url: nil, variable_type: nil)
      #   Some parameter documentations has been truncated, see
      #   {Sentdm::Models::TemplateVariableProps} for more details.
      #
      #   @param alt [String, nil]
      #
      #   @param media_type [String] Media format. A header media slot can supply a sample without a static URL.
      #
      #   @param regex [String, nil]
      #
      #   @param sample [String] Example value substituted into the template when previewing it and when submitti
      #
      #   @param short_url [String, nil]
      #
      #   @param url [String]
      #
      #   @param variable_type [Symbol, Sentdm::Models::TemplateVariableProps::VariableType]

      # @see Sentdm::Models::TemplateVariableProps#variable_type
      module VariableType
        extend Sentdm::Internal::Type::Enum

        TEXT = :text
        LINK = :link
        IMAGE = :image
        FILE = :file

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
