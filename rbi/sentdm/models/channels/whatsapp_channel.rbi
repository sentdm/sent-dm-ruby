# typed: strong

module Sentdm
  module Models
    WhatsappChannel = Channels::WhatsappChannel

    module Channels
      class WhatsappChannel < Sentdm::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(Sentdm::Channels::WhatsappChannel, Sentdm::Internal::AnyHash)
          end

        # Owner business from the organization's shared-account listing.
        sig { returns(T.nilable(String)) }
        attr_accessor :owner_business_id

        # The Meta phone-number id the profile sends from, or null when the account is
        # connected but no number has been named yet. Select a number to resolve
        # ACTION_NEEDED.
        sig { returns(T.nilable(String)) }
        attr_accessor :phone_number_id

        # A sentence for reason_code, saying what to do where it is yours. Omitted while
        # ACTIVE.
        sig { returns(T.nilable(String)) }
        attr_accessor :reason

        # Why the account is not ACTIVE, as a stable code: an ErrorCodes CHANNEL_xxx value
        # such as CHANNEL_001 (something you owe) or CHANNEL_009 (under review). Switch on
        # this rather than on reason. Omitted while ACTIVE. Read-only; when nothing more
        # specific is known it is the generic reason for the status.
        sig { returns(T.nilable(String)) }
        attr_accessor :reason_code

        # The WhatsApp sender's UUID, usable in agent channels.sender_ids. Omitted where
        # nothing is stored yet, as in a sandbox answer.
        sig { returns(T.nilable(String)) }
        attr_accessor :sender_id

        # The organization's recorded solution for a shared account. Null for its own
        # account.
        sig { returns(T.nilable(String)) }
        attr_accessor :solution_id

        # Read-only. Never carries a token — the row holds that and it is not returned.
        # ACTION_NEEDED when no account is connected or the account has no phone number:
        # both are yours to do.
        sig do
          returns(
            T.nilable(Sentdm::Channels::WhatsappChannel::Status::TaggedSymbol)
          )
        end
        attr_accessor :status

        sig { returns(T.nilable(String)) }
        attr_accessor :waba_id

        # Local WhatsApp status. An active row is ACTIVE. Otherwise, a missing account or
        # phone number ID means ACTION_NEEDED, and having both means PROVISIONING.
        sig do
          params(
            owner_business_id: T.nilable(String),
            phone_number_id: T.nilable(String),
            reason: T.nilable(String),
            reason_code: T.nilable(String),
            sender_id: T.nilable(String),
            solution_id: T.nilable(String),
            status:
              T.nilable(Sentdm::Channels::WhatsappChannel::Status::OrSymbol),
            waba_id: T.nilable(String)
          ).returns(T.attached_class)
        end
        def self.new(
          # Owner business from the organization's shared-account listing.
          owner_business_id: nil,
          # The Meta phone-number id the profile sends from, or null when the account is
          # connected but no number has been named yet. Select a number to resolve
          # ACTION_NEEDED.
          phone_number_id: nil,
          # A sentence for reason_code, saying what to do where it is yours. Omitted while
          # ACTIVE.
          reason: nil,
          # Why the account is not ACTIVE, as a stable code: an ErrorCodes CHANNEL_xxx value
          # such as CHANNEL_001 (something you owe) or CHANNEL_009 (under review). Switch on
          # this rather than on reason. Omitted while ACTIVE. Read-only; when nothing more
          # specific is known it is the generic reason for the status.
          reason_code: nil,
          # The WhatsApp sender's UUID, usable in agent channels.sender_ids. Omitted where
          # nothing is stored yet, as in a sandbox answer.
          sender_id: nil,
          # The organization's recorded solution for a shared account. Null for its own
          # account.
          solution_id: nil,
          # Read-only. Never carries a token — the row holds that and it is not returned.
          # ACTION_NEEDED when no account is connected or the account has no phone number:
          # both are yours to do.
          status: nil,
          waba_id: nil
        )
        end

        sig do
          override.returns(
            {
              owner_business_id: T.nilable(String),
              phone_number_id: T.nilable(String),
              reason: T.nilable(String),
              reason_code: T.nilable(String),
              sender_id: T.nilable(String),
              solution_id: T.nilable(String),
              status:
                T.nilable(
                  Sentdm::Channels::WhatsappChannel::Status::TaggedSymbol
                ),
              waba_id: T.nilable(String)
            }
          )
        end
        def to_hash
        end

        # Read-only. Never carries a token — the row holds that and it is not returned.
        # ACTION_NEEDED when no account is connected or the account has no phone number:
        # both are yours to do.
        module Status
          extend Sentdm::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, Sentdm::Channels::WhatsappChannel::Status)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          # We are working on it and there is nothing for you to do — a number is being procured, or a registration is being assembled. Minutes to hours.
          PROVISIONING =
            T.let(
              :PROVISIONING,
              Sentdm::Channels::WhatsappChannel::Status::TaggedSymbol
            )

          # **Waiting on you.** Something the market asks for has not been supplied, a regulator rejected what was, or we have asked you to correct and resubmit your identity data. Nothing progresses until you act. For an SMS market, `GET /v3/channels/sms/{country}/{type}` names what it wants and `PATCH` on the same path supplies it — compliance values, documents and numbers alike.
          ACTION_NEEDED =
            T.let(
              :ACTION_NEEDED,
              Sentdm::Channels::WhatsappChannel::Status::TaggedSymbol
            )

          # Legacy value retained for compatibility.
          PENDING_REVIEW =
            T.let(
              :PENDING_REVIEW,
              Sentdm::Channels::WhatsappChannel::Status::TaggedSymbol
            )

          # Can carry traffic now. A channel a sender profile runs on its organization's reads `ACTIVE` too — it sends, which is what the field is about.
          ACTIVE =
            T.let(
              :ACTIVE,
              Sentdm::Channels::WhatsappChannel::Status::TaggedSymbol
            )

          # Legacy value retained for compatibility.
          INACTIVE =
            T.let(
              :INACTIVE,
              Sentdm::Channels::WhatsappChannel::Status::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[Sentdm::Channels::WhatsappChannel::Status::TaggedSymbol]
            )
          end
          def self.values
          end
        end
      end
    end
  end
end
