# typed: strong

module Sentdm
  module Models
    class TemplateButton < Sentdm::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Sentdm::TemplateButton, Sentdm::Internal::AnyHash)
        end

      # Except for OTP, include text. QUICK_REPLY needs quickReplyType, PHONE_NUMBER
      # needs countryCode and phoneNumber, COPY_CODE needs offerCode, VOICE_CALL needs
      # activeFor, and URL needs urlType and url. A dynamic URL needs one trailing
      # variable.
      sig { returns(Sentdm::TemplateButtonProps) }
      attr_reader :props

      sig { params(props: Sentdm::TemplateButtonProps::OrHash).void }
      attr_writer :props

      # Use QUICK_REPLY, URL, VOICE_CALL, PHONE_NUMBER, COPY_CODE or OTP. Button types
      # are case-sensitive.
      sig { returns(String) }
      attr_accessor :type

      # The button's identifier (1-based index), unique within the template.
      #
      # Omitting it is only safe for a template holding a single button. The field is a
      # non-nullable int, so every button that leaves it out defaults to 0, and two such
      # buttons are refused by the unique-id rule ("Button IDs must be unique"). Number
      # them from 1 in the order they should appear — order matters on RCS, where only
      # the first four buttons render.
      sig { returns(T.nilable(Integer)) }
      attr_reader :id

      sig { params(id: Integer).void }
      attr_writer :id

      # Interactive button in a message template
      sig do
        params(
          props: Sentdm::TemplateButtonProps::OrHash,
          type: String,
          id: Integer
        ).returns(T.attached_class)
      end
      def self.new(
        # Except for OTP, include text. QUICK_REPLY needs quickReplyType, PHONE_NUMBER
        # needs countryCode and phoneNumber, COPY_CODE needs offerCode, VOICE_CALL needs
        # activeFor, and URL needs urlType and url. A dynamic URL needs one trailing
        # variable.
        props:,
        # Use QUICK_REPLY, URL, VOICE_CALL, PHONE_NUMBER, COPY_CODE or OTP. Button types
        # are case-sensitive.
        type:,
        # The button's identifier (1-based index), unique within the template.
        #
        # Omitting it is only safe for a template holding a single button. The field is a
        # non-nullable int, so every button that leaves it out defaults to 0, and two such
        # buttons are refused by the unique-id rule ("Button IDs must be unique"). Number
        # them from 1 in the order they should appear — order matters on RCS, where only
        # the first four buttons render.
        id: nil
      )
      end

      sig do
        override.returns(
          { props: Sentdm::TemplateButtonProps, type: String, id: Integer }
        )
      end
      def to_hash
      end
    end
  end
end
