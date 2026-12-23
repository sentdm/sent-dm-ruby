# frozen_string_literal: true

module Sentdm
  module Models
    class Account < Sentdm::Internal::Type::BaseModel
      # @!attribute id
      #   Customer ID (organization, account, or profile)
      #
      #   @return [String, nil]
      optional :id, String

      # @!attribute channels
      #   Messaging channel configuration. All three channels are always present. Each
      #   channel has a "configured" flag; configured channels expose additional details.
      #
      #   @return [Sentdm::Models::AccountChannels, nil]
      optional :channels, -> { Sentdm::AccountChannels }

      # @!attribute created_at
      #   When the account was created
      #
      #   @return [Time, nil]
      optional :created_at, Time

      # @!attribute description
      #   Account description
      #
      #   @return [String, nil]
      optional :description, String, nil?: true

      # @!attribute email
      #   Contact email address
      #
      #   @return [String, nil]
      optional :email, String, nil?: true

      # @!attribute enable_template_auto_creation_for_sp
      #   Whether this account may mark a template for automatic creation on its sender
      #   profiles. Granted by Sent per account and off by default, so it is what a
      #   template-create form reads to decide whether to offer the option at all —
      #   marking a template without it does nothing.
      #
      #   Top-level rather than inside settings, which is written for type: "profile" only
      #   and so would never carry it to the account type that can act on it.
      #
      #   This is the capability, not the stored flag: a profile reports false whatever
      #   its own row holds. A sender profile owns no sender profiles, so a template it
      #   marked would have nothing to be created on and the fan-out would never read the
      #   flag. The admin GET /customers/{id} reports the stored value instead, because
      #   that is the one an operator granted.
      #
      #   @return [Boolean, nil]
      optional :enable_template_auto_creation_for_sp, Sentdm::Internal::Type::Boolean

      # @!attribute icon
      #   Account icon URL
      #
      #   @return [String, nil]
      optional :icon, String, nil?: true

      # @!attribute name
      #   Account name
      #
      #   @return [String, nil]
      optional :name, String

      # @!attribute organization_id
      #   Organization ID (only for profile type — the parent organization)
      #
      #   @return [String, nil]
      optional :organization_id, String, nil?: true

      # @!attribute profiles
      #   List of profiles (populated for organization type, empty for user and profile
      #   types)
      #
      #   @return [Array<Sentdm::Models::AccountProfile>, nil]
      optional :profiles, -> { Sentdm::Internal::Type::ArrayOf[Sentdm::AccountProfile] }

      # @!attribute sending_phone_number
      #   Configured US SMS sender: a phone number, short code or alphanumeric sender ID.
      #   Null when the account has no US SMS sender.
      #
      #   The same value as channels.sms.phone_number. Neither name is preferred over the
      #   other and neither is deprecated.
      #
      #   The same value, not the same presence: this key is always written, including as
      #   null, whereas channels.sms.phone_number is left out entirely when there is no
      #   sender.
      #
      #   @return [String, nil]
      optional :sending_phone_number, String, nil?: true

      # @!attribute sending_phone_number_profile_id
      #   The account that holds sending_phone_number in number inventory: normally this
      #   account itself, and a different account when the number is held elsewhere. Null
      #   when there is no US sender, or when the sender is not a number drawn from
      #   inventory — an alphanumeric sender ID or a short code.
      #
      #   @return [String, nil]
      optional :sending_phone_number_profile_id, String, nil?: true

      # @!attribute settings
      #   Profile settings (only for profile type)
      #
      #   @return [Sentdm::Models::ProfileSettings, Object, nil]
      optional :settings, union: -> { Sentdm::Account::Settings }, nil?: true

      # @!attribute short_name
      #   Short name / abbreviation (only for profile type)
      #
      #   @return [String, nil]
      optional :short_name, String, nil?: true

      # @!attribute status
      #   Profile status (only for profile type): incomplete, pending_review, approved,
      #   etc.
      #
      #   @return [String, nil]
      optional :status, String, nil?: true

      # @!attribute type
      #   Account type: "organization" (has profiles), "user" (no profiles), or "profile"
      #   (child of an organization)
      #
      #   @return [String, nil]
      optional :type, String

      # @!method initialize(id: nil, channels: nil, created_at: nil, description: nil, email: nil, enable_template_auto_creation_for_sp: nil, icon: nil, name: nil, organization_id: nil, profiles: nil, sending_phone_number: nil, sending_phone_number_profile_id: nil, settings: nil, short_name: nil, status: nil, type: nil)
      #   Some parameter documentations has been truncated, see {Sentdm::Models::Account}
      #   for more details.
      #
      #   Account response for GET /v3/me endpoint. Returns organization (with profiles),
      #   user (standalone), or profile (child of an organization) data depending on the
      #   API key type. Always includes messaging channel configuration.
      #
      #   @param id [String] Customer ID (organization, account, or profile)
      #
      #   @param channels [Sentdm::Models::AccountChannels] Messaging channel configuration. All three channels are always present.
      #
      #   @param created_at [Time] When the account was created
      #
      #   @param description [String, nil] Account description
      #
      #   @param email [String, nil] Contact email address
      #
      #   @param enable_template_auto_creation_for_sp [Boolean] Whether this account may mark a template for automatic creation on its sender pr
      #
      #   @param icon [String, nil] Account icon URL
      #
      #   @param name [String] Account name
      #
      #   @param organization_id [String, nil] Organization ID (only for profile type — the parent organization)
      #
      #   @param profiles [Array<Sentdm::Models::AccountProfile>] List of profiles (populated for organization type, empty for user and profile ty
      #
      #   @param sending_phone_number [String, nil] Configured US SMS sender: a phone number, short code or alphanumeric sender ID.
      #
      #   @param sending_phone_number_profile_id [String, nil] The account that holds sending_phone_number in number inventory: normally this a
      #
      #   @param settings [Sentdm::Models::ProfileSettings, Object, nil] Profile settings (only for profile type)
      #
      #   @param short_name [String, nil] Short name / abbreviation (only for profile type)
      #
      #   @param status [String, nil] Profile status (only for profile type): incomplete, pending_review, approved, et
      #
      #   @param type [String] Account type: "organization" (has profiles), "user" (no profiles), or "profile"

      # Profile settings (only for profile type)
      #
      # @see Sentdm::Models::Account#settings
      module Settings
        extend Sentdm::Internal::Type::Union

        # Profile configuration settings
        variant -> { Sentdm::ProfileSettings }

        variant Sentdm::Internal::Type::Unknown

        # @!method self.variants
        #   @return [Array(Sentdm::Models::ProfileSettings, Object)]
      end
    end
  end
end
