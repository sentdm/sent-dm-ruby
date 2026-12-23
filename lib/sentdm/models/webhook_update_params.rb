# frozen_string_literal: true

module Sentdm
  module Models
    # @see Sentdm::Resources::Webhooks#update
    class WebhookUpdateParams < Sentdm::Internal::Type::BaseModel
      extend Sentdm::Internal::Type::RequestParameters::Converter
      include Sentdm::Internal::Type::RequestParameters

      # @!attribute id
      #
      #   @return [String]
      required :id, String

      # @!attribute display_name
      #
      #   @return [String, nil]
      optional :display_name, String

      # @!attribute endpoint_url
      #
      #   @return [String, nil]
      optional :endpoint_url, String

      # @!attribute event_filters
      #   Keys must be recognized customer event parents. Values are subtype lists.
      #
      #   @return [Hash{Symbol=>Array<String>}, nil]
      optional :event_filters,
               Sentdm::Internal::Type::HashOf[Sentdm::Internal::Type::ArrayOf[String]],
               nil?: true

      # @!attribute event_types
      #
      #   @return [Array<Symbol, Sentdm::Models::WebhookUpdateParams::EventType>, nil]
      optional :event_types,
               -> { Sentdm::Internal::Type::ArrayOf[enum: Sentdm::WebhookUpdateParams::EventType] }

      # @!attribute is_inheritable
      #   Makes this webhook inheritable by the organization's sender profiles (see
      #   create), or stops it being inheritable. Omit or pass null to keep it as it is.
      #   Only a version 2 webhook can be inheritable, and never an agent's.
      #
      #   @return [Boolean, nil]
      optional :is_inheritable, Sentdm::Internal::Type::Boolean, nil?: true

      # @!attribute retry_count
      #
      #   @return [Integer, nil]
      optional :retry_count, Integer

      # @!attribute sandbox
      #   Set to true to simulate this change. Validation can read live data. Rate limits
      #   and replay handling still apply.
      #
      #   @return [Boolean, nil]
      optional :sandbox, Sentdm::Internal::Type::Boolean

      # @!attribute sender_profile
      #   Accepted and ignored. A version 1 webhook keeps the sender profile selection and
      #   the copies it already has, and other changes to it are still copied onto them.
      #   To reach sender profiles, set is_inheritable.
      #
      #   @return [Sentdm::Models::WebhookSenderProfileConfig, Object, nil]
      optional :sender_profile, union: -> { Sentdm::WebhookUpdateParams::SenderProfile }, nil?: true

      # @!attribute timeout_seconds
      #
      #   @return [Integer, nil]
      optional :timeout_seconds, Integer

      # @!attribute idempotency_key
      #
      #   @return [String, nil]
      optional :idempotency_key, String

      # @!attribute x_profile_id
      #
      #   @return [String, nil]
      optional :x_profile_id, String

      # @!method initialize(id:, display_name: nil, endpoint_url: nil, event_filters: nil, event_types: nil, is_inheritable: nil, retry_count: nil, sandbox: nil, sender_profile: nil, timeout_seconds: nil, idempotency_key: nil, x_profile_id: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Sentdm::Models::WebhookUpdateParams} for more details.
      #
      #   @param id [String]
      #
      #   @param display_name [String]
      #
      #   @param endpoint_url [String]
      #
      #   @param event_filters [Hash{Symbol=>Array<String>}, nil] Keys must be recognized customer event parents. Values are subtype lists.
      #
      #   @param event_types [Array<Symbol, Sentdm::Models::WebhookUpdateParams::EventType>]
      #
      #   @param is_inheritable [Boolean, nil] Makes this webhook inheritable by the organization's sender profiles (see create
      #
      #   @param retry_count [Integer]
      #
      #   @param sandbox [Boolean] Set to true to simulate this change. Validation can read live data. Rate limits
      #
      #   @param sender_profile [Sentdm::Models::WebhookSenderProfileConfig, Object, nil] Accepted and ignored. A version 1 webhook keeps the sender profile selection and
      #
      #   @param timeout_seconds [Integer]
      #
      #   @param idempotency_key [String]
      #
      #   @param x_profile_id [String]
      #
      #   @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}]

      module EventType
        extend Sentdm::Internal::Type::Enum

        AGENT = :agent
        CALL = :call
        CHANNEL = :channel
        CONTACT = :contact
        LINK = :link
        MESSAGE = :message
        TEMPLATES = :templates

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # Accepted and ignored. A version 1 webhook keeps the sender profile selection and
      # the copies it already has, and other changes to it are still copied onto them.
      # To reach sender profiles, set is_inheritable.
      module SenderProfile
        extend Sentdm::Internal::Type::Union

        # Request-only, accepted and ignored: the selection sender profile copies of a webhook once received.
        variant -> { Sentdm::WebhookSenderProfileConfig }

        variant Sentdm::Internal::Type::Unknown

        # @!method self.variants
        #   @return [Array(Sentdm::Models::WebhookSenderProfileConfig, Object)]
      end
    end
  end
end
