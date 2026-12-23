# typed: strong

module Sentdm
  module Models
    class MessageChannelOptions < Sentdm::Internal::Type::BaseModel
      OrHash = T.type_alias { T.any(Sentdm::MessageChannelOptions, Sentdm::Internal::AnyHash) }

      # Sender numbers in E.164. Each must be an active sender on your account for this
      # channel. That is account state rather than request shape, so it is decided per
      # message: the request is accepted with 202 and a message naming an unusable
      # number is recorded BLOCKED with error code BUSINESS_029.
      sig { returns(T::Array[String]) }
      attr_accessor :from

      # Recipient country this entry is meant for (ISO 3166-1 alpha-2, e.g. US).
      # Optional. Accepted and stored, not acted on yet.
      sig { returns(T.nilable(String)) }
      attr_accessor :country

      # How to pick a number from From, e.g. sticky or geo. Optional. Accepted and
      # stored, not acted on yet.
      sig { returns(T.nilable(String)) }
      attr_accessor :strategy

      # One entry of a channel's list in Channels, e.g. {"country": "US", "from":
      # ["+15559990002", "+15559990003"], "strategy": "sticky"}.
      sig do
        params(from: T::Array[String], country: T.nilable(String), strategy: T.nilable(String))
          .returns(T.attached_class)
      end
      def self.new(
        # Sender numbers in E.164. Each must be an active sender on your account for this
      # channel. That is account state rather than request shape, so it is decided per
      # message: the request is accepted with 202 and a message naming an unusable
      # number is recorded BLOCKED with error code BUSINESS_029.
      from:,
        # Recipient country this entry is meant for (ISO 3166-1 alpha-2, e.g. US).
      # Optional. Accepted and stored, not acted on yet.
      country: nil,
        # How to pick a number from From, e.g. sticky or geo. Optional. Accepted and
      # stored, not acted on yet.
      strategy: nil
      ); end

      sig { override.returns({from: T::Array[String], country: T.nilable(String), strategy: T.nilable(String)}) }
      def to_hash; end
    end
  end
end
