# typed: strong

module Sentdm
  module Models
    class MessageSendParams < Sentdm::Internal::Type::BaseModel
      extend Sentdm::Internal::Type::RequestParameters::Converter
      include Sentdm::Internal::Type::RequestParameters

      OrHash = T.type_alias { T.any(Sentdm::MessageSendParams, Sentdm::Internal::AnyHash) }

      # Optional Sent Agent ID to hand this conversation off to. The agent must belong
      # to your account and must not be stopped or archived. Each recipient is enrolled
      # with the agent asynchronously once their message is accepted by the provider
      # (SENT), including when a scheduled message is released, and the agent's
      # configured mode governs routing and wakes. Cancelled, blocked, or failed sends
      # (including carrier failures received before enrollment runs) are not enrolled,
      # and a carrier failure arriving after enrollment ends the newly created instance
      # if no turn has started yet. Transactional sends with agent_id do not count
      # against the agent's spend cap or billing.
      sig { returns(T.nilable(String)) }
      attr_accessor :agent_id

      # Channels to broadcast on, e.g. ["whatsapp", "sms"]. Each channel produces a
      # separate message per recipient. "sent" = auto-detect. Defaults to ["sent"]
      # (auto-detect) if omitted.
      sig { returns(T.nilable(T::Array[Sentdm::MessageSendParams::Channel::OrSymbol])) }
      attr_accessor :channel

      # Which of your own numbers to send from, keyed by channel, each channel holding a
      # list of entries: {"sms": [{"country": "US", "from": ["+12125550000",
      # "+14155550000"]}, {"from": ["+447700800001"]}]}. Any real channel may be a key;
      # sent, which is auto-detect rather than a channel, is rejected. country and
      # strategy are accepted and stored but not acted on yet: every entry's numbers
      # apply to every recipient on that channel.
      #
      # This does not choose channels — Channel does, and the two combine: "channel":
      # ["sms"] with an sms list sends on SMS from those numbers. Each list only narrows
      # which of its own channel's routes may win, so with Channel left at auto-detect a
      # recipient best served by a channel with no list still goes out on it. Routing
      # itself is unchanged: the same rules are scored and ranked the same way, with
      # routes pinned to numbers you did not list removed from the running.
      #
      # Each channel's list is independent: an sms list does not restrict MMS. To choose
      # the numbers a message may go out from as MMS, name them under mms. MMS sends
      # from your SMS numbers, so an mms list may name any of your active SMS numbers
      # whose market carries MMS — the ones listed under mms in your channels.
      #
      # Every number must be an active sender on your account. The request itself is
      # still accepted (202) if one is not — like every other send-time rule, that is
      # decided per message, so each affected message is recorded BLOCKED with error
      # code BUSINESS_029 and reported on GET /v3/messages and the status webhook.
      sig { returns(T.nilable(T::Hash[Symbol, T::Array[Sentdm::MessageChannelOptions]])) }
      attr_accessor :channels

      # Attachments for this send, as publicly fetchable https URLs. Used by the MMS
      # channel and ignored by every other one.
      #
      # Supplying these replaces the media on the template's mms body rather than adding
      # to it, so a template can hold a default creative while a caller still sends
      # something recipient-specific.
      #
      # Their presence is also what makes a message eligible for MMS on an auto-detect
      # send: a message with nothing attached is delivered as SMS, because an MMS with
      # no media is a more expensive text message. For the same reason a send that names
      # mms in channel with nothing attached, here or on the template, is refused with
      # a 400.
      #
      # The recipient's carrier fetches each URL after the send is accepted, so it must
      # stay publicly reachable — a link that expires, or one behind auth, arrives as a
      # failed message.
      sig { returns(T.nilable(T::Array[String])) }
      attr_accessor :media_urls

      # Set to true to simulate this change. Validation can read live data. Rate limits
      # and replay handling still apply.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :sandbox

      sig { params(sandbox: T::Boolean).void }
      attr_writer :sandbox

      # Optional future send time as an ISO-8601 timestamp with an explicit UTC offset,
      # e.g. 2026-10-01T09:00:00+02:00 or 2026-10-01T07:00:00Z. A value without an
      # offset is rejected (400) rather than read in the server's zone. The offset only
      # fixes the instant: it is stored and echoed in UTC as scheduled_at. Omit to send
      # now. Must be at least one minute ahead and at most 30 days ahead. The initial
      # response is QUEUED. A held message becomes SCHEDULED and eligible for
      # asynchronous release at that time. Quiet hours, balance and template approval
      # are evaluated at release, not at acceptance: a message whose time falls inside a
      # recipient's protected quiet-hours window is moved to the next allowed time and a
      # second message.scheduled webhook reports the new scheduled_at.
      sig { returns(T.nilable(Time)) }
      attr_accessor :scheduled_at

      # Subject line for this send, overriding the template's. MMS only; ignored on
      # every other channel. Most handsets render it above the body, some ignore it
      # entirely.
      sig { returns(T.nilable(String)) }
      attr_accessor :subject

      # Supply exactly one of template and text. Identify a template by exactly one of
      # id, slug or name.
      sig { returns(T.nilable(T.any(Sentdm::TemplateRef, T.anything))) }
      attr_accessor :template

      # Plain-text (free-form) message body. Provide either Template or this.
      sig { returns(T.nilable(String)) }
      attr_accessor :text

      # Recipient numbers that can be normalized to E.164. Responses can echo the input
      # without a leading plus.
      sig { returns(T.nilable(T::Array[String])) }
      attr_reader :to

      sig { params(to: T::Array[String]).void }
      attr_writer :to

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
          agent_id: T.nilable(String),
          channel: T.nilable(T::Array[Sentdm::MessageSendParams::Channel::OrSymbol]),
          channels: T.nilable(T::Hash[Symbol, T::Array[Sentdm::MessageChannelOptions::OrHash]]),
          media_urls: T.nilable(T::Array[String]),
          sandbox: T::Boolean,
          scheduled_at: T.nilable(Time),
          subject: T.nilable(String),
          template: T.nilable(T.any(Sentdm::TemplateRef::OrHash, T.anything)),
          text: T.nilable(String),
          to: T::Array[String],
          idempotency_key: String,
          x_profile_id: String,
          request_options: Sentdm::RequestOptions::OrHash
        )
          .returns(T.attached_class)
      end
      def self.new(
        # Optional Sent Agent ID to hand this conversation off to. The agent must belong
      # to your account and must not be stopped or archived. Each recipient is enrolled
      # with the agent asynchronously once their message is accepted by the provider
      # (SENT), including when a scheduled message is released, and the agent's
      # configured mode governs routing and wakes. Cancelled, blocked, or failed sends
      # (including carrier failures received before enrollment runs) are not enrolled,
      # and a carrier failure arriving after enrollment ends the newly created instance
      # if no turn has started yet. Transactional sends with agent_id do not count
      # against the agent's spend cap or billing.
      agent_id: nil,
        # Channels to broadcast on, e.g. ["whatsapp", "sms"]. Each channel produces a
      # separate message per recipient. "sent" = auto-detect. Defaults to ["sent"]
      # (auto-detect) if omitted.
      channel: nil,
        # Which of your own numbers to send from, keyed by channel, each channel holding a
      # list of entries: {"sms": [{"country": "US", "from": ["+12125550000",
      # "+14155550000"]}, {"from": ["+447700800001"]}]}. Any real channel may be a key;
      # sent, which is auto-detect rather than a channel, is rejected. country and
      # strategy are accepted and stored but not acted on yet: every entry's numbers
      # apply to every recipient on that channel.
      #
      # This does not choose channels — Channel does, and the two combine: "channel":
      # ["sms"] with an sms list sends on SMS from those numbers. Each list only narrows
      # which of its own channel's routes may win, so with Channel left at auto-detect a
      # recipient best served by a channel with no list still goes out on it. Routing
      # itself is unchanged: the same rules are scored and ranked the same way, with
      # routes pinned to numbers you did not list removed from the running.
      #
      # Each channel's list is independent: an sms list does not restrict MMS. To choose
      # the numbers a message may go out from as MMS, name them under mms. MMS sends
      # from your SMS numbers, so an mms list may name any of your active SMS numbers
      # whose market carries MMS — the ones listed under mms in your channels.
      #
      # Every number must be an active sender on your account. The request itself is
      # still accepted (202) if one is not — like every other send-time rule, that is
      # decided per message, so each affected message is recorded BLOCKED with error
      # code BUSINESS_029 and reported on GET /v3/messages and the status webhook.
      channels: nil,
        # Attachments for this send, as publicly fetchable https URLs. Used by the MMS
      # channel and ignored by every other one.
      #
      # Supplying these replaces the media on the template's mms body rather than adding
      # to it, so a template can hold a default creative while a caller still sends
      # something recipient-specific.
      #
      # Their presence is also what makes a message eligible for MMS on an auto-detect
      # send: a message with nothing attached is delivered as SMS, because an MMS with
      # no media is a more expensive text message. For the same reason a send that names
      # mms in channel with nothing attached, here or on the template, is refused with
      # a 400.
      #
      # The recipient's carrier fetches each URL after the send is accepted, so it must
      # stay publicly reachable — a link that expires, or one behind auth, arrives as a
      # failed message.
      media_urls: nil,
        # Set to true to simulate this change. Validation can read live data. Rate limits
      # and replay handling still apply.
      sandbox: nil,
        # Optional future send time as an ISO-8601 timestamp with an explicit UTC offset,
      # e.g. 2026-10-01T09:00:00+02:00 or 2026-10-01T07:00:00Z. A value without an
      # offset is rejected (400) rather than read in the server's zone. The offset only
      # fixes the instant: it is stored and echoed in UTC as scheduled_at. Omit to send
      # now. Must be at least one minute ahead and at most 30 days ahead. The initial
      # response is QUEUED. A held message becomes SCHEDULED and eligible for
      # asynchronous release at that time. Quiet hours, balance and template approval
      # are evaluated at release, not at acceptance: a message whose time falls inside a
      # recipient's protected quiet-hours window is moved to the next allowed time and a
      # second message.scheduled webhook reports the new scheduled_at.
      scheduled_at: nil,
        # Subject line for this send, overriding the template's. MMS only; ignored on
      # every other channel. Most handsets render it above the body, some ignore it
      # entirely.
      subject: nil,
        # Supply exactly one of template and text. Identify a template by exactly one of
      # id, slug or name.
      template: nil,
        # Plain-text (free-form) message body. Provide either Template or this.
      text: nil,
        # Recipient numbers that can be normalized to E.164. Responses can echo the input
      # without a leading plus.
      to: nil,
        idempotency_key: nil,
        x_profile_id: nil,
        request_options: {}
      ); end

      sig do
        override
          .returns(
            {
              agent_id: T.nilable(String),
              channel: T.nilable(T::Array[Sentdm::MessageSendParams::Channel::OrSymbol]),
              channels: T.nilable(T::Hash[Symbol, T::Array[Sentdm::MessageChannelOptions]]),
              media_urls: T.nilable(T::Array[String]),
              sandbox: T::Boolean,
              scheduled_at: T.nilable(Time),
              subject: T.nilable(String),
              template: T.nilable(T.any(Sentdm::TemplateRef, T.anything)),
              text: T.nilable(String),
              to: T::Array[String],
              idempotency_key: String,
              x_profile_id: String,
              request_options: Sentdm::RequestOptions
            }
          )
      end
      def to_hash; end

      module Channel
        extend Sentdm::Internal::Type::Enum

        TaggedSymbol = T.type_alias { T.all(Symbol, Sentdm::MessageSendParams::Channel) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        SENT = T.let(:sent, Sentdm::MessageSendParams::Channel::TaggedSymbol)
        SMS = T.let(:sms, Sentdm::MessageSendParams::Channel::TaggedSymbol)
        WHATSAPP = T.let(:whatsapp, Sentdm::MessageSendParams::Channel::TaggedSymbol)
        RCS = T.let(:rcs, Sentdm::MessageSendParams::Channel::TaggedSymbol)
        MMS = T.let(:mms, Sentdm::MessageSendParams::Channel::TaggedSymbol)

        sig { override.returns(T::Array[Sentdm::MessageSendParams::Channel::TaggedSymbol]) }
        def self.values; end
      end

      # Supply exactly one of template and text. Identify a template by exactly one of
      # id, slug or name.
      module Template
        extend Sentdm::Internal::Type::Union

        Variants = T.type_alias { T.nilable(T.any(Sentdm::TemplateRef, T.anything)) }

        sig { override.returns(T::Array[Sentdm::MessageSendParams::Template::Variants]) }
        def self.variants; end
      end
    end
  end
end
