# typed: strong

module Sentdm
  module Models
    module Channels
      class MarketListNumbersParams < Sentdm::Internal::Type::BaseModel
        extend Sentdm::Internal::Type::RequestParameters::Converter
        include Sentdm::Internal::Type::RequestParameters

        OrHash = T.type_alias { T.any(Sentdm::Channels::MarketListNumbersParams, Sentdm::Internal::AnyHash) }

        sig { returns(Sentdm::Channels::MarketListNumbersParams::Channel::OrSymbol) }
        attr_accessor :channel

        sig { returns(String) }
        attr_accessor :country

        sig { returns(Sentdm::Channels::MarketListNumbersParams::Type::OrSymbol) }
        attr_accessor :type

        # Only the numbers of this campaign (US TEN_DLC); all of the market's when absent.
        sig { returns(T.nilable(String)) }
        attr_accessor :campaign_id

        sig { returns(T.nilable(String)) }
        attr_reader :x_profile_id

        sig { params(x_profile_id: String).void }
        attr_writer :x_profile_id

        sig do
          params(
            channel: Sentdm::Channels::MarketListNumbersParams::Channel::OrSymbol,
            country: String,
            type: Sentdm::Channels::MarketListNumbersParams::Type::OrSymbol,
            campaign_id: T.nilable(String),
            x_profile_id: String,
            request_options: Sentdm::RequestOptions::OrHash
          )
            .returns(T.attached_class)
        end
        def self.new(
          channel:,
          country:,
          type:,
          # Only the numbers of this campaign (US TEN_DLC); all of the market's when absent.
        campaign_id: nil,
          x_profile_id: nil,
          request_options: {}
        ); end

        sig do
          override
            .returns(
              {
                channel: Sentdm::Channels::MarketListNumbersParams::Channel::OrSymbol,
                country: String,
                type: Sentdm::Channels::MarketListNumbersParams::Type::OrSymbol,
                campaign_id: T.nilable(String),
                x_profile_id: String,
                request_options: Sentdm::RequestOptions
              }
            )
        end
        def to_hash; end

        module Type
          extend Sentdm::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, Sentdm::Channels::MarketListNumbersParams::Type) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          LOCAL = T.let(:LOCAL, Sentdm::Channels::MarketListNumbersParams::Type::TaggedSymbol)
          TOLL_FREE = T.let(:TOLL_FREE, Sentdm::Channels::MarketListNumbersParams::Type::TaggedSymbol)
          SHORT_CODE = T.let(:SHORT_CODE, Sentdm::Channels::MarketListNumbersParams::Type::TaggedSymbol)
          ALPHANUMERIC = T.let(:ALPHANUMERIC, Sentdm::Channels::MarketListNumbersParams::Type::TaggedSymbol)
          TEN_DLC = T.let(:TEN_DLC, Sentdm::Channels::MarketListNumbersParams::Type::TaggedSymbol)
          MOBILE = T.let(:MOBILE, Sentdm::Channels::MarketListNumbersParams::Type::TaggedSymbol)
          TYPE_10_DLC = T.let(:"10DLC", Sentdm::Channels::MarketListNumbersParams::Type::TaggedSymbol)

          sig { override.returns(T::Array[Sentdm::Channels::MarketListNumbersParams::Type::TaggedSymbol]) }
          def self.values; end
        end

        module Channel
          extend Sentdm::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, Sentdm::Channels::MarketListNumbersParams::Channel) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          SMS = T.let(:sms, Sentdm::Channels::MarketListNumbersParams::Channel::TaggedSymbol)

          sig { override.returns(T::Array[Sentdm::Channels::MarketListNumbersParams::Channel::TaggedSymbol]) }
          def self.values; end
        end
      end
    end
  end
end
