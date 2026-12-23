# frozen_string_literal: true

module Sentdm
  module Models
    class ChannelsState < Sentdm::Internal::Type::BaseModel
      # @!attribute customer_id
      #   Which customer these channels belong to — the key's own, or the profile named in
      #   x-profile-id.
      #
      #   Same reason the brand carries one: as the response to /v3/channels there is no
      #   other id in the document, and under x-profile-id this is the profile the call
      #   resolved to rather than the caller. Absent when nested inside a sender profile,
      #   whose own id already says whose they are.
      #
      #   @return [String, nil]
      optional :customer_id, String, nil?: true

      # @!attribute mms
      #   One entry per MMS sender. Several senders can share a country. Empty when none.
      #
      #   Appears alongside sms rather than replacing an entry in it: the two are separate
      #   senders on the same number and a caller needs to see both — a market can be live
      #   for SMS while its MMS row is still provisioning, or MMS-incapable entirely
      #   because the market's sender-type SKU does not carry it.
      #
      #   @return [Array<Sentdm::Models::MmsMarket>, nil]
      optional :mms, -> { Sentdm::Internal::Type::ArrayOf[Sentdm::MmsMarket] }

      # @!attribute rcs
      #   An RCS agent as its owner sees it: the order form back, plus where the
      #   submission stands.
      #
      #   Not RcsSenderResponse. That one is the admin projection and carries the pipeline
      #   we track about a customer's request — internalStatus, statusReason, isLaunched —
      #   and the S3 keys behind the assets. None of that is the customer's to read: an
      #   internal status is a note to ourselves, and an S3 key is a storage detail that
      #   would become a contract the moment it was published.
      #
      #   What is here is what the caller sent, in the names it sent them under, plus the
      #   three things only we can answer: the record's id, its status, and the number it
      #   sends from. So a read after a write shows the form as stored rather than as
      #   echoed.
      #
      #   @return [Sentdm::Models::Channels::RcsAgent, Object, nil]
      optional :rcs, union: -> { Sentdm::ChannelsState::Rcs }, nil?: true

      # @!attribute sms
      #
      #   @return [Array<Sentdm::Models::Channels::ChannelMarket>, nil]
      optional :sms, -> { Sentdm::Internal::Type::ArrayOf[Sentdm::Channels::ChannelMarket] }

      # @!attribute voice
      #   The numbers this profile carries phone calls on, one entry per number, or empty
      #   when none. Voice is per number like an SMS market is per country: each number is
      #   its own channel row, turned on and off on its own, and one of them is the line
      #   app-originated calls fall back to.
      #
      #   @return [Array<Sentdm::Models::Channels::VoiceNumber>, nil]
      optional :voice, -> { Sentdm::Internal::Type::ArrayOf[Sentdm::Channels::VoiceNumber] }

      # @!attribute whatsapp
      #   Local WhatsApp status. An active row is ACTIVE. Otherwise, a missing account or
      #   phone number ID means ACTION_NEEDED, and having both means PROVISIONING.
      #
      #   @return [Sentdm::Models::Channels::WhatsappChannel, Object, nil]
      optional :whatsapp, union: -> { Sentdm::ChannelsState::Whatsapp }, nil?: true

      # @!method initialize(customer_id: nil, mms: nil, rcs: nil, sms: nil, voice: nil, whatsapp: nil)
      #   Some parameter documentations has been truncated, see
      #   {Sentdm::Models::ChannelsState} for more details.
      #
      #   The channels a profile sends on. SMS is a list because a profile can send in
      #   several markets; WhatsApp and RCS are single, because a profile has one business
      #   account and one agent.
      #
      #   @param customer_id [String, nil] Which customer these channels belong to — the key's own, or the profile named in
      #
      #   @param mms [Array<Sentdm::Models::MmsMarket>] One entry per MMS sender. Several senders can share a country. Empty when none.
      #
      #   @param rcs [Sentdm::Models::Channels::RcsAgent, Object, nil] An RCS agent as its owner sees it: the order form back, plus where the submissio
      #
      #   @param sms [Array<Sentdm::Models::Channels::ChannelMarket>]
      #
      #   @param voice [Array<Sentdm::Models::Channels::VoiceNumber>] The numbers this profile carries phone calls on, one entry per number, or empty
      #
      #   @param whatsapp [Sentdm::Models::Channels::WhatsappChannel, Object, nil] Local WhatsApp status. An active row is ACTIVE. Otherwise, a missing account or

      # An RCS agent as its owner sees it: the order form back, plus where the
      # submission stands.
      #
      # Not RcsSenderResponse. That one is the admin projection and carries the pipeline
      # we track about a customer's request — internalStatus, statusReason, isLaunched —
      # and the S3 keys behind the assets. None of that is the customer's to read: an
      # internal status is a note to ourselves, and an S3 key is a storage detail that
      # would become a contract the moment it was published.
      #
      # What is here is what the caller sent, in the names it sent them under, plus the
      # three things only we can answer: the record's id, its status, and the number it
      # sends from. So a read after a write shows the form as stored rather than as
      # echoed.
      #
      # @see Sentdm::Models::ChannelsState#rcs
      module Rcs
        extend Sentdm::Internal::Type::Union

        # An RCS agent as its owner sees it: the order form back, plus where the submission stands.
        #             
        # Not RcsSenderResponse. That one is the admin projection and carries the pipeline we
        # track about a customer's request — internalStatus, statusReason,
        # isLaunched — and the S3 keys behind the assets. None of that is the customer's to read: an internal
        # status is a note to ourselves, and an S3 key is a storage detail that would become a contract the moment
        # it was published.
        #             
        # What is here is what the caller sent, in the names it sent them under, plus the three things only we
        # can answer: the record's id, its status, and the number it sends from. So a read after a
        # write shows the form as stored rather than as echoed.
        variant -> { Sentdm::Channels::RcsAgent }

        variant Sentdm::Internal::Type::Unknown

        # @!method self.variants
        #   @return [Array(Sentdm::Models::Channels::RcsAgent, Object)]
      end

      # Local WhatsApp status. An active row is ACTIVE. Otherwise, a missing account or
      # phone number ID means ACTION_NEEDED, and having both means PROVISIONING.
      #
      # @see Sentdm::Models::ChannelsState#whatsapp
      module Whatsapp
        extend Sentdm::Internal::Type::Union

        # Local WhatsApp status. An active row is ACTIVE. Otherwise, a missing account or
        #             phone number ID means ACTION_NEEDED, and having both means PROVISIONING.
        variant -> { Sentdm::Channels::WhatsappChannel }

        variant Sentdm::Internal::Type::Unknown

        # @!method self.variants
        #   @return [Array(Sentdm::Models::Channels::WhatsappChannel, Object)]
      end
    end
  end
end
