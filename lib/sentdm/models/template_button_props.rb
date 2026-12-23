# frozen_string_literal: true

module Sentdm
  module Models
    class TemplateButtonProps < Sentdm::Internal::Type::BaseModel
      # @!attribute active_for
      #
      #   @return [Integer]
      required :active_for, Integer, api_name: :activeFor

      # @!attribute country_code
      #
      #   @return [String]
      required :country_code, String, api_name: :countryCode

      # @!attribute offer_code
      #
      #   @return [String]
      required :offer_code, String, api_name: :offerCode

      # @!attribute phone_number
      #
      #   @return [String]
      required :phone_number, String, api_name: :phoneNumber

      # @!attribute quick_reply_type
      #   For QUICK_REPLY, use custom or pre-configured.
      #
      #   @return [String]
      required :quick_reply_type, String, api_name: :quickReplyType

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
      #   @return [String]
      required :text, String

      # @!attribute url
      #   An HTTP or HTTPS address. Static URLs have no variables. A dynamic URL ends in
      #   its single variable placeholder.
      #
      #   @return [String]
      required :url, String

      # @!attribute url_type
      #   For URL, use static or dynamic.
      #
      #   @return [String]
      required :url_type, String, api_name: :urlType

      # @!attribute variables
      #   Variables embedded in a dynamic URL button (only when UrlType = dynamic). Count
      #   is capped by TemplateContentLimits.MaxUrlButtonVariables; the placeholder must
      #   appear at the end of Url (validated in TemplateDefinitionValidator).
      #
      #   @return [Array<Sentdm::Models::TemplateVariable>]
      required :variables, -> { Sentdm::Internal::Type::ArrayOf[Sentdm::TemplateVariable] }

      # @!attribute autofill_text
      #
      #   @return [String, nil]
      optional :autofill_text, String, api_name: :autofillText, nil?: true

      # @!attribute otp_type
      #
      #   @return [String, nil]
      optional :otp_type, String, api_name: :otpType, nil?: true

      # @!attribute package_name
      #
      #   @return [String, nil]
      optional :package_name, String, api_name: :packageName, nil?: true

      # @!attribute signature_hash
      #
      #   @return [String, nil]
      optional :signature_hash, String, api_name: :signatureHash, nil?: true

      # @!method initialize(active_for:, country_code:, offer_code:, phone_number:, quick_reply_type:, text:, url:, url_type:, variables:, autofill_text: nil, otp_type: nil, package_name: nil, signature_hash: nil)
      #   Some parameter documentations has been truncated, see
      #   {Sentdm::Models::TemplateButtonProps} for more details.
      #
      #   Except for OTP, include text. QUICK_REPLY needs quickReplyType, PHONE_NUMBER
      #   needs countryCode and phoneNumber, COPY_CODE needs offerCode, VOICE_CALL needs
      #   activeFor, and URL needs urlType and url. A dynamic URL needs one trailing
      #   variable.
      #
      #   @param active_for [Integer]
      #
      #   @param country_code [String]
      #
      #   @param offer_code [String]
      #
      #   @param phone_number [String]
      #
      #   @param quick_reply_type [String] For QUICK_REPLY, use custom or pre-configured.
      #
      #   @param text [String] The button's label. Required for every button type, and capped at
      #
      #   @param url [String] An HTTP or HTTPS address. Static URLs have no variables. A dynamic URL ends in i
      #
      #   @param url_type [String] For URL, use static or dynamic.
      #
      #   @param variables [Array<Sentdm::Models::TemplateVariable>] Variables embedded in a dynamic URL button (only when UrlType = dynamic).
      #
      #   @param autofill_text [String, nil]
      #
      #   @param otp_type [String, nil]
      #
      #   @param package_name [String, nil]
      #
      #   @param signature_hash [String, nil]
    end
  end
end
