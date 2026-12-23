# typed: strong

module Sentdm
  module Models
    APIResponseOfWhatsappChannel = Channels::APIResponseOfWhatsappChannel

    module Channels
      class APIResponseOfWhatsappChannel < Sentdm::Internal::Type::BaseModel
        OrHash =
          T.type_alias { T.any(Sentdm::Channels::APIResponseOfWhatsappChannel, Sentdm::Internal::AnyHash) }

        # The response data (null if error)
        sig { returns(T.nilable(Sentdm::Channels::APIResponseOfWhatsappChannel::Data::Variants)) }
        attr_accessor :data

        # Error details. Omitted on success.
        sig { returns(T.nilable(Sentdm::Channels::APIResponseOfWhatsappChannel::Error::Variants)) }
        attr_accessor :error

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
            data: T.nilable(T.any(Sentdm::Channels::WhatsappChannel::OrHash, T.anything)),
            error: T.nilable(T.any(Sentdm::ErrorDetail::OrHash, T.anything)),
            meta: Sentdm::APIMeta::OrHash,
            success: T::Boolean
          )
            .returns(T.attached_class)
        end
        def self.new(
          # The response data (null if error)
        data: nil,
          # Error details. Omitted on success.
        error: nil,
          # Request and response metadata
        meta: nil,
          # Indicates whether the request was successful
        success: nil
        ); end

        sig do
          override
            .returns(
              {
                data: T.nilable(Sentdm::Channels::APIResponseOfWhatsappChannel::Data::Variants),
                error: T.nilable(Sentdm::Channels::APIResponseOfWhatsappChannel::Error::Variants),
                meta: Sentdm::APIMeta,
                success: T::Boolean
              }
            )
        end
        def to_hash; end

        # The response data (null if error)
        module Data
          extend Sentdm::Internal::Type::Union

          Variants = T.type_alias { T.nilable(T.any(Sentdm::Channels::WhatsappChannel, T.anything)) }

          sig { override.returns(T::Array[Sentdm::Channels::APIResponseOfWhatsappChannel::Data::Variants]) }
          def self.variants; end
        end

        # Error details. Omitted on success.
        module Error
          extend Sentdm::Internal::Type::Union

          Variants = T.type_alias { T.nilable(T.any(Sentdm::ErrorDetail, T.anything)) }

          sig { override.returns(T::Array[Sentdm::Channels::APIResponseOfWhatsappChannel::Error::Variants]) }
          def self.variants; end
        end
      end
    end
  end
end
