# typed: strong

module Sentdm
  module Models
    module Voice
      class CallRecordParams < Sentdm::Internal::Type::BaseModel
        extend Sentdm::Internal::Type::RequestParameters::Converter
        include Sentdm::Internal::Type::RequestParameters

        OrHash = T.type_alias { T.any(Sentdm::Voice::CallRecordParams, Sentdm::Internal::AnyHash) }

        sig { returns(String) }
        attr_accessor :id

        # start or stop, trimmed and matched ignoring case.
        sig { returns(T.nilable(Sentdm::Voice::CallRecordParams::Action::OrSymbol)) }
        attr_reader :action

        sig { params(action: Sentdm::Voice::CallRecordParams::Action::OrSymbol).void }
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
            action: Sentdm::Voice::CallRecordParams::Action::OrSymbol,
            sandbox: T::Boolean,
            idempotency_key: String,
            x_profile_id: String,
            request_options: Sentdm::RequestOptions::OrHash
          )
            .returns(T.attached_class)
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
        ); end

        sig do
          override
            .returns(
              {
                id: String,
                action: Sentdm::Voice::CallRecordParams::Action::OrSymbol,
                sandbox: T::Boolean,
                idempotency_key: String,
                x_profile_id: String,
                request_options: Sentdm::RequestOptions
              }
            )
        end
        def to_hash; end

        # start or stop, trimmed and matched ignoring case.
        module Action
          extend Sentdm::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, Sentdm::Voice::CallRecordParams::Action) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          START = T.let(:start, Sentdm::Voice::CallRecordParams::Action::TaggedSymbol)
          STOP = T.let(:stop, Sentdm::Voice::CallRecordParams::Action::TaggedSymbol)

          sig { override.returns(T::Array[Sentdm::Voice::CallRecordParams::Action::TaggedSymbol]) }
          def self.values; end
        end
      end
    end
  end
end
