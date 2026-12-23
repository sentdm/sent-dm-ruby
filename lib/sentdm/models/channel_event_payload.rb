# frozen_string_literal: true

module Sentdm
  module Models
    class ChannelEventPayload < Sentdm::Internal::Type::BaseModel
      # @!attribute country
      #   ISO 3166-1 alpha-2 destination, e.g. XK. An empty string means the source
      #   supplied no country, which can occur on rejection, deactivation and WhatsApp
      #   events.
      #
      #   @return [String]
      required :country, String

      # @!attribute account_id
      #   The account whose market this is, named as on every other family. When an
      #   organization receives an event for one of its sender profiles this is the
      #   profile, so a reseller compares it with its own id and anything different is one
      #   of its profiles. Matches customer_id on GET /v3/channels and the sender
      #   profile's id. Together with channel, country, and number_type, it identifies the
      #   market.
      #
      #   @return [String, nil]
      optional :account_id, String

      # @!attribute channel
      #   The channel this market belongs to: sms, whatsapp, or rcs. Never sent — that
      #   value belongs to message events, where it names the smart-routing brand rather
      #   than a channel that can be provisioned.
      #
      #   @return [String, nil]
      optional :channel, String

      # @!attribute compliance
      #   What this market has supplied for compliance, in the same shape as GET
      #   /v3/channels/sms/{country}/{type}. A US 10DLC market carries its brand and
      #   campaign when available, including their inheritance flags. Other markets carry
      #   their own documents, without a brand or campaign. When available, brand includes
      #   the registration ID and each entry in campaigns includes its campaign ID.
      #
      #   Includes supplied tax identifiers and contact details, as on the market read.
      #
      #   Omitted when no compliance data is available, including sender release and
      #   removal events emitted after the market is deleted or cleared. Within the
      #   object, absent documents means they were not read, while an empty list means
      #   none were supplied.
      #
      #   @return [Sentdm::Models::Channels::SuppliedCompliance, Object, nil]
      optional :compliance, union: -> { Sentdm::ChannelEventPayload::Compliance }, nil?: true

      # @!attribute number_type
      #   The kind of sender the market uses, for example TEN_DLC, LOCAL, or ALPHANUMERIC.
      #   Omitted when the subject has no sender type of its own.
      #
      #   @return [String, nil]
      optional :number_type, String, nil?: true

      # @!attribute reason
      #   Why the market reached this state, as a sentence to show a person: the specific
      #   explanation when one was given (a correction explained, a campaign lapse),
      #   otherwise what reason_code means for this market. WhatsApp includes a reason
      #   only when one was supplied. Use the code when available.
      #
      #   @return [String, nil]
      optional :reason, String, nil?: true

      # @!attribute reason_code
      #   Why the market is not ACTIVE, as a stable code: an ErrorCodes CHANNEL_xxx value
      #   such as CHANNEL_001 (something you owe) or CHANNEL_002 (a correction was
      #   requested). The same code the channels resource reports for the market. Switch
      #   on this rather than on reason. Omitted while ACTIVE and on WhatsApp events.
      #
      #   @return [String, nil]
      optional :reason_code, String, nil?: true

      # @!attribute sender_value
      #   The sender itself — a number in E.164, or an alphanumeric sender ID.
      #
      #   Always present, and null until a sender exists. The key is on every delivery so
      #   a subscriber reads one shape rather than branching on whether the field arrived
      #   — the same choice template_id makes on the message payload.
      #
      #   It can carry a value at any point in the lifecycle, not only once the market is
      #   live: a number ordered and not yet active at the carrier is already known during
      #   PROVISIONING, and an alphanumeric sender the customer chose themselves is known
      #   before anything is filed. It is null while the market is still waiting on a
      #   number, which for a US 10DLC registration is every event up to
      #   channel.activated.
      #
      #   @return [String, nil]
      optional :sender_value, String, nil?: true

      # @!attribute status
      #   Where the market stands: PENDING_REVIEW, ACTION_NEEDED, PROVISIONING, ACTIVE or
      #   INACTIVE. PENDING_REVIEW means a registry or a carrier holds it and the wait is
      #   theirs; ACTION_NEEDED means it is yours; PROVISIONING means the verdict is in
      #   and Sent is acquiring the sender; INACTIVE means it had a working sender and no
      #   longer does.
      #
      #   Each event name is the transition into one of these, but the two are separate
      #   fields and may legitimately differ. A resubmission filed against a market whose
      #   sender is already live is channel.submitted carrying ACTIVE: a correction is
      #   with the registry and the sender keeps working. Read both.
      #
      #   @return [String, nil]
      optional :status, String

      # @!attribute updated_at
      #   When the transition happened, in UTC (yyyy-MM-ddTHH:mm:ssZ).
      #
      #   @return [String, nil]
      optional :updated_at, String

      # @!method initialize(country:, account_id: nil, channel: nil, compliance: nil, number_type: nil, reason: nil, reason_code: nil, sender_value: nil, status: nil, updated_at: nil)
      #   Some parameter documentations has been truncated, see
      #   {Sentdm::Models::ChannelEventPayload} for more details.
      #
      #   Body of a channel event: where one of the customer's channels stands in
      #   provisioning and compliance. Delivered when a milestone moves — a registration
      #   filed, a verdict returned, a resubmission asked for, a sender gone live — so a
      #   customer's own onboarding UI does not have to poll GET /v3/channels.
      #
      #   The subject is one item, never the account. A customer's "SMS channel" has no
      #   status; a market does. Country, NumberType and SenderValue name which one, so a
      #   customer terminating only to Kosovo never receives an event about US 10DLC.
      #
      #   Status is the stable half of the contract. It is the same five-value set GET
      #   /v3/channels publishes, computed through the same code, so an event and a read
      #   of the same market cannot disagree. A subscriber that reads nothing but the
      #   status and the subject fields is a correct subscriber. The sub-type on the
      #   envelope names the specific milestone and is additive — that vocabulary comes
      #   from registries and carriers, which are parties Sent does not control.
      #
      #   Status means provisioning and compliance are complete, not that a send will
      #   succeed right now. An account can be suspended, or a destination blocked by a
      #   routing rule, without either showing up here. Those are separate surfaces and
      #   deliberately not modelled on this payload.
      #
      #   @param country [String] ISO 3166-1 alpha-2 destination, e.g. XK. An empty string means the source suppli
      #
      #   @param account_id [String] The account whose market this is, named as on every other family. When an organi
      #
      #   @param channel [String] The channel this market belongs to: sms, whatsapp, or rcs. Never
      #
      #   @param compliance [Sentdm::Models::Channels::SuppliedCompliance, Object, nil] What this market has supplied for compliance, in the same shape as
      #
      #   @param number_type [String, nil] The kind of sender the market uses, for example TEN_DLC, LOCAL, or
      #
      #   @param reason [String, nil] Why the market reached this state, as a sentence to show a person: the specific
      #
      #   @param reason_code [String, nil] Why the market is not ACTIVE, as a stable code: an ErrorCodes CHANNEL_xxx value
      #
      #   @param sender_value [String, nil] The sender itself — a number in E.164, or an alphanumeric sender ID.
      #
      #   @param status [String] Where the market stands: PENDING_REVIEW, ACTION_NEEDED, PROVISIONING,
      #
      #   @param updated_at [String] When the transition happened, in UTC (yyyy-MM-ddTHH:mm:ssZ).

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
      #
      # @see Sentdm::Models::ChannelEventPayload#compliance
      module Compliance
        extend Sentdm::Internal::Type::Union

        # What a market has been given: the identity it registers under, its programme, and any documents attached.
        #             
        # What it does not carry is what the market asks for. That is the subject of
        # GET /v3/compliance/requirements, and it is the same answer for every caller — a description of what
        # a compliance regime wants, not a record of one customer's progress through it. It was reported here as
        # well for a while, which put the same array in six response shapes and left a caller deciding which of two
        # sources to believe.
        #             
        # Present on a list read for markets that register (carrying brand and campaign), but with
        # documents absent — documents are not fetched for a list, because a catalog lookup and a document
        # read per market would multiply across a page. Absent documents is distinct from an empty list:
        # absent says they were not fetched; empty says the market has been given none. The parent object is null
        # only when the market registers with nobody and compliance was not computed — nothing to show at all.
        variant -> { Sentdm::Channels::SuppliedCompliance }

        variant Sentdm::Internal::Type::Unknown

        # @!method self.variants
        #   @return [Array(Sentdm::Models::Channels::SuppliedCompliance, Object)]
      end
    end
  end
end
