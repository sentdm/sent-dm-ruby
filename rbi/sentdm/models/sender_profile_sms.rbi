# typed: strong

module Sentdm
  module Models
    class SenderProfileSMS < Sentdm::Internal::Type::BaseModel
      OrHash = T.type_alias { T.any(Sentdm::SenderProfileSMS, Sentdm::Internal::AnyHash) }

      # Two-letter country code after trimming.
      sig { returns(String) }
      attr_accessor :country

      # Provisionable types: LOCAL, TEN_DLC (alias 10DLC) and ALPHANUMERIC, subject to
      # country availability. MOBILE, TOLL_FREE and SHORT_CODE return 422 on profile
      # creation.
      sig { returns(Sentdm::SenderProfileSMS::NumberType::OrSymbol) }
      attr_accessor :number_type

      # The area codes to put this sender in, in your own order of preference, e.g.
      # ["415", "628"] for the US or ["20"] for London. An empty list is treated as
      # absent. Blank entries are dropped.
      #
      # Ordered, and the order is the request. The claim tries each code in turn and
      # stops at the first that yields a number. Nothing sorts the list and a code
      # listed twice is refused.
      #
      # One to fifty entries, each the area code as digits: 415, with the trunk prefix
      # as 020, or with the country's dialing prefix as +1415 (all are stored as the
      # bare code). A dialing prefix from a different country than country is refused.
      # Each code is checked against the country's numbering plan: it must start real
      # local or mobile numbers there, so toll-free and premium ranges, service codes
      # and another country's codes are refused with a reason.
      #
      # LOCAL senders in any country, and US TEN_DLC senders. No other sender type has a
      # geographic area code, and the list is refused with one rather than accepted and
      # dropped.
      #
      # Honoured exactly or not at all. Ask for 415 and you get a 415 number or you get
      # none, never a neighbouring code you did not name. A miss leaves the market with
      # no sender yet and the codes recorded on it, so it is filled when stock appears
      # rather than filled now from somewhere else. Many countries outside North America
      # require address or business documents before a local number can be bought, which
      # can delay or prevent the fill.
      sig { returns(T.nilable(T::Array[String])) }
      attr_accessor :area_codes

      # The numbers to assign, one entry per area code, e.g. [{"area_code": "212",
      # "quantity": 2}, {"area_code": "415"}, {"quantity": 1}]: two numbers in 212, one
      # in 415 and one in any area code. quantity defaults to 1, and an entry without
      # area_code means any area code. Omit numbers for one number.
      #
      # Only with LOCAL or TEN_DLC, and not together with area_codes. Each area code is
      # validated against country the same way area_codes is and may appear once, and at
      # most one entry may leave area_code out. US TEN_DLC numbers are assigned when the
      # campaign is approved, not at request time. Not available when the profile
      # inherits the organization's campaign. The sum of all quantities must not
      # exceed 49.
      sig { returns(T.nilable(T::Array[Sentdm::Channels::SMSNumberRequest])) }
      attr_accessor :numbers

      # The sender's identity, where the caller chooses it rather than the carrier
      # assigning it. Required when number_type is ALPHANUMERIC; omit for
      # carrier-assigned types and one is provisioned.
      sig { returns(T.nilable(String)) }
      attr_accessor :sender_value

      # One SMS market a profile sends in — a country and a sender type.
      #
      # A profile may have several. It is a tenant, not a market: a business sending to
      # two countries is one customer of yours, and forcing it into two profiles would
      # give it two API keys, two inboxes and two contact lists for one business. The
      # platform already assumes many — CustomerChannelProviders is unique on (customer,
      # channel, iso, number).
      #
      # No mode: a sender is the profile's own or it has none. Listing a market is the
      # request for one.
      #
      # Also the discriminator for everything else: the compliance catalog is keyed on
      # (country, number type), and that pair decides which fields brand accepts and
      # what compliance is asked for.
      sig do
        params(
          country: String,
          number_type: Sentdm::SenderProfileSMS::NumberType::OrSymbol,
          area_codes: T.nilable(T::Array[String]),
          numbers: T.nilable(T::Array[Sentdm::Channels::SMSNumberRequest::OrHash]),
          sender_value: T.nilable(String)
        )
          .returns(T.attached_class)
      end
      def self.new(
        # Two-letter country code after trimming.
      country:,
        # Provisionable types: LOCAL, TEN_DLC (alias 10DLC) and ALPHANUMERIC, subject to
      # country availability. MOBILE, TOLL_FREE and SHORT_CODE return 422 on profile
      # creation.
      number_type:,
        # The area codes to put this sender in, in your own order of preference, e.g.
      # ["415", "628"] for the US or ["20"] for London. An empty list is treated as
      # absent. Blank entries are dropped.
      #
      # Ordered, and the order is the request. The claim tries each code in turn and
      # stops at the first that yields a number. Nothing sorts the list and a code
      # listed twice is refused.
      #
      # One to fifty entries, each the area code as digits: 415, with the trunk prefix
      # as 020, or with the country's dialing prefix as +1415 (all are stored as the
      # bare code). A dialing prefix from a different country than country is refused.
      # Each code is checked against the country's numbering plan: it must start real
      # local or mobile numbers there, so toll-free and premium ranges, service codes
      # and another country's codes are refused with a reason.
      #
      # LOCAL senders in any country, and US TEN_DLC senders. No other sender type has a
      # geographic area code, and the list is refused with one rather than accepted and
      # dropped.
      #
      # Honoured exactly or not at all. Ask for 415 and you get a 415 number or you get
      # none, never a neighbouring code you did not name. A miss leaves the market with
      # no sender yet and the codes recorded on it, so it is filled when stock appears
      # rather than filled now from somewhere else. Many countries outside North America
      # require address or business documents before a local number can be bought, which
      # can delay or prevent the fill.
      area_codes: nil,
        # The numbers to assign, one entry per area code, e.g. [{"area_code": "212",
      # "quantity": 2}, {"area_code": "415"}, {"quantity": 1}]: two numbers in 212, one
      # in 415 and one in any area code. quantity defaults to 1, and an entry without
      # area_code means any area code. Omit numbers for one number.
      #
      # Only with LOCAL or TEN_DLC, and not together with area_codes. Each area code is
      # validated against country the same way area_codes is and may appear once, and at
      # most one entry may leave area_code out. US TEN_DLC numbers are assigned when the
      # campaign is approved, not at request time. Not available when the profile
      # inherits the organization's campaign. The sum of all quantities must not
      # exceed 49.
      numbers: nil,
        # The sender's identity, where the caller chooses it rather than the carrier
      # assigning it. Required when number_type is ALPHANUMERIC; omit for
      # carrier-assigned types and one is provisioned.
      sender_value: nil
      ); end

      sig do
        override
          .returns(
            {
              country: String,
              number_type: Sentdm::SenderProfileSMS::NumberType::OrSymbol,
              area_codes: T.nilable(T::Array[String]),
              numbers: T.nilable(T::Array[Sentdm::Channels::SMSNumberRequest]),
              sender_value: T.nilable(String)
            }
          )
      end
      def to_hash; end

      # Provisionable types: LOCAL, TEN_DLC (alias 10DLC) and ALPHANUMERIC, subject to
      # country availability. MOBILE, TOLL_FREE and SHORT_CODE return 422 on profile
      # creation.
      module NumberType
        extend Sentdm::Internal::Type::Enum

        TaggedSymbol = T.type_alias { T.all(Symbol, Sentdm::SenderProfileSMS::NumberType) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        TEN_DLC = T.let(:TEN_DLC, Sentdm::SenderProfileSMS::NumberType::TaggedSymbol)
        NUMBER_TYPE_10_DLC = T.let(:"10DLC", Sentdm::SenderProfileSMS::NumberType::TaggedSymbol)
        LOCAL = T.let(:LOCAL, Sentdm::SenderProfileSMS::NumberType::TaggedSymbol)
        ALPHANUMERIC = T.let(:ALPHANUMERIC, Sentdm::SenderProfileSMS::NumberType::TaggedSymbol)

        sig { override.returns(T::Array[Sentdm::SenderProfileSMS::NumberType::TaggedSymbol]) }
        def self.values; end
      end
    end
  end
end
