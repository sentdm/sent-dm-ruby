# typed: strong

module Sentdm
  module Models
    APIResponseOfWhatsappChannel = Channels::APIResponseOfWhatsappChannel

    module Channels
      class APIResponseOfWhatsappChannel < Sentdm::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(
              Sentdm::Channels::APIResponseOfWhatsappChannel,
              Sentdm::Internal::AnyHash
            )
          end

        # Local WhatsApp status. An active row is ACTIVE. Otherwise, a missing account or
        # phone number ID means ACTION_NEEDED, and having both means PROVISIONING.
        sig { returns(T.nilable(Sentdm::Channels::WhatsappChannel)) }
        attr_reader :data

        sig do
          params(
            data: T.nilable(Sentdm::Channels::WhatsappChannel::OrHash)
          ).void
        end
        attr_writer :data

        # Error information
        sig { returns(T.nilable(Sentdm::ErrorDetail)) }
        attr_reader :error

        sig { params(error: T.nilable(Sentdm::ErrorDetail::OrHash)).void }
        attr_writer :error

        # Request and response metadata
        sig { returns(T.nilable(Sentdm::APIMeta)) }
        attr_reader :meta

        sig { params(meta: Sentdm::APIMeta::OrHash).void }
        attr_writer :meta

        # Indicates whether the request was successful
        sig { returns(T.nilable(T::Boolean)) }
        attr_reader :success

        sig { params(success: T::Boolean).void }
        attr_writer :success

        # Standard API response envelope for all v3 endpoints
        sig do
          params(
            data: T.nilable(Sentdm::Channels::WhatsappChannel::OrHash),
            error: T.nilable(Sentdm::ErrorDetail::OrHash),
            meta: Sentdm::APIMeta::OrHash,
            success: T::Boolean
          ).returns(T.attached_class)
        end
        def self.new(
          # Local WhatsApp status. An active row is ACTIVE. Otherwise, a missing account or
          # phone number ID means ACTION_NEEDED, and having both means PROVISIONING.
          data: nil,
          # Error information
          error: nil,
          # Request and response metadata
          meta: nil,
          # Indicates whether the request was successful
          success: nil
        )
        end

        sig do
          override.returns(
            {
              data: T.nilable(Sentdm::Channels::WhatsappChannel),
              error: T.nilable(Sentdm::ErrorDetail),
              meta: Sentdm::APIMeta,
              success: T::Boolean
            }
          )
        end
        def to_hash
        end
      end
    end
  end
end
