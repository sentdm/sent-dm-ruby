# typed: strong

module Sentdm
  module Models
    module Channels
      class MarketReplaceNumbersParams < Sentdm::Internal::Type::BaseModel
        extend Sentdm::Internal::Type::RequestParameters::Converter
        include Sentdm::Internal::Type::RequestParameters

        OrHash =
          T.type_alias do
            T.any(
              Sentdm::Channels::MarketReplaceNumbersParams,
              Sentdm::Internal::AnyHash
            )
          end

        sig { returns(String) }
        attr_accessor :channel

        sig { returns(String) }
        attr_accessor :country

        sig { returns(String) }
        attr_accessor :type

        # The numbers, one entry per area code, e.g. [{"area_code": "415", "quantity": 2},
        # {"quantity": 1}]. quantity defaults to 1, and an entry without area_code means
        # any area code. Required.
        #
        # POST adds them to what the market or campaign already asks for; PATCH replaces
        # that list with them, and has to cover every number already held, since none is
        # ever released. The sum of all quantities must not exceed 49.
        sig { returns(T::Array[Sentdm::Channels::SMSNumberRequest]) }
        attr_accessor :numbers

        # The campaign to add the numbers to, as campaigns[].id reports it. Required on
        # SMS US TEN_DLC, where every number belongs to a campaign; refused on a market
        # without campaigns.
        sig { returns(T.nilable(String)) }
        attr_accessor :campaign_id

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
            channel: String,
            country: String,
            type: String,
            numbers: T::Array[Sentdm::Channels::SMSNumberRequest::OrHash],
            campaign_id: T.nilable(String),
            sandbox: T::Boolean,
            idempotency_key: String,
            x_profile_id: String,
            request_options: Sentdm::RequestOptions::OrHash
          ).returns(T.attached_class)
        end
        def self.new(
          channel:,
          country:,
          type:,
          # The numbers, one entry per area code, e.g. [{"area_code": "415", "quantity": 2},
          # {"quantity": 1}]. quantity defaults to 1, and an entry without area_code means
          # any area code. Required.
          #
          # POST adds them to what the market or campaign already asks for; PATCH replaces
          # that list with them, and has to cover every number already held, since none is
          # ever released. The sum of all quantities must not exceed 49.
          numbers:,
          # The campaign to add the numbers to, as campaigns[].id reports it. Required on
          # SMS US TEN_DLC, where every number belongs to a campaign; refused on a market
          # without campaigns.
          campaign_id: nil,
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
              channel: String,
              country: String,
              type: String,
              numbers: T::Array[Sentdm::Channels::SMSNumberRequest],
              campaign_id: T.nilable(String),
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
