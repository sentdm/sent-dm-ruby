# typed: strong

module Sentdm
  module Models
    class TemplateListItem < Sentdm::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Sentdm::TemplateListItem, Sentdm::Internal::AnyHash)
        end

      # Which customer owns this — the key's own, or the profile named in x-profile-id.
      # Says whose resource this is, which the resource's own id does not.
      sig { returns(String) }
      attr_accessor :customer_id

      # Unique template identifier
      sig { returns(T.nilable(String)) }
      attr_reader :id

      sig { params(id: String).void }
      attr_writer :id

      # Which consent keyword this template answers, when it is one of Sent's
      # auto-replies: OPT_IN, OPT_OUT, HELP, or OTHER for a customer-defined keyword.
      # Null for an ordinary template, and omitted from the response, so its presence is
      # the answer to "is this an auto-reply".
      #
      # Deliberately not required, unlike CustomerId, even though the same "no single
      # mapper" argument applies: NJsonSchema publishes a C# required member in the
      # schema's required array, so the contract would have advertised a field this
      # response omits for every ordinary template, and a generated client could refuse
      # the common case. A compile-time guard is not worth a wrong published contract.
      # Every mapping site sets it explicitly, and TemplateResponseSchemaTests pins the
      # field as optional so it cannot be reintroduced.
      sig { returns(T.nilable(String)) }
      attr_accessor :auto_reply_action

      # Where the auto-reply applies, with auto_reply_number_type and auto_reply_sender:
      # the channel (sms, whatsapp, rcs), on sms narrowed to one number type or one of
      # the account's own numbers. All absent: the whole account. Read-only here; set in
      # the dashboard.
      sig { returns(T.nilable(String)) }
      attr_accessor :auto_reply_channel

      sig { returns(T.nilable(String)) }
      attr_accessor :auto_reply_number_type

      sig { returns(T.nilable(String)) }
      attr_accessor :auto_reply_sender

      # Template category: MARKETING, UTILITY, AUTHENTICATION
      sig { returns(T.nilable(String)) }
      attr_reader :category

      sig { params(category: String).void }
      attr_writer :category

      # Where the template stands on each channel it was submitted for, in canonical
      # order (sms, whatsapp, rcs, mms). A channel sends the template only while its
      # entry is APPROVED, whatever status says of the template as a whole. Empty for a
      # template that was never submitted. GET /v3/templates/{id} has it per version, in
      # versions.
      sig { returns(T.nilable(T::Array[Sentdm::TemplateChannelStatus])) }
      attr_reader :channel_statuses

      sig do
        params(
          channel_statuses: T::Array[Sentdm::TemplateChannelStatus::OrHash]
        ).void
      end
      attr_writer :channel_statuses

      # The channels this template's definition can render on, in canonical order: sms,
      # whatsapp, rcs, mms.
      #
      # Derived from the definition's body, mirroring each channel's send-time fallback
      # chain, so a channel is listed only when a real body would be produced for it:
      # SMS reads sms ?? multiChannel, WhatsApp reads whatsapp ?? multiChannel, and RCS
      # and MMS read rcs ?? multiChannel ?? sms and mms ?? multiChannel ?? sms. A
      # multiChannel body therefore reports all four, and the extra SMS fallback is why
      # an sms/whatsapp pair reports RCS and MMS too.
      #
      # This says what the content can render on, not what may be sent: sending also
      # needs the template approved for that channel, and MMS needs an attachment, from
      # media_urls or the template's mms body.
      sig { returns(T.nilable(T::Array[String])) }
      attr_accessor :channels

      # legacy for a template with a definition, or content for one written as content
      # (STL)
      sig { returns(T.nilable(String)) }
      attr_reader :content_format

      sig { params(content_format: String).void }
      attr_writer :content_format

      # When the template was created
      sig { returns(T.nilable(Time)) }
      attr_reader :created_at

      sig { params(created_at: Time).void }
      attr_writer :created_at

      # What the template sends, in the shape a create or an update takes, so a caller
      # can read what the template says before it sends it. For a template written as
      # content (STL), the document of the newest version some channel sends, null while
      # none does. versions on GET /v3/templates/{id} has each version's, and says which
      # one a channel sends.
      sig { returns(T.nilable(Sentdm::TemplateListItem::Definition::Variants)) }
      attr_accessor :definition

      # Whether the template is published and active
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :is_published

      sig { params(is_published: T::Boolean).void }
      attr_writer :is_published

      # Template language code (e.g., en_US)
      sig { returns(T.nilable(String)) }
      attr_reader :language

      sig { params(language: String).void }
      attr_writer :language

      # Template display name
      sig { returns(T.nilable(String)) }
      attr_reader :name

      sig { params(name: String).void }
      attr_writer :name

      # The template's slug: a stable, URL-safe name a send can use in place of the id
      # (template.slug on POST /v3/messages). Given at creation from the name and never
      # changed.
      sig { returns(T.nilable(String)) }
      attr_accessor :slug

      # Template status: DRAFT, PENDING, APPROVED, REJECTED, PAUSED, DISABLED or
      # REVOKED. A template created with submit_for_review: false starts as DRAFT and
      # stays there until it is submitted.
      #
      # Describes what the template sends, as do channels and variables: while an edit
      # of an approved template is in review, or after it was rejected, the template
      # stays APPROVED and keeps sending its approved content, and GET
      # /v3/templates/{id} lists the edit in versions.
      sig { returns(T.nilable(String)) }
      attr_reader :status

      sig { params(status: String).void }
      attr_writer :status

      # When the template was last updated
      sig { returns(T.nilable(Time)) }
      attr_accessor :updated_at

      # Template variables for personalization
      sig { returns(T.nilable(T::Array[String])) }
      attr_accessor :variables

      # A template as GET /v3/templates lists it: where it stands on each channel,
      # without its versions.
      sig do
        params(
          customer_id: String,
          id: String,
          auto_reply_action: T.nilable(String),
          auto_reply_channel: T.nilable(String),
          auto_reply_number_type: T.nilable(String),
          auto_reply_sender: T.nilable(String),
          category: String,
          channel_statuses: T::Array[Sentdm::TemplateChannelStatus::OrHash],
          channels: T.nilable(T::Array[String]),
          content_format: String,
          created_at: Time,
          definition:
            T.nilable(
              T.any(
                Sentdm::TemplateDefinition::OrHash,
                Sentdm::StlDocument::OrHash
              )
            ),
          is_published: T::Boolean,
          language: String,
          name: String,
          slug: T.nilable(String),
          status: String,
          updated_at: T.nilable(Time),
          variables: T.nilable(T::Array[String])
        ).returns(T.attached_class)
      end
      def self.new(
        # Which customer owns this — the key's own, or the profile named in x-profile-id.
        # Says whose resource this is, which the resource's own id does not.
        customer_id:,
        # Unique template identifier
        id: nil,
        # Which consent keyword this template answers, when it is one of Sent's
        # auto-replies: OPT_IN, OPT_OUT, HELP, or OTHER for a customer-defined keyword.
        # Null for an ordinary template, and omitted from the response, so its presence is
        # the answer to "is this an auto-reply".
        #
        # Deliberately not required, unlike CustomerId, even though the same "no single
        # mapper" argument applies: NJsonSchema publishes a C# required member in the
        # schema's required array, so the contract would have advertised a field this
        # response omits for every ordinary template, and a generated client could refuse
        # the common case. A compile-time guard is not worth a wrong published contract.
        # Every mapping site sets it explicitly, and TemplateResponseSchemaTests pins the
        # field as optional so it cannot be reintroduced.
        auto_reply_action: nil,
        # Where the auto-reply applies, with auto_reply_number_type and auto_reply_sender:
        # the channel (sms, whatsapp, rcs), on sms narrowed to one number type or one of
        # the account's own numbers. All absent: the whole account. Read-only here; set in
        # the dashboard.
        auto_reply_channel: nil,
        auto_reply_number_type: nil,
        auto_reply_sender: nil,
        # Template category: MARKETING, UTILITY, AUTHENTICATION
        category: nil,
        # Where the template stands on each channel it was submitted for, in canonical
        # order (sms, whatsapp, rcs, mms). A channel sends the template only while its
        # entry is APPROVED, whatever status says of the template as a whole. Empty for a
        # template that was never submitted. GET /v3/templates/{id} has it per version, in
        # versions.
        channel_statuses: nil,
        # The channels this template's definition can render on, in canonical order: sms,
        # whatsapp, rcs, mms.
        #
        # Derived from the definition's body, mirroring each channel's send-time fallback
        # chain, so a channel is listed only when a real body would be produced for it:
        # SMS reads sms ?? multiChannel, WhatsApp reads whatsapp ?? multiChannel, and RCS
        # and MMS read rcs ?? multiChannel ?? sms and mms ?? multiChannel ?? sms. A
        # multiChannel body therefore reports all four, and the extra SMS fallback is why
        # an sms/whatsapp pair reports RCS and MMS too.
        #
        # This says what the content can render on, not what may be sent: sending also
        # needs the template approved for that channel, and MMS needs an attachment, from
        # media_urls or the template's mms body.
        channels: nil,
        # legacy for a template with a definition, or content for one written as content
        # (STL)
        content_format: nil,
        # When the template was created
        created_at: nil,
        # What the template sends, in the shape a create or an update takes, so a caller
        # can read what the template says before it sends it. For a template written as
        # content (STL), the document of the newest version some channel sends, null while
        # none does. versions on GET /v3/templates/{id} has each version's, and says which
        # one a channel sends.
        definition: nil,
        # Whether the template is published and active
        is_published: nil,
        # Template language code (e.g., en_US)
        language: nil,
        # Template display name
        name: nil,
        # The template's slug: a stable, URL-safe name a send can use in place of the id
        # (template.slug on POST /v3/messages). Given at creation from the name and never
        # changed.
        slug: nil,
        # Template status: DRAFT, PENDING, APPROVED, REJECTED, PAUSED, DISABLED or
        # REVOKED. A template created with submit_for_review: false starts as DRAFT and
        # stays there until it is submitted.
        #
        # Describes what the template sends, as do channels and variables: while an edit
        # of an approved template is in review, or after it was rejected, the template
        # stays APPROVED and keeps sending its approved content, and GET
        # /v3/templates/{id} lists the edit in versions.
        status: nil,
        # When the template was last updated
        updated_at: nil,
        # Template variables for personalization
        variables: nil
      )
      end

      sig do
        override.returns(
          {
            customer_id: String,
            id: String,
            auto_reply_action: T.nilable(String),
            auto_reply_channel: T.nilable(String),
            auto_reply_number_type: T.nilable(String),
            auto_reply_sender: T.nilable(String),
            category: String,
            channel_statuses: T::Array[Sentdm::TemplateChannelStatus],
            channels: T.nilable(T::Array[String]),
            content_format: String,
            created_at: Time,
            definition:
              T.nilable(Sentdm::TemplateListItem::Definition::Variants),
            is_published: T::Boolean,
            language: String,
            name: String,
            slug: T.nilable(String),
            status: String,
            updated_at: T.nilable(Time),
            variables: T.nilable(T::Array[String])
          }
        )
      end
      def to_hash
      end

      # What the template sends, in the shape a create or an update takes, so a caller
      # can read what the template says before it sends it. For a template written as
      # content (STL), the document of the newest version some channel sends, null while
      # none does. versions on GET /v3/templates/{id} has each version's, and says which
      # one a channel sends.
      module Definition
        extend Sentdm::Internal::Type::Union

        Variants =
          T.type_alias do
            T.any(Sentdm::TemplateDefinition, Sentdm::StlDocument)
          end

        sig do
          override.returns(
            T::Array[Sentdm::TemplateListItem::Definition::Variants]
          )
        end
        def self.variants
        end
      end
    end
  end
end
