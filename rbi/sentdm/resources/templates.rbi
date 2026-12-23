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
      # `PUT /v3/templates/{id}`.
      sig do
        params(
          auto_create_for_sp: T::Boolean,
          category: T.nilable(String),
          creation_source: T.nilable(String),
          definition: Sentdm::TemplateDefinition::OrHash,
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
        # Body param: Reserved after trimming, ignoring case: from-org-template,
        # from-inherited-template, from-agent and from-mcp.
        creation_source: nil,
        # Body param: Complete definition of a message template including header, body,
        # footer, and buttons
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

      # Retrieves a specific template by its ID. Returns template details including
      # name, category, language, status, and definition.
      sig do
        params(
          id: String,
          x_profile_id: String,
          request_options: Sentdm::RequestOptions::OrHash
        ).returns(Sentdm::APIResponseTemplate)
      end
      def retrieve(
        # Template ID from route parameter
        id,
        # An organization can select one of its profiles. The caller's own UUID leaves
        # scope unchanged. A profile key cannot select another account.
        x_profile_id: nil,
        request_options: {}
      )
      end

      # Updates an existing template's name, category, language, definition, or submits
      # it for review. While the template is in review (status PENDING, or any channel
      # awaiting a verdict) its definition, category and language are frozen and a
      # resubmission is refused — those requests answer 409 CONFLICT_006. The display
      # name stays editable throughout.
      #
      # `definition`, `category` and `language` are editable only from status DRAFT,
      # REJECTED or APPROVED. An edit to any of them on a template in another state
      # (PAUSED, DISABLED or REVOKED) is refused with 400 VALIDATION_001 and the detail
      # "Template (except display name) cannot be updated unless it is in draft or
      # rejected status"; `name` stays editable in every state. `submit_for_review` on a
      # PAUSED, DISABLED or REVOKED template is accepted and answers 200, but opens no
      # review and does not move the status — only the reviewer can reinstate it.
      #
      # For legacy templates, save edits first and request review separately.
      # `submit_for_review: true` submits the stored version and can return 200 without
      # applying other edits. Changes to approved content take effect immediately.
      # Channels in re-review stop sending until approved again. A requested
      # AUTHENTICATION category becomes UTILITY when the new or retained definition has
      # a header.
      #
      # On content-format templates, `definition` or `submit_for_review` can return 409
      # CONFLICT*026. Protected onboarding templates can return 400 BUSINESS_030. Legacy
      # display names reserve the `sent*` prefix.
      sig do
        params(
          id: String,
          category: T.nilable(String),
          definition: T.nilable(Sentdm::TemplateDefinition::OrHash),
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
        # Body param: Complete definition of a message template including header, body,
        # footer, and buttons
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
      # Supports filtering by status, category, and search term.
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
        ).returns(Sentdm::Internal::TemplatesPage[Sentdm::Template])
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
      # non-imported drafts and previously deleted templates. A 204 confirms local
      # deletion only.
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
