# typed: strong

module Sentdm
  module Models
    module Voice
      class CallRecordParams < Sentdm::Internal::Type::BaseModel
        extend Sentdm::Internal::Type::RequestParameters::Converter
        include Sentdm::Internal::Type::RequestParameters

        OrHash =
          T.type_alias do
            T.any(Sentdm::Voice::CallRecordParams, Sentdm::Internal::AnyHash)
          end

        sig { returns(String) }
        attr_accessor :id

        # start or stop, trimmed and matched ignoring case.
        sig { returns(T.nilable(String)) }
        attr_reader :action

        sig { params(action: String).void }
        attr_writer :action

        # Set to true to simulate this change. Validation can read live data. Rate limits
        # and replay handling still apply.
        sig { returns(T.nilable(T::Boolean)) }
        attr_reader :sandbox

        sig { params(sandbox: T::Boolean).void }
        attr_writer :sandbox

        sig { returns(T.nilable(String)) }
        attr_reader :idempotency_key

        sig { params(idempotency_key: String).void }
        attr_writer :idempotency_key

        sig { returns(T.nilable(String)) }
        attr_reader :x_profile_id

        sig { params(x_profile_id: String).void }
        attr_writer :x_profile_id

        sig do
          params(
            id: String,
            action: String,
            sandbox: T::Boolean,
            idempotency_key: String,
            x_profile_id: String,
            request_options: Sentdm::RequestOptions::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          id:,
          # start or stop, trimmed and matched ignoring case.
          action: nil,
          # Set to true to simulate this change. Validation can read live data. Rate limits
          # and replay handling still apply.
          sandbox: nil,
          idempotency_key: nil,
          x_profile_id: nil,
          request_options: {}
        )
        end

        sig do
          override.returns(
            {
              id: String,
              action: String,
              sandbox: T::Boolean,
              idempotency_key: String,
              x_profile_id: String,
              request_options: Sentdm::RequestOptions
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end
