# frozen_string_literal: true

module Sentdm
  module Models
    # @see Sentdm::Resources::Templates#list
    class Template < Sentdm::Internal::Type::BaseModel
      # @!attribute customer_id
      #   Which customer owns this — the key's own, or the profile named in x-profile-id.
      #   Says whose resource this is, which the resource's own id does not.
      #
      #   @return [String]
      required :customer_id, String

      # @!attribute id
      #   Unique template identifier
      #
      #   @return [String, nil]
      optional :id, String

      # @!attribute auto_reply_action
      #   Which consent keyword this template answers, when it is one of Sent's
      #   auto-replies: OPT_IN, OPT_OUT, HELP, or OTHER for a customer-defined keyword.
      #   Null for an ordinary template, and omitted from the response, so its presence is
      #   the answer to "is this an auto-reply".
      #
      #   Deliberately not required, unlike CustomerId, even though the same "no single
      #   mapper" argument applies: NJsonSchema publishes a C# required member in the
      #   schema's required array, so the contract would have advertised a field this
      #   response omits for every ordinary template, and a generated client could refuse
      #   the common case. A compile-time guard is not worth a wrong published contract.
      #   Every mapping site sets it explicitly, and TemplateResponseSchemaTests pins the
      #   field as optional so it cannot be reintroduced.
      #
      #   @return [String, nil]
      optional :auto_reply_action, String, nil?: true

      # @!attribute auto_reply_channel
      #   Where the auto-reply applies, with auto_reply_number_type and auto_reply_sender:
      #   the channel (sms, whatsapp, rcs), on sms narrowed to one number type or one of
      #   the account's own numbers. All absent: the whole account. Read-only here; set in
      #   the dashboard.
      #
      #   @return [String, nil]
      optional :auto_reply_channel, String, nil?: true

      # @!attribute auto_reply_number_type
      #
      #   @return [String, nil]
      optional :auto_reply_number_type, String, nil?: true

      # @!attribute auto_reply_sender
      #
      #   @return [String, nil]
      optional :auto_reply_sender, String, nil?: true

      # @!attribute category
      #   Template category: MARKETING, UTILITY, AUTHENTICATION
      #
      #   @return [String, nil]
      optional :category, String

      # @!attribute channels
      #   The channels this template's definition can render on, in canonical order: sms,
      #   whatsapp, rcs, mms.
      #
      #   Derived from the definition's body, mirroring each channel's send-time fallback
      #   chain, so a channel is listed only when a real body would be produced for it:
      #   SMS reads sms ?? multiChannel, WhatsApp reads whatsapp ?? multiChannel, and RCS
      #   and MMS read rcs ?? multiChannel ?? sms and mms ?? multiChannel ?? sms. A
      #   multiChannel body therefore reports all four, and the extra SMS fallback is why
      #   an sms/whatsapp pair reports RCS and MMS too.
      #
      #   This says what the content can render on, not what may be sent: sending also
      #   needs the template approved for that channel, and MMS needs an attachment, from
      #   media_urls or the template's mms body.
      #
      #   @return [Array<String>, nil]
      optional :channels, Sentdm::Internal::Type::ArrayOf[String], nil?: true

      # @!attribute content_format
      #   legacy for a template with a definition, or content for one written as content
      #   (STL)
      #
      #   @return [String, nil]
      optional :content_format, String

      # @!attribute created_at
      #   When the template was created
      #
      #   @return [Time, nil]
      optional :created_at, Time

      # @!attribute definition
      #   The template's content per channel, in the shape a create or an update takes, so
      #   a caller can read what the template says before it sends it.
      #
      #   @return [Sentdm::Models::TemplateDefinition, Object, nil]
      optional :definition, union: -> { Sentdm::Template::Definition }, nil?: true

      # @!attribute is_published
      #   Whether the template is published and active
      #
      #   @return [Boolean, nil]
      optional :is_published, Sentdm::Internal::Type::Boolean

      # @!attribute language
      #   Template language code (e.g., en_US)
      #
      #   @return [String, nil]
      optional :language, String

      # @!attribute name
      #   Template display name
      #
      #   @return [String, nil]
      optional :name, String

      # @!attribute pending
      #   List and detail reads can return a newer version awaiting review (PENDING) or
      #   rejected (REJECTED). Null otherwise, including on creation and update.
      #
      #   @return [Sentdm::Models::Template::Pending::SentDmServicesEndpointsCustomerApIv3TemplatesResponsesTemplatePendingVersionResponse, Object, nil]
      optional :pending, union: -> { Sentdm::Template::Pending }, nil?: true

      # @!attribute slug
      #   The template's slug: a stable, URL-safe name a send can use in place of the id
      #   (template.slug on POST /v3/messages). Given at creation from the name and never
      #   changed.
      #
      #   @return [String, nil]
      optional :slug, String, nil?: true

      # @!attribute status
      #   Template status: DRAFT, PENDING, APPROVED, REJECTED, PAUSED, DISABLED or
      #   REVOKED. A template created with submit_for_review: false starts as DRAFT and
      #   stays there until it is submitted.
      #
      #   Describes what the template sends, as do channels and variables: while an edit
      #   of an approved template is in review, or after it was rejected, the template
      #   stays APPROVED and keeps sending its approved content, and the edit is described
      #   by pending.
      #
      #   @return [String, nil]
      optional :status, String

      # @!attribute updated_at
      #   When the template was last updated
      #
      #   @return [Time, nil]
      optional :updated_at, Time, nil?: true

      # @!attribute variables
      #   Template variables for personalization
      #
      #   @return [Array<String>, nil]
      optional :variables, Sentdm::Internal::Type::ArrayOf[String], nil?: true

      # @!method initialize(customer_id:, id: nil, auto_reply_action: nil, auto_reply_channel: nil, auto_reply_number_type: nil, auto_reply_sender: nil, category: nil, channels: nil, content_format: nil, created_at: nil, definition: nil, is_published: nil, language: nil, name: nil, pending: nil, slug: nil, status: nil, updated_at: nil, variables: nil)
      #   Some parameter documentations has been truncated, see {Sentdm::Models::Template}
      #   for more details.
      #
      #   Template response for v3 API
      #
      #   @param customer_id [String] Which customer owns this — the key's own, or the profile named in x-profile-id.
      #
      #   @param id [String] Unique template identifier
      #
      #   @param auto_reply_action [String, nil] Which consent keyword this template answers, when it is one of Sent's auto-repli
      #
      #   @param auto_reply_channel [String, nil] Where the auto-reply applies, with auto_reply_number_type and auto_reply_sender:
      #
      #   @param auto_reply_number_type [String, nil]
      #
      #   @param auto_reply_sender [String, nil]
      #
      #   @param category [String] Template category: MARKETING, UTILITY, AUTHENTICATION
      #
      #   @param channels [Array<String>, nil] The channels this template's definition can render on, in canonical order: sms,
      #
      #   @param content_format [String] legacy for a template with a definition, or content for one written as content (
      #
      #   @param created_at [Time] When the template was created
      #
      #   @param definition [Sentdm::Models::TemplateDefinition, Object, nil] The template's content per channel, in the shape a create or an update takes, so
      #
      #   @param is_published [Boolean] Whether the template is published and active
      #
      #   @param language [String] Template language code (e.g., en_US)
      #
      #   @param name [String] Template display name
      #
      #   @param pending [Sentdm::Models::Template::Pending::SentDmServicesEndpointsCustomerApIv3TemplatesResponsesTemplatePendingVersionResponse, Object, nil] List and detail reads can return a newer version awaiting review (PENDING) or re
      #
      #   @param slug [String, nil] The template's slug: a stable, URL-safe name a send can use in place of the id (
      #
      #   @param status [String] Template status: DRAFT, PENDING, APPROVED, REJECTED, PAUSED, DISABLED or REVOKED
      #
      #   @param updated_at [Time, nil] When the template was last updated
      #
      #   @param variables [Array<String>, nil] Template variables for personalization

      # The template's content per channel, in the shape a create or an update takes, so
      # a caller can read what the template says before it sends it.
      #
      # @see Sentdm::Models::Template#definition
      module Definition
        extend Sentdm::Internal::Type::Union

        # Complete definition of a message template including header, body, footer, and buttons
        variant -> { Sentdm::TemplateDefinition }

        variant Sentdm::Internal::Type::Unknown

        # @!method self.variants
        #   @return [Array(Sentdm::Models::TemplateDefinition, Object)]
      end

      # List and detail reads can return a newer version awaiting review (PENDING) or
      # rejected (REJECTED). Null otherwise, including on creation and update.
      #
      # @see Sentdm::Models::Template#pending
      module Pending
        extend Sentdm::Internal::Type::Union

        # An edit of a template that is not what the template sends yet.
        variant -> { Sentdm::Template::Pending::SentDmServicesEndpointsCustomerApIv3TemplatesResponsesTemplatePendingVersionResponse }

        variant Sentdm::Internal::Type::Unknown

        class SentDmServicesEndpointsCustomerApIv3TemplatesResponsesTemplatePendingVersionResponse < Sentdm::Internal::Type::BaseModel
          # @!attribute reason
          #   Why it was rejected
          #
          #   @return [String, nil]
          optional :reason, String, nil?: true

          # @!attribute status
          #   PENDING while it is in review, REJECTED once it was rejected
          #
          #   @return [String, nil]
          optional :status, String

          # @!attribute version
          #   The edit's version number
          #
          #   @return [Integer, nil]
          optional :version, Integer

          # @!method initialize(reason: nil, status: nil, version: nil)
          #   An edit of a template that is not what the template sends yet.
          #
          #   @param reason [String, nil] Why it was rejected
          #
          #   @param status [String] PENDING while it is in review, REJECTED once it was rejected
          #
          #   @param version [Integer] The edit's version number
        end

        # @!method self.variants
        #   @return [Array(Sentdm::Models::Template::Pending::SentDmServicesEndpointsCustomerApIv3TemplatesResponsesTemplatePendingVersionResponse, Object)]
      end
    end
  end
end
