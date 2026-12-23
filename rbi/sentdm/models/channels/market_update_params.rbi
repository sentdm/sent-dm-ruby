# typed: strong

module Sentdm
  module Models
    module Channels
      class MarketUpdateParams < Sentdm::Internal::Type::BaseModel
        extend Sentdm::Internal::Type::RequestParameters::Converter
        include Sentdm::Internal::Type::RequestParameters

        OrHash = T.type_alias { T.any(Sentdm::Channels::MarketUpdateParams, Sentdm::Internal::AnyHash) }

        sig { returns(Sentdm::Channels::MarketUpdateParams::Channel::OrSymbol) }
        attr_accessor :channel

        sig { returns(String) }
        attr_accessor :country

        sig { returns(Sentdm::Channels::MarketUpdateParams::Type::OrSymbol) }
        attr_accessor :type

        # The compliance values a market registers with. `brand` and `campaign` apply to
        # US `TEN_DLC`; other markets use keys from their own requirements for answers.
        # Upload files separately.
        sig { returns(T.nilable(Sentdm::Channels::MarketCompliance)) }
        attr_reader :compliance

        sig { params(compliance: Sentdm::Channels::MarketCompliance::OrHash).void }
        attr_writer :compliance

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
            channel: Sentdm::Channels::MarketUpdateParams::Channel::OrSymbol,
            country: String,
            type: Sentdm::Channels::MarketUpdateParams::Type::OrSymbol,
            compliance: Sentdm::Channels::MarketCompliance::OrHash,
            sandbox: T::Boolean,
            idempotency_key: String,
            x_profile_id: String,
            request_options: Sentdm::RequestOptions::OrHash
          )
            .returns(T.attached_class)
        end
        def self.new(
          channel:,
          country:,
          type:,
          # The compliance values a market registers with. `brand` and `campaign` apply to
        # US `TEN_DLC`; other markets use keys from their own requirements for answers.
        # Upload files separately.
        compliance: nil,
          sandbox: nil,
          idempotency_key: nil,
          x_profile_id: nil,
          request_options: {}
        ); end

        sig do
          override
            .returns(
              {
                channel: Sentdm::Channels::MarketUpdateParams::Channel::OrSymbol,
                country: String,
                type: Sentdm::Channels::MarketUpdateParams::Type::OrSymbol,
                compliance: Sentdm::Channels::MarketCompliance,
                sandbox: T::Boolean,
                idempotency_key: String,
                x_profile_id: String,
                request_options: Sentdm::RequestOptions
              }
            )
        end
        def to_hash; end

        module Type
          extend Sentdm::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, Sentdm::Channels::MarketUpdateParams::Type) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          LOCAL = T.let(:LOCAL, Sentdm::Channels::MarketUpdateParams::Type::TaggedSymbol)
          TOLL_FREE = T.let(:TOLL_FREE, Sentdm::Channels::MarketUpdateParams::Type::TaggedSymbol)
          SHORT_CODE = T.let(:SHORT_CODE, Sentdm::Channels::MarketUpdateParams::Type::TaggedSymbol)
          ALPHANUMERIC = T.let(:ALPHANUMERIC, Sentdm::Channels::MarketUpdateParams::Type::TaggedSymbol)
          TEN_DLC = T.let(:TEN_DLC, Sentdm::Channels::MarketUpdateParams::Type::TaggedSymbol)
          MOBILE = T.let(:MOBILE, Sentdm::Channels::MarketUpdateParams::Type::TaggedSymbol)
          TYPE_10_DLC = T.let(:"10DLC", Sentdm::Channels::MarketUpdateParams::Type::TaggedSymbol)

          sig { override.returns(T::Array[Sentdm::Channels::MarketUpdateParams::Type::TaggedSymbol]) }
          def self.values; end
        end

        module Channel
          extend Sentdm::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, Sentdm::Channels::MarketUpdateParams::Channel) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          SMS = T.let(:sms, Sentdm::Channels::MarketUpdateParams::Channel::TaggedSymbol)

          sig { override.returns(T::Array[Sentdm::Channels::MarketUpdateParams::Channel::TaggedSymbol]) }
          def self.values; end
        end
      end
    end
  end
end
