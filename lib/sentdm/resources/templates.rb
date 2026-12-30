# frozen_string_literal: true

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
      # Some parameter documentations has been truncated, see
      # {Sentdm::Models::TemplateCreateParams} for more details.
      #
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
      # own). `created_by_agent_id` in the answer is read-only and not a request field:
      # Sent sets it to the deployed agent whose conversation creates the template (or
      # to the agent the Composer is building), and to null for anyone else. It is a
      # label, not a limit: every agent of the account can see and use every template.
      #
      # To create an auto-reply, the fixed answer to a keyword a contact sends, set
      # `auto_reply_action` and give `auto_reply_keywords`. A template created without
      # `auto_reply_action` is an ordinary one: it never answers a keyword, whatever its
      # name or text says, and cannot be turned into an auto-reply afterwards. An
      # auto-reply takes a legacy `definition` only (for example
      # `{"body": {"multiChannel": {"type": "text", "template": "We are open 9 to 5."}}}`),
      # its text cannot use variables, and it is reviewed by Sent on every channel once
      # submitted and answers only when approved. Left without `name` it is called
      # `Auto-Reply (ACTION)`, for example `Auto-Reply (HELP)`, and left without
      # `category` it is `UTILITY`. The advice below to write templates as STL is not
      # for auto-replies yet.
      #
      # Legacy definitions are deprecated and stop being accepted on 1 March 2027; write
      # templates as STL (an object with `stlVersion`). A request whose `definition` is
      # a legacy one is answered with the headers `Deprecation: true` and
      # `Link: <https://sent.dm/stl/1.0/stl.schema.json>; rel="successor-version"`.
      #
      # @overload create(auto_create_for_sp: nil, auto_reply_action: nil, auto_reply_channel: nil, auto_reply_keywords: nil, auto_reply_number_type: nil, auto_reply_sender: nil, category: nil, channel_definitions: nil, creation_source: nil, definition: nil, language: nil, name: nil, sandbox: nil, submit_for_review: nil, idempotency_key: nil, x_profile_id: nil, request_options: {})
      #
      # @param auto_create_for_sp [Boolean] Body param: Create this template automatically on every sender profile of the or
      #
      # @param auto_reply_action [String, nil] Body param: Makes this template an auto-reply: the category of keyword it answer
      #
      # @param auto_reply_channel [String, nil] Body param: Where the auto-reply applies: `sms`, `whatsapp` or `rcs`. Left out,
      #
      # @param auto_reply_keywords [Array<String>, nil] Body param: The words that trigger the auto-reply (for example `["HOURS", "OPEN"
      #
      # @param auto_reply_number_type [String, nil] Body param: Narrows an `sms` auto-reply to one type of number: `SHORT_CODE`, `SH
      #
      # @param auto_reply_sender [String, nil] Body param: Narrows an `sms` auto-reply to one number or short code the account
      #
      # @param category [String, nil] Body param: Template category: MARKETING, UTILITY, AUTHENTICATION (optional, aut
      #
      # @param channel_definitions [Hash{Symbol=>Object, nil}, nil] Body param: STL documents of channels that send content of their own instead of
      #
      # @param creation_source [String, nil] Body param: Reserved after trimming, ignoring case: from-org-template, from-inhe
      #
      # @param definition [Sentdm::Models::TemplateDefinition, Sentdm::Models::StlDocument] Body param: What a template sends: a legacy definition, or an STL document (an o
      #
      # @param language [String, nil] Body param: Template language code (e.g., en_US) (optional, auto-detected if not
      #
      # @param name [String, nil] Body param: Template display name (optional). When omitted or blank, a name is g
      #
      # @param sandbox [Boolean] Body param: Set to true to simulate this change. Validation can read live data.
      #
      # @param submit_for_review [Boolean] Body param: Whether to submit the template for review after creation (default: f
      #
      # @param idempotency_key [String] Header param: Use a fresh key per operation. Use 1–255 letters, decimal digits,
      #
      # @param x_profile_id [String] Header param: An organization can select one of its profiles. The caller's own U
      #
      # @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Sentdm::Models::APIResponseTemplate]
      #
      # @see Sentdm::Models::TemplateCreateParams
      def create(params = {})
        parsed, options = Sentdm::TemplateCreateParams.dump_request(params)
        header_params = {idempotency_key: "idempotency-key", x_profile_id: "x-profile-id"}
        @client.request(
          method: :post,
          path: "v3/templates",
          headers: parsed.slice(*header_params.keys).transform_keys(header_params),
          body: parsed.except(*header_params.keys),
          model: Sentdm::APIResponseTemplate,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Sentdm::Models::TemplateRetrieveParams} for more details.
      #
      # Retrieves a specific template by its ID. `status` and `definition` describe what
      # the template sends now; for a template written as content (STL,
      # `content_format: content`), `definition` is the STL document, null until a
      # version is approved. `versions` lists the latest version and each older one a
      # channel still needs, newest first, with its content and its review on each
      # channel: `live` says which version a channel sends, and `reviewer` who a channel
      # in review is waiting on (`meta` or `sent`). An edit not submitted yet is listed
      # as `DRAFT`. The `version` query parameter returns that version alone in
      # `versions` (404 when the template has no such version, 400 for a number below
      # 1). A legacy template keeps no earlier versions and lists the current one as
      # version 1. Example:
      # `"definition": { "stlVersion": "1.0", "body": "Your order shipped" }`.
      #
      # @overload retrieve(id, version: nil, x_profile_id: nil, request_options: {})
      #
      # @param id [String] Path param: Template ID from route parameter
      #
      # @param version [Integer, nil] Query param: The one version to return in versions, a number from 1. Without it,
      #
      # @param x_profile_id [String] Header param: An organization can select one of its profiles. The caller's own U
      #
      # @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Sentdm::Models::APIResponseTemplate]
      #
      # @see Sentdm::Models::TemplateRetrieveParams
      def retrieve(id, params = {})
        query_params = [:version]
        parsed, options = Sentdm::TemplateRetrieveParams.dump_request(params)
        query = Sentdm::Internal::Util.encode_query_params(parsed.slice(*query_params))
        @client.request(
          method: :get,
          path: ["v3/templates/%1$s", id],
          query: query,
          headers: parsed.except(*query_params).transform_keys(x_profile_id: "x-profile-id"),
          model: Sentdm::APIResponseTemplate,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Sentdm::Models::TemplateUpdateParams} for more details.
      #
      # Updates an existing template's name, category, language, definition, or submits
      # it for review. `created_by_agent_id` is read-only: no update changes it. While a
      # legacy template is in review (status PENDING, or any channel awaiting a verdict)
      # its definition, category and language are frozen and a resubmission is refused —
      # those requests answer 409 CONFLICT_006. The display name stays editable
      # throughout.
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
      # For DRAFT and REJECTED legacy templates, save edits first and request review
      # separately. `submit_for_review: true` submits the stored version and can return
      # 200 without applying other edits. A change to the `definition`, `category` or
      # `language` of an APPROVED legacy template is always submitted for review, also
      # without `submit_for_review`: the template stops sending until it is approved
      # again. An edit that cannot be submitted is refused, and the template keeps
      # sending what was approved. A requested AUTHENTICATION category becomes UTILITY
      # when the new or retained definition has a header.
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
      #
      # @overload update(id, category: nil, channel_definitions: nil, definition: nil, language: nil, name: nil, sandbox: nil, submit_for_review: nil, idempotency_key: nil, x_profile_id: nil, request_options: {})
      #
      # @param id [String] Path param: Template ID from route parameter
      #
      # @param category [String, nil] Body param: Template category: MARKETING, UTILITY, AUTHENTICATION When nonblank,
      #
      # @param channel_definitions [Hash{Symbol=>Object, nil}, nil] Body param: STL documents of channels that send content of their own instead of
      #
      # @param definition [Sentdm::Models::TemplateDefinition, Sentdm::Models::StlDocument, nil] Body param: What a template sends: a legacy definition, or an STL document (an o
      #
      # @param language [String, nil] Body param: Template language code (e.g., en_US)
      #
      # @param name [String, nil] Body param: Display name. Legacy templates reserve the sent\_ prefix, ignoring
      # le
      #
      # @param sandbox [Boolean] Body param: Set to true to simulate this change. Validation can read live data.
      #
      # @param submit_for_review [Boolean] Body param: Whether to submit the template for review after updating (default: f
      #
      # @param idempotency_key [String] Header param: Use a fresh key per operation. Use 1–255 letters, decimal digits,
      #
      # @param x_profile_id [String] Header param: An organization can select one of its profiles. The caller's own U
      #
      # @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Sentdm::Models::APIResponseTemplate]
      #
      # @see Sentdm::Models::TemplateUpdateParams
      def update(id, params = {})
        parsed, options = Sentdm::TemplateUpdateParams.dump_request(params)
        header_params = {idempotency_key: "idempotency-key", x_profile_id: "x-profile-id"}
        @client.request(
          method: :put,
          path: ["v3/templates/%1$s", id],
          headers: parsed.slice(*header_params.keys).transform_keys(header_params),
          body: parsed.except(*header_params.keys),
          model: Sentdm::APIResponseTemplate,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Sentdm::Models::TemplateListParams} for more details.
      #
      # Retrieves a paginated list of message templates for the authenticated customer.
      # Supports filtering by status, category, and search term. Each template's
      # `channel_statuses` says where it stands on each channel it was submitted for;
      # `definition` is what the template sends now, null for a template written as
      # content (STL) until a version is approved. `GET /v3/templates/{id}` has its
      # versions and their content. `created_by_agent_id` lists the templates one agent
      # created; `created_by_agent_id=none` lists the templates no agent created. Every
      # caller, a deployed agent included, lists and can use every template of its
      # account; the filter only narrows the list.
      #
      # @overload list(category: nil, created_by_agent_id: nil, is_welcome_playground: nil, page: nil, page_size: nil, search: nil, status: nil, x_profile_id: nil, request_options: {})
      #
      # @param category [String, nil] Query param: Optional category filter: MARKETING, UTILITY, AUTHENTICATION
      #
      # @param created_by_agent_id [String, nil] Query param: Optional creator filter: an agent id lists the templates that agent
      #
      # @param is_welcome_playground [Boolean, nil] Query param: Accepted and ignored. It used to filter on the welcome-playground m
      #
      # @param page [Integer] Query param: Page number (1-indexed)
      #
      # @param page_size [Integer] Query param: Number of items per page
      #
      # @param search [String, nil] Query param: Optional search term for filtering templates
      #
      # @param status [String, nil] Query param: Optional status filter: APPROVED, PENDING, REJECTED
      #
      # @param x_profile_id [String] Header param: An organization can select one of its profiles. The caller's own U
      #
      # @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Sentdm::Internal::TemplatesPage<Sentdm::Models::TemplateListItem>]
      #
      # @see Sentdm::Models::TemplateListParams
      def list(params = {})
        query_params =
          [:category, :created_by_agent_id, :is_welcome_playground, :page, :page_size, :search, :status]
        parsed, options = Sentdm::TemplateListParams.dump_request(params)
        query = Sentdm::Internal::Util.encode_query_params(parsed.slice(*query_params))
        @client.request(
          method: :get,
          path: "v3/templates",
          query: query,
          headers: parsed.except(*query_params).transform_keys(x_profile_id: "x-profile-id"),
          page: Sentdm::Internal::TemplatesPage,
          model: Sentdm::TemplateListItem,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Sentdm::Models::TemplateDeleteParams} for more details.
      #
      # Soft-deletes a template and can remove its automatic profile copies. Protected
      # onboarding and required auto-reply templates return 400 BUSINESS_030.
      # `delete_from_meta: true` requests best-effort Meta cleanup, skipped for
      # non-imported drafts and previously deleted templates. An STL template's Meta
      # templates (one for each version registered with Meta) are deleted only with
      # `delete_from_meta: true`; one another template still sends with (an account
      # sharing the WhatsApp Business Account), or one Meta fails to delete, is left at
      # Meta. A 204 confirms local deletion only.
      #
      # @overload delete(id, delete_from_meta: nil, sandbox: nil, x_profile_id: nil, request_options: {})
      #
      # @param id [String] Path param: Template ID from route parameter
      #
      # @param delete_from_meta [Boolean, nil] Body param: Whether to also delete the template from WhatsApp/Meta (optional, de
      #
      # @param sandbox [Boolean] Body param: Set to true to simulate this change. Validation can read live data.
      #
      # @param x_profile_id [String] Header param: An organization can select one of its profiles. The caller's own U
      #
      # @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [nil]
      #
      # @see Sentdm::Models::TemplateDeleteParams
      def delete(id, params = {})
        parsed, options = Sentdm::TemplateDeleteParams.dump_request(params)
        header_params = {x_profile_id: "x-profile-id"}
        @client.request(
          method: :delete,
          path: ["v3/templates/%1$s", id],
          headers: parsed.slice(*header_params.keys).transform_keys(header_params),
          body: parsed.except(*header_params.keys),
          model: NilClass,
          options: options
        )
      end

      # @api private
      #
      # @param client [Sentdm::Client]
      def initialize(client:)
        @client = client
      end
    end
  end
end
