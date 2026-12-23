# typed: strong

module Sentdm
  module Models
    class WebhookSenderProfileConfig < Sentdm::Internal::Type::BaseModel
      OrHash = T.type_alias { T.any(Sentdm::WebhookSenderProfileConfig, Sentdm::Internal::AnyHash) }

      # Keys must be recognized customer event parents. Values are subtype lists.
      sig { returns(T.nilable(T::Hash[Symbol, T::Array[String]])) }
      attr_accessor :event_filters

      sig { returns(T.nilable(T::Array[Sentdm::WebhookSenderProfileConfig::EventType::OrSymbol])) }
      attr_reader :event_types

      sig { params(event_types: T::Array[Sentdm::WebhookSenderProfileConfig::EventType::OrSymbol]).void }
      attr_writer :event_types

      # Request-only, accepted and ignored: the selection sender profile copies of a
      # webhook once received.
      sig do
        params(
          event_filters: T.nilable(T::Hash[Symbol, T::Array[String]]),
          event_types: T::Array[Sentdm::WebhookSenderProfileConfig::EventType::OrSymbol]
        )
          .returns(T.attached_class)
      end
      def self.new(
        # Keys must be recognized customer event parents. Values are subtype lists.
      event_filters: nil,
        event_types: nil
      ); end

      sig do
        override
          .returns(
            {
              event_filters: T.nilable(T::Hash[Symbol, T::Array[String]]),
              event_types: T::Array[Sentdm::WebhookSenderProfileConfig::EventType::OrSymbol]
            }
          )
      end
      def to_hash; end

      module EventType
        extend Sentdm::Internal::Type::Enum

        TaggedSymbol = T.type_alias { T.all(Symbol, Sentdm::WebhookSenderProfileConfig::EventType) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        AGENT = T.let(:agent, Sentdm::WebhookSenderProfileConfig::EventType::TaggedSymbol)
        CALL = T.let(:call, Sentdm::WebhookSenderProfileConfig::EventType::TaggedSymbol)
        CHANNEL = T.let(:channel, Sentdm::WebhookSenderProfileConfig::EventType::TaggedSymbol)
        CONTACT = T.let(:contact, Sentdm::WebhookSenderProfileConfig::EventType::TaggedSymbol)
        LINK = T.let(:link, Sentdm::WebhookSenderProfileConfig::EventType::TaggedSymbol)
        MESSAGE = T.let(:message, Sentdm::WebhookSenderProfileConfig::EventType::TaggedSymbol)
        TEMPLATES = T.let(:templates, Sentdm::WebhookSenderProfileConfig::EventType::TaggedSymbol)

        sig { override.returns(T::Array[Sentdm::WebhookSenderProfileConfig::EventType::TaggedSymbol]) }
        def self.values; end
      end
    end
  end
end
