# typed: strong

module Sentdm
  module Models
    class SenderProfile < Sentdm::Internal::Type::BaseModel
      OrHash = T.type_alias { T.any(Sentdm::SenderProfile, Sentdm::Internal::AnyHash) }

      sig { returns(T.nilable(String)) }
      attr_reader :id

      sig { params(id: String).void }
      attr_writer :id

      # Why no agent was made from agent_template_id, when the profile was created and
      # the agent could not be: the profile stands, and the agent can be made with POST
      # /v3/agents and template_id.
      sig { returns(T.nilable(String)) }
      attr_accessor :agent_error

      # The draft agent made from agent_template_id when the profile was created. Only
      # on that answer, and left out when none was asked for.
      sig { returns(T.nilable(String)) }
      attr_accessor :agent_id

      # The API key for this profile.
      #
      # Returned by create and by nothing else. It is shown once; a read that repeated
      # it would turn every profile list into a credential dump and put the key into any
      # log or cache that keeps a response body.
      #
      # Omitted rather than null on a read. A key field that is always present and
      # always empty suggests it could be populated, which is an invitation to populate
      # it; absent says there is nothing to look for. Doing it with a serializer
      # condition rather than a second response type keeps create and read on one shape,
      # which is what stops them drifting.
      sig { returns(T.nilable(String)) }
      attr_accessor :api_key

      # inherit: true for organization billing. False for both profile-only billing and
      # profile billing with organization fallback.
      sig { returns(T.nilable(Sentdm::SenderProfile::Billing::Variants)) }
      attr_accessor :billing

      # The channels a profile sends on. SMS is a list because a profile can send in
      # several markets; WhatsApp and RCS are single, because a profile has one business
      # account and one agent.
      sig { returns(T.nilable(Sentdm::SenderProfile::Channels::Variants)) }
      attr_accessor :channels

      # Brand, campaign, and compliance documents lifted from all SMS markets to the
      # profile root, so a caller finds everything in one place rather than walking
      # channels.sms[n].compliance. Per-market compliance is always null in profile
      # responses after the lift. Profile lists can include brands and campaigns but
      # omit documents.
      sig { returns(T.nilable(Sentdm::SenderProfile::Compliance::Variants)) }
      attr_accessor :compliance

      sig { returns(T.nilable(Time)) }
      attr_reader :created_at

      sig { params(created_at: Time).void }
      attr_writer :created_at

      sig { returns(T.nilable(String)) }
      attr_accessor :description

      sig { returns(T.nilable(String)) }
      attr_reader :name

      sig { params(name: String).void }
      attr_writer :name

      # Who is notified about this profile's events: ORGANIZATION, SENDER_PROFILE, or
      # ORGANIZATION_AND_SENDER_PROFILE. Always present — a profile that never chose
      # reports as ORGANIZATION, the value a create would send to get the default
      # behaviour.
      sig { returns(T.nilable(String)) }
      attr_accessor :notifications

      sig { returns(T.nilable(String)) }
      attr_accessor :organization_id

      sig { returns(T.nilable(String)) }
      attr_accessor :short_name

      # A sender profile as the API reports it — the same document the create call
      # accepts, plus the read-only facts it cannot: each market's status and what it
      # still owes.
      #
      # No status at the profile, brand or campaign level. Brand and campaign are
      # identity, and identity has no lifecycle. What has one is the registration of a
      # sender in a market, and the approval of a channel — so status lives there, where
      # it says which specific thing is blocked rather than flattening several answers
      # into one.
      sig do
        params(
          id: String,
          agent_error: T.nilable(String),
          agent_id: T.nilable(String),
          api_key: T.nilable(String),
          billing: T.nilable(T.any(Sentdm::SenderProfileBilling::OrHash, T.anything)),
          channels: T.nilable(T.any(Sentdm::ChannelsState::OrHash, T.anything)),
          compliance: T.nilable(T.any(Sentdm::Channels::SuppliedCompliance::OrHash, T.anything)),
          created_at: Time,
          description: T.nilable(String),
          name: String,
          notifications: T.nilable(String),
          organization_id: T.nilable(String),
          short_name: T.nilable(String)
        )
          .returns(T.attached_class)
      end
      def self.new(
        id: nil,
        # Why no agent was made from agent_template_id, when the profile was created and
      # the agent could not be: the profile stands, and the agent can be made with POST
      # /v3/agents and template_id.
      agent_error: nil,
        # The draft agent made from agent_template_id when the profile was created. Only
      # on that answer, and left out when none was asked for.
      agent_id: nil,
        # The API key for this profile.
      #
      # Returned by create and by nothing else. It is shown once; a read that repeated
      # it would turn every profile list into a credential dump and put the key into any
      # log or cache that keeps a response body.
      #
      # Omitted rather than null on a read. A key field that is always present and
      # always empty suggests it could be populated, which is an invitation to populate
      # it; absent says there is nothing to look for. Doing it with a serializer
      # condition rather than a second response type keeps create and read on one shape,
      # which is what stops them drifting.
      api_key: nil,
        # inherit: true for organization billing. False for both profile-only billing and
      # profile billing with organization fallback.
      billing: nil,
        # The channels a profile sends on. SMS is a list because a profile can send in
      # several markets; WhatsApp and RCS are single, because a profile has one business
      # account and one agent.
      channels: nil,
        # Brand, campaign, and compliance documents lifted from all SMS markets to the
      # profile root, so a caller finds everything in one place rather than walking
      # channels.sms[n].compliance. Per-market compliance is always null in profile
      # responses after the lift. Profile lists can include brands and campaigns but
      # omit documents.
      compliance: nil,
        created_at: nil,
        description: nil,
        name: nil,
        # Who is notified about this profile's events: ORGANIZATION, SENDER_PROFILE, or
      # ORGANIZATION_AND_SENDER_PROFILE. Always present — a profile that never chose
      # reports as ORGANIZATION, the value a create would send to get the default
      # behaviour.
      notifications: nil,
        organization_id: nil,
        short_name: nil
      ); end

      sig do
        override
          .returns(
            {
              id: String,
              agent_error: T.nilable(String),
              agent_id: T.nilable(String),
              api_key: T.nilable(String),
              billing: T.nilable(Sentdm::SenderProfile::Billing::Variants),
              channels: T.nilable(Sentdm::SenderProfile::Channels::Variants),
              compliance: T.nilable(Sentdm::SenderProfile::Compliance::Variants),
              created_at: Time,
              description: T.nilable(String),
              name: String,
              notifications: T.nilable(String),
              organization_id: T.nilable(String),
              short_name: T.nilable(String)
            }
          )
      end
      def to_hash; end

      # inherit: true for organization billing. False for both profile-only billing and
      # profile billing with organization fallback.
      module Billing
        extend Sentdm::Internal::Type::Union

        Variants = T.type_alias { T.nilable(T.any(Sentdm::SenderProfileBilling, T.anything)) }

        sig { override.returns(T::Array[Sentdm::SenderProfile::Billing::Variants]) }
        def self.variants; end
      end

      # The channels a profile sends on. SMS is a list because a profile can send in
      # several markets; WhatsApp and RCS are single, because a profile has one business
      # account and one agent.
      module Channels
        extend Sentdm::Internal::Type::Union

        Variants = T.type_alias { T.nilable(T.any(Sentdm::ChannelsState, T.anything)) }

        sig { override.returns(T::Array[Sentdm::SenderProfile::Channels::Variants]) }
        def self.variants; end
      end

      # Brand, campaign, and compliance documents lifted from all SMS markets to the
      # profile root, so a caller finds everything in one place rather than walking
      # channels.sms[n].compliance. Per-market compliance is always null in profile
      # responses after the lift. Profile lists can include brands and campaigns but
      # omit documents.
      module Compliance
        extend Sentdm::Internal::Type::Union

        Variants = T.type_alias { T.nilable(T.any(Sentdm::Channels::SuppliedCompliance, T.anything)) }

        sig { override.returns(T::Array[Sentdm::SenderProfile::Compliance::Variants]) }
        def self.variants; end
      end
    end
  end
end
