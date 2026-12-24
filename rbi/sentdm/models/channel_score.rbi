# typed: strong

module Sentdm
  module Models
    class ChannelScore < Sentdm::Internal::Type::BaseModel
      OrHash =
        T.type_alias { T.any(Sentdm::ChannelScore, Sentdm::Internal::AnyHash) }

      sig { returns(T.nilable(String)) }
      attr_reader :channel

      sig { params(channel: String).void }
      attr_writer :channel

      # Percentage ending in FAILED. Excludes FILTERED, BLOCKED, SCHEDULED and CANCELLED
      # from the denominator.
      sig { returns(T.nilable(Integer)) }
      attr_reader :fail_score

      sig { params(fail_score: Integer).void }
      attr_writer :fail_score

      # Percentage reaching SENT/DELIVERED/READ outbound or RECEIVED inbound. Excludes
      # FILTERED, BLOCKED, SCHEDULED and CANCELLED from the denominator.
      sig { returns(T.nilable(Integer)) }
      attr_reader :success_score

      sig { params(success_score: Integer).void }
      attr_writer :success_score

      sig do
        params(
          channel: String,
          fail_score: Integer,
          success_score: Integer
        ).returns(T.attached_class)
      end
      def self.new(
        channel: nil,
        # Percentage ending in FAILED. Excludes FILTERED, BLOCKED, SCHEDULED and CANCELLED
        # from the denominator.
        fail_score: nil,
        # Percentage reaching SENT/DELIVERED/READ outbound or RECEIVED inbound. Excludes
        # FILTERED, BLOCKED, SCHEDULED and CANCELLED from the denominator.
        success_score: nil
      )
      end

      sig do
        override.returns(
          { channel: String, fail_score: Integer, success_score: Integer }
        )
      end
      def to_hash
      end
    end
  end
end
