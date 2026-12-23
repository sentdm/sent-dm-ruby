# typed: strong

module Sentdm
  module Models
    class TemplateButtonProps < Sentdm::Internal::Type::BaseModel
      OrHash = T.type_alias { T.any(Sentdm::TemplateButtonProps, Sentdm::Internal::AnyHash) }

      sig { returns(T.nilable(Integer)) }
      attr_reader :active_for

      sig { params(active_for: Integer).void }
      attr_writer :active_for

      sig { returns(T.nilable(String)) }
      attr_accessor :autofill_text

      sig { returns(T.nilable(String)) }
      attr_reader :country_code

      sig { params(country_code: String).void }
      attr_writer :country_code

      sig { returns(T.nilable(String)) }
      attr_reader :offer_code

      sig { params(offer_code: String).void }
      attr_writer :offer_code

      sig { returns(T.nilable(String)) }
      attr_accessor :otp_type

      sig { returns(T.nilable(String)) }
      attr_accessor :package_name

      sig { returns(T.nilable(String)) }
      attr_reader :phone_number

      sig { params(phone_number: String).void }
      attr_writer :phone_number

      sig { returns(T.nilable(Sentdm::TemplateButtonProps::QuickReplyType::OrSymbol)) }
      attr_reader :quick_reply_type

      sig { params(quick_reply_type: Sentdm::TemplateButtonProps::QuickReplyType::OrSymbol).void }
      attr_writer :quick_reply_type

      sig { returns(T.nilable(String)) }
      attr_accessor :signature_hash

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
      sig { returns(T.nilable(String)) }
      attr_reader :text

      sig { params(text: String).void }
      attr_writer :text

      # Static URLs have no variables. A dynamic URL ends in its single variable
      # placeholder.
      sig { returns(T.nilable(String)) }
      attr_reader :url

      sig { params(url: String).void }
      attr_writer :url

      sig { returns(T.nilable(Sentdm::TemplateButtonProps::URLType::OrSymbol)) }
      attr_reader :url_type

      sig { params(url_type: Sentdm::TemplateButtonProps::URLType::OrSymbol).void }
      attr_writer :url_type

      # Variables embedded in a dynamic URL button (only when UrlType = dynamic). Count
      # is capped by TemplateContentLimits.MaxUrlButtonVariables; the placeholder must
      # appear at the end of Url (validated in TemplateDefinitionValidator).
      sig do
        returns(
          T.nilable(
            T::Array[
              T.any(
                Sentdm::TemplateVariable::UnionMember0,
                Sentdm::TemplateVariable::UnionMember1,
                Sentdm::TemplateVariable::UnionMember2
              )
            ]
          )
        )
      end
      attr_reader :variables

      sig do
        params(
          variables: T::Array[
            T.any(
              Sentdm::TemplateVariable::UnionMember0::OrHash,
              Sentdm::TemplateVariable::UnionMember1::OrHash,
              Sentdm::TemplateVariable::UnionMember2::OrHash
            )
          ]
        )
          .void
      end
      attr_writer :variables

      sig do
        params(
          active_for: Integer,
          autofill_text: T.nilable(String),
          country_code: String,
          offer_code: String,
          otp_type: T.nilable(String),
          package_name: T.nilable(String),
          phone_number: String,
          quick_reply_type: Sentdm::TemplateButtonProps::QuickReplyType::OrSymbol,
          signature_hash: T.nilable(String),
          text: String,
          url: String,
          url_type: Sentdm::TemplateButtonProps::URLType::OrSymbol,
          variables: T::Array[
            T.any(
              Sentdm::TemplateVariable::UnionMember0::OrHash,
              Sentdm::TemplateVariable::UnionMember1::OrHash,
              Sentdm::TemplateVariable::UnionMember2::OrHash
            )
          ]
        )
          .returns(T.attached_class)
      end
      def self.new(
        active_for: nil,
        autofill_text: nil,
        country_code: nil,
        offer_code: nil,
        otp_type: nil,
        package_name: nil,
        phone_number: nil,
        quick_reply_type: nil,
        signature_hash: nil,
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
      text: nil,
        # Static URLs have no variables. A dynamic URL ends in its single variable
      # placeholder.
      url: nil,
        url_type: nil,
        # Variables embedded in a dynamic URL button (only when UrlType = dynamic). Count
      # is capped by TemplateContentLimits.MaxUrlButtonVariables; the placeholder must
      # appear at the end of Url (validated in TemplateDefinitionValidator).
      variables: nil
      ); end

      sig do
        override
          .returns(
            {
              active_for: Integer,
              autofill_text: T.nilable(String),
              country_code: String,
              offer_code: String,
              otp_type: T.nilable(String),
              package_name: T.nilable(String),
              phone_number: String,
              quick_reply_type: Sentdm::TemplateButtonProps::QuickReplyType::OrSymbol,
              signature_hash: T.nilable(String),
              text: String,
              url: String,
              url_type: Sentdm::TemplateButtonProps::URLType::OrSymbol,
              variables: T::Array[
                T.any(
                  Sentdm::TemplateVariable::UnionMember0,
                  Sentdm::TemplateVariable::UnionMember1,
                  Sentdm::TemplateVariable::UnionMember2
                )
              ]
            }
          )
      end
      def to_hash; end

      module QuickReplyType
        extend Sentdm::Internal::Type::Enum

        TaggedSymbol = T.type_alias { T.all(Symbol, Sentdm::TemplateButtonProps::QuickReplyType) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        CUSTOM = T.let(:custom, Sentdm::TemplateButtonProps::QuickReplyType::TaggedSymbol)
        PRE_CONFIGURED = T.let(:"pre-configured", Sentdm::TemplateButtonProps::QuickReplyType::TaggedSymbol)

        sig { override.returns(T::Array[Sentdm::TemplateButtonProps::QuickReplyType::TaggedSymbol]) }
        def self.values; end
      end

      module URLType
        extend Sentdm::Internal::Type::Enum

        TaggedSymbol = T.type_alias { T.all(Symbol, Sentdm::TemplateButtonProps::URLType) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        STATIC = T.let(:static, Sentdm::TemplateButtonProps::URLType::TaggedSymbol)
        DYNAMIC = T.let(:dynamic, Sentdm::TemplateButtonProps::URLType::TaggedSymbol)

        sig { override.returns(T::Array[Sentdm::TemplateButtonProps::URLType::TaggedSymbol]) }
        def self.values; end
      end
    end
  end
end
