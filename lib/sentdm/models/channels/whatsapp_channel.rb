# frozen_string_literal: true

module Sentdm
  module Models
    module Channels
      class WhatsappChannel < Sentdm::Internal::Type::BaseModel
        # @!attribute owner_business_id
        #   Owner business from the organization's shared-account listing.
        #
        #   @return [String, nil]
        optional :owner_business_id, String, nil?: true

        # @!attribute phone_number_id
        #   The Meta phone-number id the profile sends from, or null when the account is
        #   connected but no number has been named yet. Select a number to resolve
        #   ACTION_NEEDED.
        #
        #   @return [String, nil]
        optional :phone_number_id, String, nil?: true

        # @!attribute reason
        #   A sentence for reason_code, saying what to do where it is yours. Omitted while
        #   ACTIVE.
        #
        #   @return [String, nil]
        optional :reason, String, nil?: true

        # @!attribute reason_code
        #   Why the account is not ACTIVE, as a stable code: an ErrorCodes CHANNEL_xxx value
        #   such as CHANNEL_001 (something you owe) or CHANNEL_009 (under review). Switch on
        #   this rather than on reason. Omitted while ACTIVE. Read-only; when nothing more
        #   specific is known it is the generic reason for the status.
        #
        #   @return [String, nil]
        optional :reason_code, String, nil?: true

        # @!attribute sender_id
        #   The WhatsApp sender's UUID, usable in agent channels.sender_ids. Omitted where
        #   nothing is stored yet, as in a sandbox answer.
        #
        #   @return [String, nil]
        optional :sender_id, String, nil?: true

        # @!attribute solution_id
        #   The organization's recorded solution for a shared account. Null for its own
        #   account.
        #
        #   @return [String, nil]
        optional :solution_id, String, nil?: true

        # @!attribute status
        #   Read-only. Never carries a token — the row holds that and it is not returned.
        #   ACTION_NEEDED when no account is connected or the account has no phone number:
        #   both are yours to do.
        #
        #   @return [Symbol, Sentdm::Models::Channels::WhatsappChannel::Status, nil]
        optional :status, enum: -> { Sentdm::Channels::WhatsappChannel::Status }, nil?: true

        # @!attribute waba_id
        #
        #   @return [String, nil]
        optional :waba_id, String, nil?: true

        # @!method initialize(owner_business_id: nil, phone_number_id: nil, reason: nil, reason_code: nil, sender_id: nil, solution_id: nil, status: nil, waba_id: nil)
        #   Some parameter documentations has been truncated, see
        #   {Sentdm::Models::Channels::WhatsappChannel} for more details.
        #
        #   Local WhatsApp status. An active row is ACTIVE. Otherwise, a missing account or
        #   phone number ID means ACTION_NEEDED, and having both means PROVISIONING.
        #
        #   @param owner_business_id [String, nil] Owner business from the organization's shared-account listing.
        #
        #   @param phone_number_id [String, nil] The Meta phone-number id the profile sends from, or null when the account is con
        #
        #   @param reason [String, nil] A sentence for reason_code, saying what to do where it is yours. Omitted while A
        #
        #   @param reason_code [String, nil] Why the account is not ACTIVE, as a stable code: an ErrorCodes CHANNEL_xxx value
        #
        #   @param sender_id [String, nil] The WhatsApp sender's UUID, usable in agent channels.sender_ids. Omitted where n
        #
        #   @param solution_id [String, nil] The organization's recorded solution for a shared account. Null for its own acco
        #
        #   @param status [Symbol, Sentdm::Models::Channels::WhatsappChannel::Status, nil] Read-only. Never carries a token — the row holds that and it is not returned. AC
        #
        #   @param waba_id [String, nil]

        # Read-only. Never carries a token — the row holds that and it is not returned.
        # ACTION_NEEDED when no account is connected or the account has no phone number:
        # both are yours to do.
        #
        # @see Sentdm::Models::Channels::WhatsappChannel#status
        module Status
          extend Sentdm::Internal::Type::Enum

          # We are working on it and there is nothing for you to do — a number is being procured, or a registration is being assembled. Minutes to hours.
          PROVISIONING = :PROVISIONING

          # **Waiting on you.** Something the market asks for has not been supplied, a regulator rejected what was, or we have asked you to correct and resubmit your identity data. Nothing progresses until you act. For an SMS market, `GET /v3/channels/sms/{country}/{type}` names what it wants and `PATCH` on the same path supplies it — compliance values, documents and numbers alike.
          ACTION_NEEDED = :ACTION_NEEDED

          # Legacy value retained for compatibility.
          PENDING_REVIEW = :PENDING_REVIEW

          # Can carry traffic now. A channel a sender profile runs on its organization's reads `ACTIVE` too — it sends, which is what the field is about.
          ACTIVE = :ACTIVE

          # Legacy value retained for compatibility.
          INACTIVE = :INACTIVE

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end
    end

    WhatsappChannel = Channels::WhatsappChannel
  end
end
