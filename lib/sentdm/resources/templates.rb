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
      # `PUT /v3/templates/{id}`.
      #
      # @overload create(auto_create_for_sp: nil, category: nil, creation_source: nil, definition: nil, language: nil, name: nil, sandbox: nil, submit_for_review: nil, idempotency_key: nil, x_profile_id: nil, request_options: {})
      #
      # @param auto_create_for_sp [Boolean] Body param: Create this template automatically on every sender profile of the or
      #
      # @param category [Symbol, Sentdm::Models::TemplateCreateParams::Category, nil] Body param: Template category: MARKETING, UTILITY, AUTHENTICATION (optional, aut
      #
      # @param creation_source [String, nil] Body param: Reserved after trimming, ignoring case: from-org-template, from-inhe
      #
      # @param definition [Sentdm::Models::TemplateDefinition] Body param: Complete definition of a message template including header, body, fo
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
      # Retrieves a specific template by its ID. Returns template details including
      # name, category, language, status, and definition.
      #
      # @overload retrieve(id, x_profile_id: nil, request_options: {})
      #
      # @param id [String] Template ID from route parameter
      #
      # @param x_profile_id [String] An organization can select one of its profiles. The caller's own UUID leaves sco
      #
      # @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Sentdm::Models::APIResponseTemplate]
      #
      # @see Sentdm::Models::TemplateRetrieveParams
      def retrieve(id, params = {})
        parsed, options = Sentdm::TemplateRetrieveParams.dump_request(params)
        @client.request(
          method: :get,
          path: ["v3/templates/%1$s", id],
          headers: parsed.transform_keys(x_profile_id: "x-profile-id"),
          model: Sentdm::APIResponseTemplate,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Sentdm::Models::TemplateUpdateParams} for more details.
      #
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
      #
      # @overload update(id, category: nil, definition: nil, language: nil, name: nil, sandbox: nil, submit_for_review: nil, idempotency_key: nil, x_profile_id: nil, request_options: {})
      #
      # @param id [String] Path param: Template ID from route parameter
      #
      # @param category [Symbol, Sentdm::Models::TemplateUpdateParams::Category, nil] Body param: Template category: MARKETING, UTILITY, AUTHENTICATION
      #
      # @param definition [Sentdm::Models::TemplateDefinition, Object, nil] Body param: Template definition including header, body, footer, and buttons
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
      # Supports filtering by status, category, and search term.
      #
      # @overload list(category: nil, is_welcome_playground: nil, page: nil, page_size: nil, search: nil, status: nil, x_profile_id: nil, request_options: {})
      #
      # @param category [String, nil] Query param: Optional category filter: MARKETING, UTILITY, AUTHENTICATION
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
      # @return [Sentdm::Internal::TemplatesPage<Sentdm::Models::Template>]
      #
      # @see Sentdm::Models::TemplateListParams
      def list(params = {})
        query_params = [:category, :is_welcome_playground, :page, :page_size, :search, :status]
        parsed, options = Sentdm::TemplateListParams.dump_request(params)
        query = Sentdm::Internal::Util.encode_query_params(parsed.slice(*query_params))
        @client.request(
          method: :get,
          path: "v3/templates",
          query: query,
          headers: parsed.except(*query_params).transform_keys(x_profile_id: "x-profile-id"),
          page: Sentdm::Internal::TemplatesPage,
          model: Sentdm::Template,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Sentdm::Models::TemplateDeleteParams} for more details.
      #
      # Soft-deletes a template and can remove its automatic profile copies. Protected
      # onboarding and required auto-reply templates return 400 BUSINESS_030.
      # `delete_from_meta: true` requests best-effort Meta cleanup, skipped for
      # non-imported drafts and previously deleted templates. A 204 confirms local
      # deletion only.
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
