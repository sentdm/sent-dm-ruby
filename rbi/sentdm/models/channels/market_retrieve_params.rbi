# typed: strong

module Sentdm
  module Models
    module Channels
      class MarketRetrieveParams < Sentdm::Internal::Type::BaseModel
        extend Sentdm::Internal::Type::RequestParameters::Converter
        include Sentdm::Internal::Type::RequestParameters

        OrHash = T.type_alias { T.any(Sentdm::Channels::MarketRetrieveParams, Sentdm::Internal::AnyHash) }

        sig { returns(Sentdm::Channels::MarketRetrieveParams::Channel::OrSymbol) }
        attr_accessor :channel

        sig { returns(String) }
        attr_accessor :country

        sig { returns(Sentdm::Channels::MarketRetrieveParams::Type::OrSymbol) }
        attr_accessor :type

        sig { returns(T.nilable(String)) }
        attr_reader :x_profile_id

        sig { params(x_profile_id: String).void }
        attr_writer :x_profile_id

        sig do
          params(
            channel: Sentdm::Channels::MarketRetrieveParams::Channel::OrSymbol,
            country: String,
            type: Sentdm::Channels::MarketRetrieveParams::Type::OrSymbol,
            x_profile_id: String,
            request_options: Sentdm::RequestOptions::OrHash
          )
            .returns(T.attached_class)
        end
        def self.new(channel:, country:, type:, x_profile_id: nil, request_options: {}); end

        sig do
          override
            .returns(
              {
                channel: Sentdm::Channels::MarketRetrieveParams::Channel::OrSymbol,
                country: String,
                type: Sentdm::Channels::MarketRetrieveParams::Type::OrSymbol,
                x_profile_id: String,
                request_options: Sentdm::RequestOptions
              }
            )
        end
        def to_hash; end

        module Type
          extend Sentdm::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, Sentdm::Channels::MarketRetrieveParams::Type) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          LOCAL = T.let(:LOCAL, Sentdm::Channels::MarketRetrieveParams::Type::TaggedSymbol)
          TOLL_FREE = T.let(:TOLL_FREE, Sentdm::Channels::MarketRetrieveParams::Type::TaggedSymbol)
          SHORT_CODE = T.let(:SHORT_CODE, Sentdm::Channels::MarketRetrieveParams::Type::TaggedSymbol)
          ALPHANUMERIC = T.let(:ALPHANUMERIC, Sentdm::Channels::MarketRetrieveParams::Type::TaggedSymbol)
          TEN_DLC = T.let(:TEN_DLC, Sentdm::Channels::MarketRetrieveParams::Type::TaggedSymbol)
          MOBILE = T.let(:MOBILE, Sentdm::Channels::MarketRetrieveParams::Type::TaggedSymbol)
          TYPE_10_DLC = T.let(:"10DLC", Sentdm::Channels::MarketRetrieveParams::Type::TaggedSymbol)

          sig { override.returns(T::Array[Sentdm::Channels::MarketRetrieveParams::Type::TaggedSymbol]) }
          def self.values; end
        end

        module Channel
          extend Sentdm::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, Sentdm::Channels::MarketRetrieveParams::Channel) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          SMS = T.let(:sms, Sentdm::Channels::MarketRetrieveParams::Channel::TaggedSymbol)

          sig { override.returns(T::Array[Sentdm::Channels::MarketRetrieveParams::Channel::TaggedSymbol]) }
          def self.values; end
        end
      end
    end
  end
end
