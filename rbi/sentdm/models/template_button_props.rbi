# typed: strong

module Sentdm
  module Models
    class TemplateButtonProps < Sentdm::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Sentdm::TemplateButtonProps, Sentdm::Internal::AnyHash)
        end

      sig { returns(Integer) }
      attr_accessor :active_for

      sig { returns(String) }
      attr_accessor :country_code

      sig { returns(String) }
      attr_accessor :offer_code

      sig { returns(String) }
      attr_accessor :phone_number

      # For QUICK_REPLY, use custom or pre-configured.
      sig { returns(String) }
      attr_accessor :quick_reply_type

      # The button's label. Required for every button type, and capped at
      # TemplateContentLimits.MaxButtonTextLength (25) characters.
      #
      # Meta accepts only static text here, so a label is refused when it contains a
      # {{...}} variable placeholder, a newline, an emoji, or WhatsApp formatting markup
      # (\*, \_, ~) — enforced by ApplyButtonLabelContentRules in
      # TemplateButtonValidator. Meta reports all four as one error: "Buttons can't have
      # any variables, newlines, emojis, or formatting characters."
      #
      # AUTHENTICATION OTP buttons are the exception: Meta auto-localizes their label
      # from the template language, and the converter drops whatever text was sent.
      sig { returns(String) }
      attr_accessor :text

      # An HTTP or HTTPS address. Static URLs have no variables. A dynamic URL ends in
      # its single variable placeholder.
      sig { returns(String) }
      attr_accessor :url

      # For URL, use static or dynamic.
      sig { returns(String) }
      attr_accessor :url_type

      # Variables embedded in a dynamic URL button (only when UrlType = dynamic). Count
      # is capped by TemplateContentLimits.MaxUrlButtonVariables; the placeholder must
      # appear at the end of Url (validated in TemplateDefinitionValidator).
      sig { returns(T::Array[Sentdm::TemplateVariable]) }
      attr_accessor :variables

      sig { returns(T.nilable(String)) }
      attr_accessor :autofill_text

      sig { returns(T.nilable(String)) }
      attr_accessor :otp_type

      sig { returns(T.nilable(String)) }
      attr_accessor :package_name

      sig { returns(T.nilable(String)) }
      attr_accessor :signature_hash

      # Except for OTP, include text. QUICK_REPLY needs quickReplyType, PHONE_NUMBER
      # needs countryCode and phoneNumber, COPY_CODE needs offerCode, VOICE_CALL needs
      # activeFor, and URL needs urlType and url. A dynamic URL needs one trailing
      # variable.
      sig do
        params(
          active_for: Integer,
          country_code: String,
          offer_code: String,
          phone_number: String,
          quick_reply_type: String,
          text: String,
          url: String,
          url_type: String,
          variables: T::Array[Sentdm::TemplateVariable::OrHash],
          autofill_text: T.nilable(String),
          otp_type: T.nilable(String),
          package_name: T.nilable(String),
          signature_hash: T.nilable(String)
        ).returns(T.attached_class)
      end
      def self.new(
        active_for:,
        country_code:,
        offer_code:,
        phone_number:,
        # For QUICK_REPLY, use custom or pre-configured.
        quick_reply_type:,
        # The button's label. Required for every button type, and capped at
        # TemplateContentLimits.MaxButtonTextLength (25) characters.
        #
        # Meta accepts only static text here, so a label is refused when it contains a
        # {{...}} variable placeholder, a newline, an emoji, or WhatsApp formatting markup
        # (\*, \_, ~) — enforced by ApplyButtonLabelContentRules in
        # TemplateButtonValidator. Meta reports all four as one error: "Buttons can't have
        # any variables, newlines, emojis, or formatting characters."
        #
        # AUTHENTICATION OTP buttons are the exception: Meta auto-localizes their label
        # from the template language, and the converter drops whatever text was sent.
        text:,
        # An HTTP or HTTPS address. Static URLs have no variables. A dynamic URL ends in
        # its single variable placeholder.
        url:,
        # For URL, use static or dynamic.
        url_type:,
        # Variables embedded in a dynamic URL button (only when UrlType = dynamic). Count
        # is capped by TemplateContentLimits.MaxUrlButtonVariables; the placeholder must
        # appear at the end of Url (validated in TemplateDefinitionValidator).
        variables:,
        autofill_text: nil,
        otp_type: nil,
        package_name: nil,
        signature_hash: nil
      )
      end

      sig do
        override.returns(
          {
            active_for: Integer,
            country_code: String,
            offer_code: String,
            phone_number: String,
            quick_reply_type: String,
            text: String,
            url: String,
            url_type: String,
            variables: T::Array[Sentdm::TemplateVariable],
            autofill_text: T.nilable(String),
            otp_type: T.nilable(String),
            package_name: T.nilable(String),
            signature_hash: T.nilable(String)
          }
        )
      end
      def to_hash
      end
    end
  end
end
