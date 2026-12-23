# frozen_string_literal: true

module Sentdm
  module Models
    class TemplateButtonProps < Sentdm::Internal::Type::BaseModel
      # @!attribute active_for
      #
      #   @return [Integer, nil]
      optional :active_for, Integer, api_name: :activeFor

      # @!attribute autofill_text
      #
      #   @return [String, nil]
      optional :autofill_text, String, api_name: :autofillText, nil?: true

      # @!attribute country_code
      #
      #   @return [String, nil]
      optional :country_code, String, api_name: :countryCode

      # @!attribute offer_code
      #
      #   @return [String, nil]
      optional :offer_code, String, api_name: :offerCode

      # @!attribute otp_type
      #
      #   @return [String, nil]
      optional :otp_type, String, api_name: :otpType, nil?: true

      # @!attribute package_name
      #
      #   @return [String, nil]
      optional :package_name, String, api_name: :packageName, nil?: true

      # @!attribute phone_number
      #
      #   @return [String, nil]
      optional :phone_number, String, api_name: :phoneNumber

      # @!attribute quick_reply_type
      #
      #   @return [String, nil]
      optional :quick_reply_type, String, api_name: :quickReplyType

      # @!attribute signature_hash
      #
      #   @return [String, nil]
      optional :signature_hash, String, api_name: :signatureHash, nil?: true

      # @!attribute text
      #   The button's label. Required for every button type, and capped at
      #   TemplateContentLimits.MaxButtonTextLength (25) characters.
      #
      #   Meta accepts only static text here, so a label is refused when it contains a
      #   {{...}} variable placeholder, a newline, an emoji, or WhatsApp formatting markup
      #   (\*, \_, ~) — enforced by ApplyButtonLabelContentRules in
      #   TemplateButtonValidator. Meta reports all four as one error: "Buttons can't have
      #   any variables, newlines, emojis, or formatting characters."
      #
      #   AUTHENTICATION OTP buttons are the exception: Meta auto-localizes their label
      #   from the template language, and the converter drops whatever text was sent.
      #
      #   @return [String, nil]
      optional :text, String

      # @!attribute url
      #   Static URLs have no variables. A dynamic URL ends in its single variable
      #   placeholder.
      #
      #   @return [String, nil]
      optional :url, String

      # @!attribute url_type
      #
      #   @return [String, nil]
      optional :url_type, String, api_name: :urlType

      # @!attribute variables
      #   Variables embedded in a dynamic URL button (only when UrlType = dynamic). Count
      #   is capped by TemplateContentLimits.MaxUrlButtonVariables; the placeholder must
      #   appear at the end of Url (validated in TemplateDefinitionValidator).
      #
      #   @return [Array<Sentdm::Models::TemplateVariable>, nil]
      optional :variables, -> { Sentdm::Internal::Type::ArrayOf[Sentdm::TemplateVariable] }

      # @!method initialize(active_for: nil, autofill_text: nil, country_code: nil, offer_code: nil, otp_type: nil, package_name: nil, phone_number: nil, quick_reply_type: nil, signature_hash: nil, text: nil, url: nil, url_type: nil, variables: nil)
      #   Some parameter documentations has been truncated, see
      #   {Sentdm::Models::TemplateButtonProps} for more details.
      #
      #   @param active_for [Integer]
      #
      #   @param autofill_text [String, nil]
      #
      #   @param country_code [String]
      #
      #   @param offer_code [String]
      #
      #   @param otp_type [String, nil]
      #
      #   @param package_name [String, nil]
      #
      #   @param phone_number [String]
      #
      #   @param quick_reply_type [String]
      #
      #   @param signature_hash [String, nil]
      #
      #   @param text [String] The button's label. Required for every button type, and capped at
      #
      #   @param url [String] Static URLs have no variables. A dynamic URL ends in its single variable placeho
      #
      #   @param url_type [String]
      #
      #   @param variables [Array<Sentdm::Models::TemplateVariable>] Variables embedded in a dynamic URL button (only when UrlType = dynamic).
    end
  end
end
