# typed: strong

module Sentdm
  module Models
    module Voice
      module Calls
        class ParticipantAddParams < Sentdm::Internal::Type::BaseModel
          extend Sentdm::Internal::Type::RequestParameters::Converter
          include Sentdm::Internal::Type::RequestParameters

          OrHash = T.type_alias { T.any(Sentdm::Voice::Calls::ParticipantAddParams, Sentdm::Internal::AnyHash) }

          sig { returns(String) }
          attr_accessor :id

          # The number shown to a phone participant as the caller, in E.164 format. Must be
          # one of your numbers. The call's owning number when omitted
          sig { returns(T.nilable(String)) }
          attr_accessor :caller_id

          # Set to true to simulate this change. Validation can read live data. Rate limits
          # and replay handling still apply.
          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :sandbox

          sig { params(sandbox: T::Boolean).void }
          attr_writer :sandbox

          # A participant to add to a call
          sig do
            returns(
              T.nilable(
                T.any(
                  Sentdm::Voice::Calls::CallParticipantTarget::UnionMember0,
                  Sentdm::Voice::Calls::CallParticipantTarget::UnionMember1
                )
              )
            )
          end
          attr_reader :to

          sig do
            params(
              to: T.any(
                Sentdm::Voice::Calls::CallParticipantTarget::UnionMember0::OrHash,
                Sentdm::Voice::Calls::CallParticipantTarget::UnionMember1::OrHash
              )
            )
              .void
          end
          attr_writer :to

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
              caller_id: T.nilable(String),
              sandbox: T::Boolean,
              to: T.any(
                Sentdm::Voice::Calls::CallParticipantTarget::UnionMember0::OrHash,
                Sentdm::Voice::Calls::CallParticipantTarget::UnionMember1::OrHash
              ),
              idempotency_key: String,
              x_profile_id: String,
              request_options: Sentdm::RequestOptions::OrHash
            )
              .returns(T.attached_class)
          end
          def self.new(
            id:,
            # The number shown to a phone participant as the caller, in E.164 format. Must be
          # one of your numbers. The call's owning number when omitted
          caller_id: nil,
            # Set to true to simulate this change. Validation can read live data. Rate limits
          # and replay handling still apply.
          sandbox: nil,
            # A participant to add to a call
          to: nil,
            idempotency_key: nil,
            x_profile_id: nil,
            request_options: {}
          ); end

          sig do
            override
              .returns(
                {
                  id: String,
                  caller_id: T.nilable(String),
                  sandbox: T::Boolean,
                  to: T.any(
                    Sentdm::Voice::Calls::CallParticipantTarget::UnionMember0,
                    Sentdm::Voice::Calls::CallParticipantTarget::UnionMember1
                  ),
                  idempotency_key: String,
                  x_profile_id: String,
                  request_options: Sentdm::RequestOptions
                }
              )
          end
          def to_hash; end
        end
      end
    end
  end
end
