# typed: strong

module Sentdm
  module Models
    class SenderProfileCreateParams < Sentdm::Internal::Type::BaseModel
      extend Sentdm::Internal::Type::RequestParameters::Converter
      include Sentdm::Internal::Type::RequestParameters

      OrHash = T.type_alias { T.any(Sentdm::SenderProfileCreateParams, Sentdm::Internal::AnyHash) }

      # One of the organization's agent templates (GET /v3/agents/templates with the
      # organization's key) to make an agent from on the new profile as soon as it
      # exists. The agent is a draft with the template's definition; give it the
      # profile's numbers and activate it through /v3/agents with the profile's
      # x-profile-id. Agents must be enabled for the organization. A sender profile's
      # own template cannot be used: it is that profile's alone.
      sig { returns(T.nilable(String)) }
      attr_accessor :agent_template_id

      # Who pays for what this profile sends. { "inherit": true } bills the
      # organization; { "inherit": false } (or an empty block) bills the profile only.
      # Omitting the block bills the profile first, with the organization covering what
      # the profile's balance cannot. Reads report that default as { "inherit": false };
      # GET /v3/me reports it in settings.billing_model.
      sig { returns(T.nilable(T.any(Sentdm::SenderProfileBillingRequest, T.anything))) }
      attr_accessor :billing

      # The channels the profile sends on. Each is independently the profile's own or
      # absent — none can be inherited, so none carries a mode and presence is the whole
      # of the request.
      #
      # A profile can send SMS in several markets, but create takes one — the market it
      # starts in. Further markets are added through POST /v3/channels/sms with
      # x-profile-id, and a read returns them all as a list. Create stays singular
      # permanently rather than being a list that accepts one entry: the constraint is
      # in the type, and there is no later widening to break the contract.
      sig { returns(T.nilable(T.any(Sentdm::SenderProfileChannels, T.anything))) }
      attr_accessor :channels

      # The compliance values a market registers with. `brand` and `campaign` apply to
      # US `TEN_DLC`; other markets use keys from their own requirements for answers.
      # Upload files separately.
      sig { returns(T.nilable(Sentdm::Channels::MarketCompliance)) }
      attr_reader :compliance

      sig { params(compliance: Sentdm::Channels::MarketCompliance::OrHash).void }
      attr_writer :compliance

      sig { returns(T.nilable(String)) }
      attr_accessor :description

      # Display name for the profile. Required.
      sig { returns(T.nilable(String)) }
      attr_reader :name

      sig { params(name: String).void }
      attr_writer :name

      # Who is notified about this profile's events: ORGANIZATION, SENDER_PROFILE, or
      # ORGANIZATION_AND_SENDER_PROFILE. Omitting it leaves the profile on the
      # Organization default.
      sig { returns(T.nilable(Sentdm::SenderProfileCreateParams::Notifications::OrSymbol)) }
      attr_accessor :notifications

      # Set to true to simulate this change. Validation can read live data. Rate limits
      # and replay handling still apply.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :sandbox

      sig { params(sandbox: T::Boolean).void }
      attr_writer :sandbox

      # Short name, which is also the SMS sender id — required. 3–11 characters of
      # letters, numbers and spaces, with at least one letter.
      sig { returns(T.nilable(String)) }
      attr_reader :short_name

      sig { params(short_name: String).void }
      attr_writer :short_name

      sig { returns(T.nilable(String)) }
      attr_reader :idempotency_key

      sig { params(idempotency_key: String).void }
      attr_writer :idempotency_key

      sig do
        params(
          agent_template_id: T.nilable(String),
          billing: T.nilable(T.any(Sentdm::SenderProfileBillingRequest::OrHash, T.anything)),
          channels: T.nilable(T.any(Sentdm::SenderProfileChannels::OrHash, T.anything)),
          compliance: Sentdm::Channels::MarketCompliance::OrHash,
          description: T.nilable(String),
          name: String,
          notifications: T.nilable(Sentdm::SenderProfileCreateParams::Notifications::OrSymbol),
          sandbox: T::Boolean,
          short_name: String,
          idempotency_key: String,
          request_options: Sentdm::RequestOptions::OrHash
        )
          .returns(T.attached_class)
      end
      def self.new(
        # One of the organization's agent templates (GET /v3/agents/templates with the
      # organization's key) to make an agent from on the new profile as soon as it
      # exists. The agent is a draft with the template's definition; give it the
      # profile's numbers and activate it through /v3/agents with the profile's
      # x-profile-id. Agents must be enabled for the organization. A sender profile's
      # own template cannot be used: it is that profile's alone.
      agent_template_id: nil,
        # Who pays for what this profile sends. { "inherit": true } bills the
      # organization; { "inherit": false } (or an empty block) bills the profile only.
      # Omitting the block bills the profile first, with the organization covering what
      # the profile's balance cannot. Reads report that default as { "inherit": false };
      # GET /v3/me reports it in settings.billing_model.
      billing: nil,
        # The channels the profile sends on. Each is independently the profile's own or
      # absent — none can be inherited, so none carries a mode and presence is the whole
      # of the request.
      #
      # A profile can send SMS in several markets, but create takes one — the market it
      # starts in. Further markets are added through POST /v3/channels/sms with
      # x-profile-id, and a read returns them all as a list. Create stays singular
      # permanently rather than being a list that accepts one entry: the constraint is
      # in the type, and there is no later widening to break the contract.
      channels: nil,
        # The compliance values a market registers with. `brand` and `campaign` apply to
      # US `TEN_DLC`; other markets use keys from their own requirements for answers.
      # Upload files separately.
      compliance: nil,
        description: nil,
        # Display name for the profile. Required.
      name: nil,
        # Who is notified about this profile's events: ORGANIZATION, SENDER_PROFILE, or
      # ORGANIZATION_AND_SENDER_PROFILE. Omitting it leaves the profile on the
      # Organization default.
      notifications: nil,
        # Set to true to simulate this change. Validation can read live data. Rate limits
      # and replay handling still apply.
      sandbox: nil,
        # Short name, which is also the SMS sender id — required. 3–11 characters of
      # letters, numbers and spaces, with at least one letter.
      short_name: nil,
        idempotency_key: nil,
        request_options: {}
      ); end

      sig do
        override
          .returns(
            {
              agent_template_id: T.nilable(String),
              billing: T.nilable(T.any(Sentdm::SenderProfileBillingRequest, T.anything)),
              channels: T.nilable(T.any(Sentdm::SenderProfileChannels, T.anything)),
              compliance: Sentdm::Channels::MarketCompliance,
              description: T.nilable(String),
              name: String,
              notifications: T.nilable(Sentdm::SenderProfileCreateParams::Notifications::OrSymbol),
              sandbox: T::Boolean,
              short_name: String,
              idempotency_key: String,
              request_options: Sentdm::RequestOptions
            }
          )
      end
      def to_hash; end

      # Who pays for what this profile sends. { "inherit": true } bills the
      # organization; { "inherit": false } (or an empty block) bills the profile only.
      # Omitting the block bills the profile first, with the organization covering what
      # the profile's balance cannot. Reads report that default as { "inherit": false };
      # GET /v3/me reports it in settings.billing_model.
      module Billing
        extend Sentdm::Internal::Type::Union

        Variants = T.type_alias { T.nilable(T.any(Sentdm::SenderProfileBillingRequest, T.anything)) }

        sig { override.returns(T::Array[Sentdm::SenderProfileCreateParams::Billing::Variants]) }
        def self.variants; end
      end

      # The channels the profile sends on. Each is independently the profile's own or
      # absent — none can be inherited, so none carries a mode and presence is the whole
      # of the request.
      #
      # A profile can send SMS in several markets, but create takes one — the market it
      # starts in. Further markets are added through POST /v3/channels/sms with
      # x-profile-id, and a read returns them all as a list. Create stays singular
      # permanently rather than being a list that accepts one entry: the constraint is
      # in the type, and there is no later widening to break the contract.
      module Channels
        extend Sentdm::Internal::Type::Union

        Variants = T.type_alias { T.nilable(T.any(Sentdm::SenderProfileChannels, T.anything)) }

        sig { override.returns(T::Array[Sentdm::SenderProfileCreateParams::Channels::Variants]) }
        def self.variants; end
      end

      # Who is notified about this profile's events: ORGANIZATION, SENDER_PROFILE, or
      # ORGANIZATION_AND_SENDER_PROFILE. Omitting it leaves the profile on the
      # Organization default.
      module Notifications
        extend Sentdm::Internal::Type::Enum

        TaggedSymbol = T.type_alias { T.all(Symbol, Sentdm::SenderProfileCreateParams::Notifications) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        ORGANIZATION = T.let(:ORGANIZATION, Sentdm::SenderProfileCreateParams::Notifications::TaggedSymbol)
        SENDER_PROFILE = T.let(:SENDER_PROFILE, Sentdm::SenderProfileCreateParams::Notifications::TaggedSymbol)
        ORGANIZATION_AND_SENDER_PROFILE =
          T.let(:ORGANIZATION_AND_SENDER_PROFILE, Sentdm::SenderProfileCreateParams::Notifications::TaggedSymbol)

        sig { override.returns(T::Array[Sentdm::SenderProfileCreateParams::Notifications::TaggedSymbol]) }
        def self.values; end
      end
    end
  end
end
