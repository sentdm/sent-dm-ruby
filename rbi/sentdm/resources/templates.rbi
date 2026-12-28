# typed: strong

module Sentdm
  module Resources
    # Reusable message bodies with named variables.
    #
    # A template is substituted at send time from the values you pass, so the copy
    # lives here rather than in your application. WhatsApp templates additionally need
    # Meta's approval before they can be sent, and a template's channel status reports
    # where that stands — an approved SMS template and an unapproved WhatsApp one are
    # the same template in two states.
    class Templates
      # Creates a new message template with header, body, footer, and buttons. The
      # template can be submitted for review immediately or saved as draft for later
      # submission. `name` is optional: when omitted or blank, a name is generated from
      # the template's content. It can be changed afterwards with
      # `PUT /v3/templates/{id}`. `definition` is either a legacy definition or an STL
      # document (an object with `stlVersion`, see stl.schema.json). An STL template
      # left without `name` or `language` (or with `language` set to `AUTO`) gets them
      # from its text, and one left without `category` gets one too; its optional
      # `channel_definitions` gives channels STL documents of their own (for example
      # `sms`), and `submit_for_review` submits it. It answers `content_format: content`
      # with the STL under `pending` until a version is approved. An STL template's
      # `language` can be changed with `PUT /v3/templates/{id}`; WhatsApp takes it with
      # the next version submitted. An STL document that is not valid answers 400
      # VALIDATION_001 with `details` keyed by the path inside it (for example
      # `definition.buttons.0.url`, or `channel_definitions.sms.body` for a channel's
      # own).
      #
      # Legacy definitions are deprecated and stop being accepted on 1 March 2027; write
      # templates as STL (an object with `stlVersion`). A request whose `definition` is
      # a legacy one is answered with the headers `Deprecation: true` and
      # `Link: <https://sent.dm/stl/1.0/stl.schema.json>; rel="successor-version"`.
      sig do
        params(
          auto_create_for_sp: T::Boolean,
          category: T.nilable(String),
          channel_definitions:
            T.nilable(T::Hash[Symbol, T.nilable(T.anything)]),
          creation_source: T.nilable(String),
          definition:
            T.any(
              Sentdm::TemplateDefinition::OrHash,
              Sentdm::TemplateCreateParams::Definition::StlMessage::OrHash
            ),
          language: T.nilable(String),
          name: T.nilable(String),
          sandbox: T::Boolean,
          submit_for_review: T::Boolean,
          idempotency_key: String,
          x_profile_id: String,
          request_options: Sentdm::RequestOptions::OrHash
        ).returns(Sentdm::APIResponseTemplate)
      end
      def create(
        # Body param: Create this template automatically on every sender profile of the
        # organization, now and in future (default: false). Accepted only from an
        # organization that has been enabled for it, and only at creation — it cannot be
        # changed afterwards.
        auto_create_for_sp: nil,
        # Body param: Template category: MARKETING, UTILITY, AUTHENTICATION (optional,
        # auto-detected if not provided) When nonblank, use MARKETING, UTILITY or
        # AUTHENTICATION.
        category: nil,
        # Body param: STL documents of channels that send content of their own instead of
        # definition, by channel name (for example sms). Only with an STL definition; a
        # null value gives that channel nothing of its own.
        channel_definitions: nil,
        # Body param: Reserved after trimming, ignoring case: from-org-template,
        # from-inherited-template, from-agent and from-mcp.
        creation_source: nil,
        # Body param: A legacy definition, or an STL document (an object with
        # `stlVersion`, see stl.schema.json). Legacy definitions are deprecated and stop
        # being accepted on 1 March 2027; write templates as STL (an object with
        # `stlVersion`).
        definition: nil,
        # Body param: Template language code (e.g., en_US) (optional, auto-detected if not
        # provided)
        language: nil,
        # Body param: Template display name (optional). When omitted or blank, a name is
        # generated from the template's content. It can be changed afterwards with PUT
        # /v3/templates/{id}. Up to 255 characters after trimming.
        name: nil,
        # Body param: Set to true to simulate this change. Validation can read live data.
        # Rate limits and replay handling still apply.
        sandbox: nil,
        # Body param: Whether to submit the template for review after creation (default:
        # false)
        submit_for_review: nil,
        # Header param: Use a fresh key per operation. Use 1–255 letters, decimal digits,
        # hyphens or underscores (ASCII recommended; the server also accepts Unicode
        # letters and decimal digits in a single UTF-16 unit). Other keys are ignored.
        # Eligible stored successes replay for 24 hours; see Idempotency.
        idempotency_key: nil,
        # Header param: An organization can select one of its profiles. The caller's own
        # UUID leaves scope unchanged. A profile key cannot select another account.
        x_profile_id: nil,
        request_options: {}
      )
      end

      # Retrieves a specific template by its ID. `status` and `definition` describe what
      # the template sends now; for a template written as content (STL,
      # `content_format: content`), `definition` is the STL document, null until a
      # version is approved. `versions` lists the latest version and each older one a
      # channel still needs, newest first, with its content and its review on each
      # channel: `live` says which version a channel sends. An edit not submitted yet is
      # listed as `DRAFT`. The `version` query parameter returns that version alone in
      # `versions` (404 when the template has no such version, 400 for a number below
      # 1). A legacy template keeps no earlier versions and lists the current one as
      # version 1. Example:
      # `"definition": { "stlVersion": "1.0", "body": "Your order shipped" }`.
      sig do
        params(
          id: String,
          version: T.nilable(Integer),
          x_profile_id: String,
          request_options: Sentdm::RequestOptions::OrHash
        ).returns(Sentdm::APIResponseTemplate)
      end
      def retrieve(
        # Path param: Template ID from route parameter
        id,
        # Query param: The one version to return in versions, a number from 1. Without it,
        # the latest version and each older one a channel still needs. A legacy template
        # has version 1 only.
        version: nil,
        # Header param: An organization can select one of its profiles. The caller's own
        # UUID leaves scope unchanged. A profile key cannot select another account.
        x_profile_id: nil,
        request_options: {}
      )
      end

      # Updates an existing template's name, category, language, definition, or submits
      # it for review. While a legacy template is in review (status PENDING, or any
      # channel awaiting a verdict) its definition, category and language are frozen and
      # a resubmission is refused — those requests answer 409 CONFLICT_006. The display
      # name stays editable throughout.
      #
      # A legacy template's `definition`, `category` and `language` are editable only
      # from status DRAFT, REJECTED or APPROVED. An edit to any of them on a legacy
      # template in another state (PAUSED, DISABLED or REVOKED) is refused with 400
      # VALIDATION_001 and the detail "Template (except display name) cannot be updated
      # unless it is in draft or rejected status"; `name` stays editable in every state.
      # `submit_for_review` on a PAUSED, DISABLED or REVOKED template is accepted and
      # answers 200, but opens no review and does not move the status — only the
      # reviewer can reinstate it.
      #
      # For legacy templates, save edits first and request review separately.
      # `submit_for_review: true` submits the stored version and can return 200 without
      # applying other edits. Changes to approved content take effect immediately.
      # Channels in re-review stop sending until approved again. A requested
      # AUTHENTICATION category becomes UTILITY when the new or retained definition has
      # a header.
      #
      # Protected onboarding templates can return 400 BUSINESS*030. Legacy display names
      # reserve the `sent*` prefix.
      #
      # None of those status rules applies to an STL template: its draft is editable in
      # any state, also while a version is in review, and what it sends changes only
      # once a submitted version is approved.
      #
      # An STL template (`content_format: content`) takes `definition` as an STL
      # document (an object with `stlVersion`, see stl.schema.json), and
      # `channel_definitions` for channels with a document of their own (for example
      # `rcs`; a null value takes it away). Either replaces the draft;
      # `submit_for_review` then submits it as the next version, or answers the version
      # already submitted when nothing changed. An STL document that is not valid
      # answers 400 VALIDATION_001 with `details` keyed by the path inside it (for
      # example `definition.buttons.0.url`, or `channel_definitions.rcs.body`). A
      # document that fails that schema check writes nothing; a submit refused for
      # readiness keeps the draft just saved (and `name`, `category` and `language`). An
      # STL template's `language` can change at any time. WhatsApp takes it with the
      # next submit, also when the content is unchanged, and keeps sending the approved
      # version in its own language until WhatsApp approves the new one. An STL
      # `definition` or `channel_definitions` on a legacy template answers 400
      # VALIDATION_001, and a legacy `definition` on an STL template answers 409
      # CONFLICT_026.
      #
      # Legacy definitions are deprecated and stop being accepted on 1 March 2027; write
      # templates as STL (an object with `stlVersion`). A request whose `definition` is
      # a legacy one is answered with the headers `Deprecation: true` and
      # `Link: <https://sent.dm/stl/1.0/stl.schema.json>; rel="successor-version"`.
      sig do
        params(
          id: String,
          category: T.nilable(String),
          channel_definitions:
            T.nilable(T::Hash[Symbol, T.nilable(T.anything)]),
          definition:
            T.nilable(
              T.any(
                Sentdm::TemplateDefinition::OrHash,
                Sentdm::TemplateUpdateParams::Definition::StlMessage::OrHash,
                T.anything
              )
            ),
          language: T.nilable(String),
          name: T.nilable(String),
          sandbox: T::Boolean,
          submit_for_review: T::Boolean,
          idempotency_key: String,
          x_profile_id: String,
          request_options: Sentdm::RequestOptions::OrHash
        ).returns(Sentdm::APIResponseTemplate)
      end
      def update(
        # Path param: Template ID from route parameter
        id,
        # Body param: Template category: MARKETING, UTILITY, AUTHENTICATION When nonblank,
        # use MARKETING, UTILITY or AUTHENTICATION.
        category: nil,
        # Body param: STL documents of channels that send content of their own instead of
        # definition, by channel name (for example sms). STL templates only; a null value
        # takes that channel's own document away.
        channel_definitions: nil,
        # Body param: A legacy definition (header, body, footer, buttons), or an STL
        # document (an object with `stlVersion`, see stl.schema.json). An STL document is
        # accepted on an STL template only. Legacy definitions are deprecated and stop
        # being accepted on 1 March 2027; write templates as STL (an object with
        # `stlVersion`).
        definition: nil,
        # Body param: Template language code (e.g., en_US)
        language: nil,
        # Body param: Display name. Legacy templates reserve the sent\_ prefix, ignoring
        # leading whitespace and case.
        name: nil,
        # Body param: Set to true to simulate this change. Validation can read live data.
        # Rate limits and replay handling still apply.
        sandbox: nil,
        # Body param: Whether to submit the template for review after updating (default:
        # false)
        submit_for_review: nil,
        # Header param: Use a fresh key per operation. Use 1–255 letters, decimal digits,
        # hyphens or underscores (ASCII recommended; the server also accepts Unicode
        # letters and decimal digits in a single UTF-16 unit). Other keys are ignored.
        # Eligible stored successes replay for 24 hours; see Idempotency.
        idempotency_key: nil,
        # Header param: An organization can select one of its profiles. The caller's own
        # UUID leaves scope unchanged. A profile key cannot select another account.
        x_profile_id: nil,
        request_options: {}
      )
      end

      # Retrieves a paginated list of message templates for the authenticated customer.
      # Supports filtering by status, category, and search term. Each template's
      # `channel_statuses` says where it stands on each channel it was submitted for;
      # `definition` is what the template sends now, null for a template written as
      # content (STL) until a version is approved. `GET /v3/templates/{id}` has its
      # versions and their content.
      sig do
        params(
          category: T.nilable(String),
          is_welcome_playground: T.nilable(T::Boolean),
          page: Integer,
          page_size: Integer,
          search: T.nilable(String),
          status: T.nilable(String),
          x_profile_id: String,
          request_options: Sentdm::RequestOptions::OrHash
        ).returns(
          Sentdm::Internal::TemplatesPage[Sentdm::TemplatesList::Template]
        )
      end
      def list(
        # Query param: Optional category filter: MARKETING, UTILITY, AUTHENTICATION
        category: nil,
        # Query param: Accepted and ignored. It used to filter on the welcome-playground
        # marker inside a template's LOB details; that filter is gone and nothing reads
        # this value, so sending it neither narrows nor widens the result. Retained only
        # so a client still passing is_welcome_playground keeps binding instead of the
        # request shape changing under it.
        is_welcome_playground: nil,
        # Query param: Page number (1-indexed)
        page: nil,
        # Query param: Number of items per page
        page_size: nil,
        # Query param: Optional search term for filtering templates
        search: nil,
        # Query param: Optional status filter: APPROVED, PENDING, REJECTED
        status: nil,
        # Header param: An organization can select one of its profiles. The caller's own
        # UUID leaves scope unchanged. A profile key cannot select another account.
        x_profile_id: nil,
        request_options: {}
      )
      end

      # Soft-deletes a template and can remove its automatic profile copies. Protected
      # onboarding and required auto-reply templates return 400 BUSINESS_030.
      # `delete_from_meta: true` requests best-effort Meta cleanup, skipped for
      # non-imported drafts and previously deleted templates. An STL template's Meta
      # templates (one for each version registered with Meta) are deleted only with
      # `delete_from_meta: true`; one another template still sends with (an account
      # sharing the WhatsApp Business Account), or one Meta fails to delete, is left at
      # Meta. A 204 confirms local deletion only.
      sig do
        params(
          id: String,
          delete_from_meta: T.nilable(T::Boolean),
          sandbox: T::Boolean,
          x_profile_id: String,
          request_options: Sentdm::RequestOptions::OrHash
        ).void
      end
      def delete(
        # Path param: Template ID from route parameter
        id,
        # Body param: Whether to also delete the template from WhatsApp/Meta (optional,
        # defaults to false)
        delete_from_meta: nil,
        # Body param: Set to true to simulate this change. Validation can read live data.
        # Rate limits and replay handling still apply.
        sandbox: nil,
        # Header param: An organization can select one of its profiles. The caller's own
        # UUID leaves scope unchanged. A profile key cannot select another account.
        x_profile_id: nil,
        request_options: {}
      )
      end

      # @api private
      sig { params(client: Sentdm::Client).returns(T.attached_class) }
      def self.new(client:)
      end
    end
  end
end
