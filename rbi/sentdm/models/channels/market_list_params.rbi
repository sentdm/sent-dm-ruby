# typed: strong

module Sentdm
  module Models
    module Channels
      class MarketListParams < Sentdm::Internal::Type::BaseModel
        extend Sentdm::Internal::Type::RequestParameters::Converter
        include Sentdm::Internal::Type::RequestParameters

        OrHash = T.type_alias { T.any(Sentdm::Channels::MarketListParams, Sentdm::Internal::AnyHash) }

        sig { returns(Sentdm::Channels::MarketListParams::Channel::OrSymbol) }
        attr_accessor :channel

        sig { returns(T.nilable(String)) }
        attr_reader :x_profile_id

        sig { params(x_profile_id: String).void }
        attr_writer :x_profile_id

        sig do
          params(
            channel: Sentdm::Channels::MarketListParams::Channel::OrSymbol,
            x_profile_id: String,
            request_options: Sentdm::RequestOptions::OrHash
          )
            .returns(T.attached_class)
        end
        def self.new(channel:, x_profile_id: nil, request_options: {}); end

        sig do
          override
            .returns(
              {
                channel: Sentdm::Channels::MarketListParams::Channel::OrSymbol,
                x_profile_id: String,
                request_options: Sentdm::RequestOptions
              }
            )
        end
        def to_hash; end

        module Channel
          extend Sentdm::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, Sentdm::Channels::MarketListParams::Channel) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          SMS = T.let(:sms, Sentdm::Channels::MarketListParams::Channel::TaggedSymbol)

          sig { override.returns(T::Array[Sentdm::Channels::MarketListParams::Channel::TaggedSymbol]) }
          def self.values; end
        end
      end
    end
  end
end
