# frozen_string_literal: true

module Sentdm
  module Models
    # @see Sentdm::Resources::SenderProfiles#create
    class SenderProfileCreateParams < Sentdm::Internal::Type::BaseModel
      extend Sentdm::Internal::Type::RequestParameters::Converter
      include Sentdm::Internal::Type::RequestParameters

      # @!attribute agent_template_id
      #   One of the organization's agent templates (GET /v3/agents/templates with the
      #   organization's key) to make an agent from on the new profile as soon as it
      #   exists. The agent is a draft with the template's definition; give it the
      #   profile's numbers and activate it through /v3/agents with the profile's
      #   x-profile-id. Agents must be enabled for the organization. A sender profile's
      #   own template cannot be used: it is that profile's alone.
      #
      #   @return [String, nil]
      optional :agent_template_id, String, nil?: true

      # @!attribute billing
      #   Who pays for what this profile sends. { "inherit": true } bills the
      #   organization; { "inherit": false } (or an empty block) bills the profile only.
      #   Omitting the block bills the profile first, with the organization covering what
      #   the profile's balance cannot. Reads report that default as { "inherit": false };
      #   GET /v3/me reports it in settings.billing_model.
      #
      #   @return [Sentdm::Models::SenderProfileBillingRequest, Object, nil]
      optional :billing, union: -> { Sentdm::SenderProfileCreateParams::Billing }, nil?: true

      # @!attribute channels
      #   The channels the profile sends on. Each is independently the profile's own or
      #   absent — none can be inherited, so none carries a mode and presence is the whole
      #   of the request.
      #
      #   A profile can send SMS in several markets, but create takes one — the market it
      #   starts in. Further markets are added through POST /v3/channels/sms with
      #   x-profile-id, and a read returns them all as a list. Create stays singular
      #   permanently rather than being a list that accepts one entry: the constraint is
      #   in the type, and there is no later widening to break the contract.
      #
      #   @return [Sentdm::Models::SenderProfileChannels, Object, nil]
      optional :channels, union: -> { Sentdm::SenderProfileCreateParams::Channels }, nil?: true

      # @!attribute compliance
      #   The compliance values a market registers with. `brand` and `campaign` apply to
      #   US `TEN_DLC`; other markets use keys from their own requirements for answers.
      #   Upload files separately.
      #
      #   @return [Sentdm::Models::Channels::MarketCompliance, nil]
      optional :compliance, -> { Sentdm::Channels::MarketCompliance }

      # @!attribute description
      #
      #   @return [String, nil]
      optional :description, String, nil?: true

      # @!attribute name
      #   Display name for the profile. Required.
      #
      #   @return [String, nil]
      optional :name, String

      # @!attribute notifications
      #   Who is notified about this profile's events: ORGANIZATION, SENDER_PROFILE, or
      #   ORGANIZATION_AND_SENDER_PROFILE. Omitting it leaves the profile on the
      #   Organization default.
      #
      #   @return [Symbol, Sentdm::Models::SenderProfileCreateParams::Notifications, nil]
      optional :notifications, enum: -> { Sentdm::SenderProfileCreateParams::Notifications }, nil?: true

      # @!attribute sandbox
      #   Set to true to simulate this change. Validation can read live data. Rate limits
      #   and replay handling still apply.
      #
      #   @return [Boolean, nil]
      optional :sandbox, Sentdm::Internal::Type::Boolean

      # @!attribute short_name
      #   Short name, which is also the SMS sender id — required. 3–11 characters of
      #   letters, numbers and spaces, with at least one letter.
      #
      #   @return [String, nil]
      optional :short_name, String

      # @!attribute idempotency_key
      #
      #   @return [String, nil]
      optional :idempotency_key, String

      # @!method initialize(agent_template_id: nil, billing: nil, channels: nil, compliance: nil, description: nil, name: nil, notifications: nil, sandbox: nil, short_name: nil, idempotency_key: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Sentdm::Models::SenderProfileCreateParams} for more details.
      #
      #   @param agent_template_id [String, nil] One of the organization's agent templates (GET /v3/agents/templates with the org
      #
      #   @param billing [Sentdm::Models::SenderProfileBillingRequest, Object, nil] Who pays for what this profile sends.
      #
      #   @param channels [Sentdm::Models::SenderProfileChannels, Object, nil] The channels the profile sends on. Each is independently the profile's own or ab
      #
      #   @param compliance [Sentdm::Models::Channels::MarketCompliance] The compliance values a market registers with. `brand` and `campaign` apply to U
      #
      #   @param description [String, nil]
      #
      #   @param name [String] Display name for the profile. Required.
      #
      #   @param notifications [Symbol, Sentdm::Models::SenderProfileCreateParams::Notifications, nil] Who is notified about this profile's events: ORGANIZATION, SENDER_PROFILE, or
      #
      #   @param sandbox [Boolean] Set to true to simulate this change. Validation can read live data. Rate limits
      #
      #   @param short_name [String] Short name, which is also the SMS sender id — required. 3–11 characters of lette
      #
      #   @param idempotency_key [String]
      #
      #   @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}]

      # Who pays for what this profile sends. { "inherit": true } bills the
      # organization; { "inherit": false } (or an empty block) bills the profile only.
      # Omitting the block bills the profile first, with the organization covering what
      # the profile's balance cannot. Reads report that default as { "inherit": false };
      # GET /v3/me reports it in settings.billing_model.
      module Billing
        extend Sentdm::Internal::Type::Union

        # Who pays for what a sender profile sends.
        #             
        # Ownership reads the same way as BrandRequest and CampaignRequest:
        # inherit: true is the organization paying; inherit: false (or an empty block) is the
        # profile paying for itself.
        #             
        # An absent block is the one place billing differs from brand and campaign: a profile still has to be
        # paid for, so omitting billing stores ProfileAndOrganizationBilling — the profile pays first
        # and its organization covers what the profile's balance cannot (see
        # ResolveStored). { "name": "..." } stays a complete request.
        #             
        # Billing carries no fields of its own yet, so a profile paying for itself is
        # { "inherit": false } — or an empty block, which means the same. That is thinner than brand and
        # campaign, where supplying data is the act of owning; it becomes ordinary the moment billing gains a
        # contact or a payment method to carry.
        variant -> { Sentdm::SenderProfileBillingRequest }

        variant Sentdm::Internal::Type::Unknown

        # @!method self.variants
        #   @return [Array(Sentdm::Models::SenderProfileBillingRequest, Object)]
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

        # The channels the profile sends on. Each is independently the profile's own or absent — none can be
        # inherited, so none carries a mode and presence is the whole of the request.
        #             
        # A profile can send SMS in several markets, but create takes one — the market it starts in.
        # Further markets are added through POST /v3/channels/sms with x-profile-id, and a read returns
        # them all as a list. Create stays singular permanently rather than being a list that accepts one entry:
        # the constraint is in the type, and there is no later widening to break the contract.
        variant -> { Sentdm::SenderProfileChannels }

        variant Sentdm::Internal::Type::Unknown

        # @!method self.variants
        #   @return [Array(Sentdm::Models::SenderProfileChannels, Object)]
      end

      # Who is notified about this profile's events: ORGANIZATION, SENDER_PROFILE, or
      # ORGANIZATION_AND_SENDER_PROFILE. Omitting it leaves the profile on the
      # Organization default.
      module Notifications
        extend Sentdm::Internal::Type::Enum

        ORGANIZATION = :ORGANIZATION
        SENDER_PROFILE = :SENDER_PROFILE
        ORGANIZATION_AND_SENDER_PROFILE = :ORGANIZATION_AND_SENDER_PROFILE

        # @!method self.values
        #   @return [Array<Symbol>]
      end
    end
  end
end
