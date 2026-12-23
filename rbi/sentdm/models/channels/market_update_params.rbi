# typed: strong

module Sentdm
  module Models
    module Channels
      class MarketUpdateParams < Sentdm::Internal::Type::BaseModel
        extend Sentdm::Internal::Type::RequestParameters::Converter
        include Sentdm::Internal::Type::RequestParameters

        OrHash =
          T.type_alias do
            T.any(
              Sentdm::Channels::MarketUpdateParams,
              Sentdm::Internal::AnyHash
            )
          end

        sig { returns(String) }
        attr_accessor :channel

        sig { returns(String) }
        attr_accessor :country

        sig { returns(String) }
        attr_accessor :type

        # Base for v3 request DTOs. The API key is not bound here:
        # CustomerV3AuthenticationHandler reads it from the headers and endpoints read the
        # customer from the CustomerId claim. An endpoint that takes no input uses
        # FastEndpoints' EmptyRequest, because a request DTO with nothing to bind fails on
        # its first request.
        sig { returns(Sentdm::Channels::MarketUpdateParams::Body) }
        attr_reader :body

        sig do
          params(body: Sentdm::Channels::MarketUpdateParams::Body::OrHash).void
        end
        attr_writer :body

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
            channel: String,
            country: String,
            type: String,
            body: Sentdm::Channels::MarketUpdateParams::Body::OrHash,
            idempotency_key: String,
            x_profile_id: String,
            request_options: Sentdm::RequestOptions::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          channel:,
          country:,
          type:,
          # Base for v3 request DTOs. The API key is not bound here:
          # CustomerV3AuthenticationHandler reads it from the headers and endpoints read the
          # customer from the CustomerId claim. An endpoint that takes no input uses
          # FastEndpoints' EmptyRequest, because a request DTO with nothing to bind fails on
          # its first request.
          body:,
          idempotency_key: nil,
          x_profile_id: nil,
          request_options: {}
        )
        end

        sig do
          override.returns(
            {
              channel: String,
              country: String,
              type: String,
              body: Sentdm::Channels::MarketUpdateParams::Body,
              idempotency_key: String,
              x_profile_id: String,
              request_options: Sentdm::RequestOptions
            }
          )
        end
        def to_hash
        end

        class Body < Sentdm::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Sentdm::Channels::MarketUpdateParams::Body,
                Sentdm::Internal::AnyHash
              )
            end

          # The compliance values a market registers with. `brand` and `campaign` apply to
          # US `TEN_DLC`; other markets use keys from their own requirements for answers.
          # Upload files separately.
          sig { returns(T.nilable(Sentdm::Channels::MarketCompliance)) }
          attr_reader :compliance

          sig do
            params(compliance: Sentdm::Channels::MarketCompliance::OrHash).void
          end
          attr_writer :compliance

          sig { returns(T.nilable(T::Boolean)) }
          attr_reader :sandbox

          sig { params(sandbox: T::Boolean).void }
          attr_writer :sandbox

          # Base for v3 request DTOs. The API key is not bound here:
          # CustomerV3AuthenticationHandler reads it from the headers and endpoints read the
          # customer from the CustomerId claim. An endpoint that takes no input uses
          # FastEndpoints' EmptyRequest, because a request DTO with nothing to bind fails on
          # its first request.
          sig do
            params(
              compliance: Sentdm::Channels::MarketCompliance::OrHash,
              sandbox: T::Boolean
            ).returns(T.attached_class)
          end
          def self.new(
            # The compliance values a market registers with. `brand` and `campaign` apply to
            # US `TEN_DLC`; other markets use keys from their own requirements for answers.
            # Upload files separately.
            compliance: nil,
            sandbox: nil
          )
          end

          sig do
            override.returns(
              {
                compliance: Sentdm::Channels::MarketCompliance,
                sandbox: T::Boolean
              }
            )
          end
          def to_hash
          end
        end
      end
    end
  end
end
