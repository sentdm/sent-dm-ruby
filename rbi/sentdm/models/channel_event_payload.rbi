# typed: strong

module Sentdm
  module Models
    class ChannelEventPayload < Sentdm::Internal::Type::BaseModel
      OrHash = T.type_alias { T.any(Sentdm::ChannelEventPayload, Sentdm::Internal::AnyHash) }

      # ISO 3166-1 alpha-2 destination, e.g. XK. An empty string means the source
      # supplied no country, which can occur on rejection, deactivation and WhatsApp
      # events.
      sig { returns(String) }
      attr_accessor :country

      # The account whose market this is, named as on every other family. When an
      # organization receives an event for one of its sender profiles this is the
      # profile, so a reseller compares it with its own id and anything different is one
      # of its profiles. Matches customer_id on GET /v3/channels and the sender
      # profile's id. Together with channel, country, and number_type, it identifies the
      # market.
      sig { returns(T.nilable(String)) }
      attr_reader :account_id

      sig { params(account_id: String).void }
      attr_writer :account_id

      # The channel this market belongs to: sms, whatsapp, or rcs. Never sent — that
      # value belongs to message events, where it names the smart-routing brand rather
      # than a channel that can be provisioned.
      sig { returns(T.nilable(String)) }
      attr_reader :channel

      sig { params(channel: String).void }
      attr_writer :channel

      # What this market has supplied for compliance, in the same shape as GET
      # /v3/channels/sms/{country}/{type}. A US 10DLC market carries its brand and
      # campaign when available, including their inheritance flags. Other markets carry
      # their own documents, without a brand or campaign. When available, brand includes
      # the registration ID and each entry in campaigns includes its campaign ID.
      #
      # Includes supplied tax identifiers and contact details, as on the market read.
      #
      # Omitted when no compliance data is available, including sender release and
      # removal events emitted after the market is deleted or cleared. Within the
      # object, absent documents means they were not read, while an empty list means
      # none were supplied.
      sig { returns(T.nilable(Sentdm::ChannelEventPayload::Compliance::Variants)) }
      attr_accessor :compliance

      # The kind of sender the market uses, for example TEN_DLC, LOCAL, or ALPHANUMERIC.
      # Omitted when the subject has no sender type of its own.
      sig { returns(T.nilable(String)) }
      attr_accessor :number_type

      # Why the market reached this state, as a sentence to show a person: the specific
      # explanation when one was given (a correction explained, a campaign lapse),
      # otherwise what reason_code means for this market. WhatsApp includes a reason
      # only when one was supplied. Use the code when available.
      sig { returns(T.nilable(String)) }
      attr_accessor :reason

      # Why the market is not ACTIVE, as a stable code: an ErrorCodes CHANNEL_xxx value
      # such as CHANNEL_001 (something you owe) or CHANNEL_002 (a correction was
      # requested). The same code the channels resource reports for the market. Switch
      # on this rather than on reason. Omitted while ACTIVE and on WhatsApp events.
      sig { returns(T.nilable(String)) }
      attr_accessor :reason_code

      # The sender itself — a number in E.164, or an alphanumeric sender ID.
      #
      # Always present, and null until a sender exists. The key is on every delivery so
      # a subscriber reads one shape rather than branching on whether the field arrived
      # — the same choice template_id makes on the message payload.
      #
      # It can carry a value at any point in the lifecycle, not only once the market is
      # live: a number ordered and not yet active at the carrier is already known during
      # PROVISIONING, and an alphanumeric sender the customer chose themselves is known
      # before anything is filed. It is null while the market is still waiting on a
      # number, which for a US 10DLC registration is every event up to
      # channel.activated.
      sig { returns(T.nilable(String)) }
      attr_accessor :sender_value

      # Where the market stands: PENDING_REVIEW, ACTION_NEEDED, PROVISIONING, ACTIVE or
      # INACTIVE. PENDING_REVIEW means a registry or a carrier holds it and the wait is
      # theirs; ACTION_NEEDED means it is yours; PROVISIONING means the verdict is in
      # and Sent is acquiring the sender; INACTIVE means it had a working sender and no
      # longer does.
      #
      # Each event name is the transition into one of these, but the two are separate
      # fields and may legitimately differ. A resubmission filed against a market whose
      # sender is already live is channel.submitted carrying ACTIVE: a correction is
      # with the registry and the sender keeps working. Read both.
      sig { returns(T.nilable(String)) }
      attr_reader :status

      sig { params(status: String).void }
      attr_writer :status

      # When the transition happened, in UTC (yyyy-MM-ddTHH:mm:ssZ).
      sig { returns(T.nilable(String)) }
      attr_reader :updated_at

      sig { params(updated_at: String).void }
      attr_writer :updated_at

      # Body of a channel event: where one of the customer's channels stands in
      # provisioning and compliance. Delivered when a milestone moves — a registration
      # filed, a verdict returned, a resubmission asked for, a sender gone live — so a
      # customer's own onboarding UI does not have to poll GET /v3/channels.
      #
      # The subject is one item, never the account. A customer's "SMS channel" has no
      # status; a market does. Country, NumberType and SenderValue name which one, so a
      # customer terminating only to Kosovo never receives an event about US 10DLC.
      #
      # Status is the stable half of the contract. It is the same five-value set GET
      # /v3/channels publishes, computed through the same code, so an event and a read
      # of the same market cannot disagree. A subscriber that reads nothing but the
      # status and the subject fields is a correct subscriber. The sub-type on the
      # envelope names the specific milestone and is additive — that vocabulary comes
      # from registries and carriers, which are parties Sent does not control.
      #
      # Status means provisioning and compliance are complete, not that a send will
      # succeed right now. An account can be suspended, or a destination blocked by a
      # routing rule, without either showing up here. Those are separate surfaces and
      # deliberately not modelled on this payload.
      sig do
        params(
          country: String,
          account_id: String,
          channel: String,
          compliance: T.nilable(T.any(Sentdm::Channels::SuppliedCompliance::OrHash, T.anything)),
          number_type: T.nilable(String),
          reason: T.nilable(String),
          reason_code: T.nilable(String),
          sender_value: T.nilable(String),
          status: String,
          updated_at: String
        )
          .returns(T.attached_class)
      end
      def self.new(
        # ISO 3166-1 alpha-2 destination, e.g. XK. An empty string means the source
      # supplied no country, which can occur on rejection, deactivation and WhatsApp
      # events.
      country:,
        # The account whose market this is, named as on every other family. When an
      # organization receives an event for one of its sender profiles this is the
      # profile, so a reseller compares it with its own id and anything different is one
      # of its profiles. Matches customer_id on GET /v3/channels and the sender
      # profile's id. Together with channel, country, and number_type, it identifies the
      # market.
      account_id: nil,
        # The channel this market belongs to: sms, whatsapp, or rcs. Never sent — that
      # value belongs to message events, where it names the smart-routing brand rather
      # than a channel that can be provisioned.
      channel: nil,
        # What this market has supplied for compliance, in the same shape as GET
      # /v3/channels/sms/{country}/{type}. A US 10DLC market carries its brand and
      # campaign when available, including their inheritance flags. Other markets carry
      # their own documents, without a brand or campaign. When available, brand includes
      # the registration ID and each entry in campaigns includes its campaign ID.
      #
      # Includes supplied tax identifiers and contact details, as on the market read.
      #
      # Omitted when no compliance data is available, including sender release and
      # removal events emitted after the market is deleted or cleared. Within the
      # object, absent documents means they were not read, while an empty list means
      # none were supplied.
      compliance: nil,
        # The kind of sender the market uses, for example TEN_DLC, LOCAL, or ALPHANUMERIC.
      # Omitted when the subject has no sender type of its own.
      number_type: nil,
        # Why the market reached this state, as a sentence to show a person: the specific
      # explanation when one was given (a correction explained, a campaign lapse),
      # otherwise what reason_code means for this market. WhatsApp includes a reason
      # only when one was supplied. Use the code when available.
      reason: nil,
        # Why the market is not ACTIVE, as a stable code: an ErrorCodes CHANNEL_xxx value
      # such as CHANNEL_001 (something you owe) or CHANNEL_002 (a correction was
      # requested). The same code the channels resource reports for the market. Switch
      # on this rather than on reason. Omitted while ACTIVE and on WhatsApp events.
      reason_code: nil,
        # The sender itself — a number in E.164, or an alphanumeric sender ID.
      #
      # Always present, and null until a sender exists. The key is on every delivery so
      # a subscriber reads one shape rather than branching on whether the field arrived
      # — the same choice template_id makes on the message payload.
      #
      # It can carry a value at any point in the lifecycle, not only once the market is
      # live: a number ordered and not yet active at the carrier is already known during
      # PROVISIONING, and an alphanumeric sender the customer chose themselves is known
      # before anything is filed. It is null while the market is still waiting on a
      # number, which for a US 10DLC registration is every event up to
      # channel.activated.
      sender_value: nil,
        # Where the market stands: PENDING_REVIEW, ACTION_NEEDED, PROVISIONING, ACTIVE or
      # INACTIVE. PENDING_REVIEW means a registry or a carrier holds it and the wait is
      # theirs; ACTION_NEEDED means it is yours; PROVISIONING means the verdict is in
      # and Sent is acquiring the sender; INACTIVE means it had a working sender and no
      # longer does.
      #
      # Each event name is the transition into one of these, but the two are separate
      # fields and may legitimately differ. A resubmission filed against a market whose
      # sender is already live is channel.submitted carrying ACTIVE: a correction is
      # with the registry and the sender keeps working. Read both.
      status: nil,
        # When the transition happened, in UTC (yyyy-MM-ddTHH:mm:ssZ).
      updated_at: nil
      ); end

      sig do
        override
          .returns(
            {
              country: String,
              account_id: String,
              channel: String,
              compliance: T.nilable(Sentdm::ChannelEventPayload::Compliance::Variants),
              number_type: T.nilable(String),
              reason: T.nilable(String),
              reason_code: T.nilable(String),
              sender_value: T.nilable(String),
              status: String,
              updated_at: String
            }
          )
      end
      def to_hash; end

      # What this market has supplied for compliance, in the same shape as GET
      # /v3/channels/sms/{country}/{type}. A US 10DLC market carries its brand and
      # campaign when available, including their inheritance flags. Other markets carry
      # their own documents, without a brand or campaign. When available, brand includes
      # the registration ID and each entry in campaigns includes its campaign ID.
      #
      # Includes supplied tax identifiers and contact details, as on the market read.
      #
      # Omitted when no compliance data is available, including sender release and
      # removal events emitted after the market is deleted or cleared. Within the
      # object, absent documents means they were not read, while an empty list means
      # none were supplied.
      module Compliance
        extend Sentdm::Internal::Type::Union

        Variants = T.type_alias { T.nilable(T.any(Sentdm::Channels::SuppliedCompliance, T.anything)) }

        sig { override.returns(T::Array[Sentdm::ChannelEventPayload::Compliance::Variants]) }
        def self.variants; end
      end
    end
  end
end
