# frozen_string_literal: true

module Sentdm
  module Models
    # @see Sentdm::Resources::Contacts#list
    class ContactResponse < Sentdm::Internal::Type::BaseModel
      # @!attribute id
      #   Unique identifier for the contact
      #
      #   @return [String, nil]
      optional :id, String

      # @!attribute available_channels
      #   Comma-separated list of available messaging channels (e.g., "sms,whatsapp")
      #
      #   @return [String, nil]
      optional :available_channels, String

      # @!attribute country_code
      #   Country calling code (e.g., 1 for US/Canada)
      #
      #   @return [String, nil]
      optional :country_code, String

      # @!attribute created_at
      #   When the contact was created
      #
      #   @return [Time, nil]
      optional :created_at, Time

      # @!attribute created_by_agent_id
      #   The agent that created this contact, or null when no agent is recorded, which
      #   includes every contact from before this was recorded. Read-only.
      #
      #   @return [String, nil]
      optional :created_by_agent_id, String, nil?: true

      # @!attribute customer_id
      #   Which customer owns this — the key's own, or the profile named in x-profile-id.
      #   Says whose resource this is, which the resource's own id does not.
      #
      #   @return [String, nil]
      optional :customer_id, String

      # @!attribute default_channel
      #   Default messaging channel to use (e.g., "sms" or "whatsapp")
      #
      #   @return [String, nil]
      optional :default_channel, String

      # @!attribute format_e164
      #   Phone number in E.164 format (e.g., +1234567890)
      #
      #   @return [String, nil]
      optional :format_e164, String

      # @!attribute format_international
      #   Phone number in international format (e.g., +1 234-567-890)
      #
      #   @return [String, nil]
      optional :format_international, String

      # @!attribute format_national
      #   Phone number in national format (e.g., (234) 567-890)
      #
      #   @return [String, nil]
      optional :format_national, String

      # @!attribute format_rfc
      #   Phone number in RFC 3966 format (e.g., tel:+1-234-567-890)
      #
      #   @return [String, nil]
      optional :format_rfc, String

      # @!attribute is_inherited
      #   @deprecated
      #
      #   Always false. Contacts are no longer shared or inherited between sender profiles
      #   — a profile sees only the contacts it owns. Retained so existing v3 clients
      #   reading is_inherited keep deserializing; it carries no information.
      #
      #   @return [Boolean, nil]
      optional :is_inherited, Sentdm::Internal::Type::Boolean

      # @!attribute opt_out
      #   Whether the contact has opted out of messaging. Single source of truth — opt-out
      #   is per-contact, not per-channel.
      #
      #   @return [Boolean, nil]
      optional :opt_out, Sentdm::Internal::Type::Boolean

      # @!attribute phone_number
      #   Stored numbers contain digits without the leading plus. Use format_e164 for the
      #   plus-prefixed number. Sandbox creation echoes the supplied number and sandbox
      #   updates use a sample number.
      #
      #   @return [String, nil]
      optional :phone_number, String

      # @!attribute region_code
      #   ISO 3166-1 alpha-2 country code (e.g., US, CA, GB)
      #
      #   @return [String, nil]
      optional :region_code, String

      # @!attribute updated_at
      #   When the contact was last updated
      #
      #   @return [Time, nil]
      optional :updated_at, Time, nil?: true

      # @!method initialize(id: nil, available_channels: nil, country_code: nil, created_at: nil, created_by_agent_id: nil, customer_id: nil, default_channel: nil, format_e164: nil, format_international: nil, format_national: nil, format_rfc: nil, is_inherited: nil, opt_out: nil, phone_number: nil, region_code: nil, updated_at: nil)
      #   Some parameter documentations has been truncated, see
      #   {Sentdm::Models::ContactResponse} for more details.
      #
      #   Contact response for v3 API Uses snake_case for JSON property names
      #
      #   @param id [String] Unique identifier for the contact
      #
      #   @param available_channels [String] Comma-separated list of available messaging channels (e.g., "sms,whatsapp")
      #
      #   @param country_code [String] Country calling code (e.g., 1 for US/Canada)
      #
      #   @param created_at [Time] When the contact was created
      #
      #   @param created_by_agent_id [String, nil] The agent that created this contact, or null when no agent is recorded, which in
      #
      #   @param customer_id [String] Which customer owns this — the key's own, or the profile named in x-profile-id.
      #
      #   @param default_channel [String] Default messaging channel to use (e.g., "sms" or "whatsapp")
      #
      #   @param format_e164 [String] Phone number in E.164 format (e.g., +1234567890)
      #
      #   @param format_international [String] Phone number in international format (e.g., +1 234-567-890)
      #
      #   @param format_national [String] Phone number in national format (e.g., (234) 567-890)
      #
      #   @param format_rfc [String] Phone number in RFC 3966 format (e.g., tel:+1-234-567-890)
      #
      #   @param is_inherited [Boolean] Always false. Contacts are no longer shared or inherited between sender profiles
      #
      #   @param opt_out [Boolean] Whether the contact has opted out of messaging. Single source of truth — opt-out
      #
      #   @param phone_number [String] Stored numbers contain digits without the leading plus. Use format_e164 for the
      #
      #   @param region_code [String] ISO 3166-1 alpha-2 country code (e.g., US, CA, GB)
      #
      #   @param updated_at [Time, nil] When the contact was last updated
    end
  end
end
