# typed: strong

module Sentdm
  module Models
    class MutationRequest < Sentdm::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Sentdm::MutationRequest, Sentdm::Internal::AnyHash)
        end

      # Set to true to simulate this change. Validation can read live data. Rate limits
      # and replay handling still apply.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :sandbox

      sig { params(sandbox: T::Boolean).void }
      attr_writer :sandbox

      # Base request for mutations that support sandbox mode, including DELETE.
      sig { params(sandbox: T::Boolean).returns(T.attached_class) }
      def self.new(
        # Set to true to simulate this change. Validation can read live data. Rate limits
        # and replay handling still apply.
        sandbox: nil
      )
      end

      sig { override.returns({ sandbox: T::Boolean }) }
      def to_hash
      end
    end
  end
end
