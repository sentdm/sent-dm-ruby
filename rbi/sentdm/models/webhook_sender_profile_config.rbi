# typed: strong

module Sentdm
  module Models
    class WebhookSenderProfileConfig < Sentdm::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Sentdm::WebhookSenderProfileConfig, Sentdm::Internal::AnyHash)
        end

      # Keys must be recognized customer event parents. Values are subtype lists.
      sig { returns(T.nilable(T::Hash[Symbol, T::Array[String]])) }
      attr_accessor :event_filters

      sig { returns(T.nilable(T::Array[String])) }
      attr_reader :event_types

      sig { params(event_types: T::Array[String]).void }
      attr_writer :event_types

      # Request-only, accepted and ignored: the selection sender profile copies of a
      # webhook once received.
      sig do
        params(
          event_filters: T.nilable(T::Hash[Symbol, T::Array[String]]),
          event_types: T::Array[String]
        ).returns(T.attached_class)
      end
      def self.new(
        # Keys must be recognized customer event parents. Values are subtype lists.
        event_filters: nil,
        event_types: nil
      )
      end

      sig do
        override.returns(
          {
            event_filters: T.nilable(T::Hash[Symbol, T::Array[String]]),
            event_types: T::Array[String]
          }
        )
      end
      def to_hash
      end
    end
  end
end
