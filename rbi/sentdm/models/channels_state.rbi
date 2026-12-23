# typed: strong

module Sentdm
  module Models
    class ChannelsState < Sentdm::Internal::Type::BaseModel
      OrHash = T.type_alias { T.any(Sentdm::ChannelsState, Sentdm::Internal::AnyHash) }

      # Which customer these channels belong to — the key's own, or the profile named in
      # x-profile-id.
      #
      # Same reason the brand carries one: as the response to /v3/channels there is no
      # other id in the document, and under x-profile-id this is the profile the call
      # resolved to rather than the caller. Absent when nested inside a sender profile,
      # whose own id already says whose they are.
      sig { returns(T.nilable(String)) }
      attr_accessor :customer_id

      # One entry per MMS sender. Several senders can share a country. Empty when none.
      #
      # Appears alongside sms rather than replacing an entry in it: the two are separate
      # senders on the same number and a caller needs to see both — a market can be live
      # for SMS while its MMS row is still provisioning, or MMS-incapable entirely
      # because the market's sender-type SKU does not carry it.
      sig { returns(T.nilable(T::Array[Sentdm::MmsMarket])) }
      attr_reader :mms

      sig { params(mms: T::Array[Sentdm::MmsMarket::OrHash]).void }
      attr_writer :mms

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
      sig { returns(T.nilable(Sentdm::ChannelsState::Rcs::Variants)) }
      attr_accessor :rcs

      sig { returns(T.nilable(T::Array[Sentdm::Channels::ChannelMarket])) }
      attr_reader :sms

      sig { params(sms: T::Array[Sentdm::Channels::ChannelMarket::OrHash]).void }
      attr_writer :sms

      # The numbers this profile carries phone calls on, one entry per number, or empty
      # when none. Voice is per number like an SMS market is per country: each number is
      # its own channel row, turned on and off on its own, and one of them is the line
      # app-originated calls fall back to.
      sig { returns(T.nilable(T::Array[Sentdm::Channels::VoiceNumber])) }
      attr_reader :voice

      sig { params(voice: T::Array[Sentdm::Channels::VoiceNumber::OrHash]).void }
      attr_writer :voice

      # Local WhatsApp status. An active row is ACTIVE. Otherwise, a missing account or
      # phone number ID means ACTION_NEEDED, and having both means PROVISIONING.
      sig { returns(T.nilable(Sentdm::ChannelsState::Whatsapp::Variants)) }
      attr_accessor :whatsapp

      # The channels a profile sends on. SMS is a list because a profile can send in
      # several markets; WhatsApp and RCS are single, because a profile has one business
      # account and one agent.
      sig do
        params(
          customer_id: T.nilable(String),
          mms: T::Array[Sentdm::MmsMarket::OrHash],
          rcs: T.nilable(T.any(Sentdm::Channels::RcsAgent::OrHash, T.anything)),
          sms: T::Array[Sentdm::Channels::ChannelMarket::OrHash],
          voice: T::Array[Sentdm::Channels::VoiceNumber::OrHash],
          whatsapp: T.nilable(T.any(Sentdm::Channels::WhatsappChannel::OrHash, T.anything))
        )
          .returns(T.attached_class)
      end
      def self.new(
        # Which customer these channels belong to — the key's own, or the profile named in
      # x-profile-id.
      #
      # Same reason the brand carries one: as the response to /v3/channels there is no
      # other id in the document, and under x-profile-id this is the profile the call
      # resolved to rather than the caller. Absent when nested inside a sender profile,
      # whose own id already says whose they are.
      customer_id: nil,
        # One entry per MMS sender. Several senders can share a country. Empty when none.
      #
      # Appears alongside sms rather than replacing an entry in it: the two are separate
      # senders on the same number and a caller needs to see both — a market can be live
      # for SMS while its MMS row is still provisioning, or MMS-incapable entirely
      # because the market's sender-type SKU does not carry it.
      mms: nil,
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
      rcs: nil,
        sms: nil,
        # The numbers this profile carries phone calls on, one entry per number, or empty
      # when none. Voice is per number like an SMS market is per country: each number is
      # its own channel row, turned on and off on its own, and one of them is the line
      # app-originated calls fall back to.
      voice: nil,
        # Local WhatsApp status. An active row is ACTIVE. Otherwise, a missing account or
      # phone number ID means ACTION_NEEDED, and having both means PROVISIONING.
      whatsapp: nil
      ); end

      sig do
        override
          .returns(
            {
              customer_id: T.nilable(String),
              mms: T::Array[Sentdm::MmsMarket],
              rcs: T.nilable(Sentdm::ChannelsState::Rcs::Variants),
              sms: T::Array[Sentdm::Channels::ChannelMarket],
              voice: T::Array[Sentdm::Channels::VoiceNumber],
              whatsapp: T.nilable(Sentdm::ChannelsState::Whatsapp::Variants)
            }
          )
      end
      def to_hash; end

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
      module Rcs
        extend Sentdm::Internal::Type::Union

        Variants = T.type_alias { T.nilable(T.any(Sentdm::Channels::RcsAgent, T.anything)) }

        sig { override.returns(T::Array[Sentdm::ChannelsState::Rcs::Variants]) }
        def self.variants; end
      end

      # Local WhatsApp status. An active row is ACTIVE. Otherwise, a missing account or
      # phone number ID means ACTION_NEEDED, and having both means PROVISIONING.
      module Whatsapp
        extend Sentdm::Internal::Type::Union

        Variants = T.type_alias { T.nilable(T.any(Sentdm::Channels::WhatsappChannel, T.anything)) }

        sig { override.returns(T::Array[Sentdm::ChannelsState::Whatsapp::Variants]) }
        def self.variants; end
      end
    end
  end
end
