# frozen_string_literal: true

module Sentdm
  module Models
    # @see Sentdm::Resources::Templates#create
    class TemplateCreateParams < Sentdm::Internal::Type::BaseModel
      extend Sentdm::Internal::Type::RequestParameters::Converter
      include Sentdm::Internal::Type::RequestParameters

      # @!attribute auto_create_for_sp
      #   Create this template automatically on every sender profile of the organization,
      #   now and in future (default: false). Accepted only from an organization that has
      #   been enabled for it, and only at creation — it cannot be changed afterwards.
      #
      #   @return [Boolean, nil]
      optional :auto_create_for_sp, Sentdm::Internal::Type::Boolean

      # @!attribute auto_reply_action
      #   Makes this template an auto-reply: the category of keyword it answers. `OPT_OUT`
      #   (STOP), `OPT_IN` (START), `HELP`, or `OTHER` for keywords of your own. Leave it
      #   out for an ordinary template, which never answers a keyword. Set at creation
      #   only. An auto-reply is written as a legacy `definition`, not an STL document,
      #   and its text cannot use variables: a keyword supplies no values.
      #
      #   @return [String, nil]
      optional :auto_reply_action, String, nil?: true

      # @!attribute auto_reply_channel
      #   Where the auto-reply applies: `sms`, `whatsapp` or `rcs`. Left out, it answers
      #   on the whole account. Set at creation only. Only with `auto_reply_action`.
      #
      #   @return [String, nil]
      optional :auto_reply_channel, String, nil?: true

      # @!attribute auto_reply_keywords
      #   The words that trigger the auto-reply (for example `["HOURS", "OPEN"]`), matched
      #   on the whole message in any case. Required unless `auto_reply_channel` is given
      #   with `OPT_OUT`, `OPT_IN` or `HELP`, which then default to their standard words.
      #   On the whole account those standard words belong to Sent's default replies,
      #   which are added first when the account has none yet: edit the default with
      #   `PUT /v3/templates/{id}` to change what it says, or give words of your own here.
      #   Letters, digits, spaces, hyphens and underscores, up to 50 characters each and
      #   500 together. Only with `auto_reply_action`.
      #
      #   @return [Array<String>, nil]
      optional :auto_reply_keywords, Sentdm::Internal::Type::ArrayOf[String], nil?: true

      # @!attribute auto_reply_number_type
      #   Narrows an `sms` auto-reply to one type of number: `SHORT_CODE`,
      #   `SHORT_CODE_SHARED`, `TOLL_FREE`, `TEN_DLC`, `LOCAL`, `NATIONAL` or `MOBILE`.
      #   Only with `auto_reply_channel` `sms`.
      #
      #   @return [String, nil]
      optional :auto_reply_number_type, String, nil?: true

      # @!attribute auto_reply_sender
      #   Narrows an `sms` auto-reply to one number or short code the account holds (for
      #   example `+15550100200`). Only with `auto_reply_channel` `sms`.
      #
      #   @return [String, nil]
      optional :auto_reply_sender, String, nil?: true

      # @!attribute category
      #   Template category: MARKETING, UTILITY, AUTHENTICATION (optional, auto-detected
      #   if not provided; an auto-reply is UTILITY) When nonblank, use MARKETING, UTILITY
      #   or AUTHENTICATION.
      #
      #   @return [String, nil]
      optional :category, String, nil?: true

      # @!attribute channel_definitions
      #   STL documents of channels that send content of their own instead of definition,
      #   by channel name (for example sms). Only with an STL definition; a null value
      #   gives that channel nothing of its own.
      #
      #   @return [Hash{Symbol=>Object, nil}, nil]
      optional :channel_definitions,
               Sentdm::Internal::Type::HashOf[Sentdm::Internal::Type::Unknown, nil?: true],
               nil?: true

      # @!attribute creation_source
      #   Reserved after trimming, ignoring case: from-org-template,
      #   from-inherited-template, from-agent and from-mcp.
      #
      #   @return [String, nil]
      optional :creation_source, String, nil?: true

      # @!attribute definition
      #   What a template sends: a legacy definition, or an STL document (an object with
      #   `stlVersion`).
      #
      #   @return [Sentdm::Models::TemplateDefinition, Sentdm::Models::StlDocument, nil]
      optional :definition, union: -> { Sentdm::AnyTemplateDefinition }

      # @!attribute language
      #   Template language code (e.g., en_US) (optional, auto-detected if not provided)
      #
      #   @return [String, nil]
      optional :language, String, nil?: true

      # @!attribute name
      #   Template display name (optional). When omitted or blank, a name is generated
      #   from the template's content, and an auto-reply is called `Auto-Reply (ACTION)`,
      #   for example `Auto-Reply (HELP)`. It can be changed afterwards with PUT
      #   /v3/templates/{id}. Up to 255 characters after trimming.
      #
      #   @return [String, nil]
      optional :name, String, nil?: true

      # @!attribute sandbox
      #   Set to true to simulate this change. Validation can read live data. Rate limits
      #   and replay handling still apply.
      #
      #   @return [Boolean, nil]
      optional :sandbox, Sentdm::Internal::Type::Boolean

      # @!attribute submit_for_review
      #   Whether to submit the template for review after creation (default: false)
      #
      #   @return [Boolean, nil]
      optional :submit_for_review, Sentdm::Internal::Type::Boolean

      # @!attribute idempotency_key
      #
      #   @return [String, nil]
      optional :idempotency_key, String

      # @!attribute x_profile_id
      #
      #   @return [String, nil]
      optional :x_profile_id, String

      # @!method initialize(auto_create_for_sp: nil, auto_reply_action: nil, auto_reply_channel: nil, auto_reply_keywords: nil, auto_reply_number_type: nil, auto_reply_sender: nil, category: nil, channel_definitions: nil, creation_source: nil, definition: nil, language: nil, name: nil, sandbox: nil, submit_for_review: nil, idempotency_key: nil, x_profile_id: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Sentdm::Models::TemplateCreateParams} for more details.
      #
      #   @param auto_create_for_sp [Boolean] Create this template automatically on every sender profile of the organization,
      #
      #   @param auto_reply_action [String, nil] Makes this template an auto-reply: the category of keyword it answers. `OPT_OUT`
      #
      #   @param auto_reply_channel [String, nil] Where the auto-reply applies: `sms`, `whatsapp` or `rcs`. Left out, it answers o
      #
      #   @param auto_reply_keywords [Array<String>, nil] The words that trigger the auto-reply (for example `["HOURS", "OPEN"]`), matched
      #
      #   @param auto_reply_number_type [String, nil] Narrows an `sms` auto-reply to one type of number: `SHORT_CODE`, `SHORT_CODE_SHA
      #
      #   @param auto_reply_sender [String, nil] Narrows an `sms` auto-reply to one number or short code the account holds (for e
      #
      #   @param category [String, nil] Template category: MARKETING, UTILITY, AUTHENTICATION (optional, auto-detected i
      #
      #   @param channel_definitions [Hash{Symbol=>Object, nil}, nil] STL documents of channels that send content of their own instead of definition,
      #
      #   @param creation_source [String, nil] Reserved after trimming, ignoring case: from-org-template, from-inherited-templa
      #
      #   @param definition [Sentdm::Models::TemplateDefinition, Sentdm::Models::StlDocument] What a template sends: a legacy definition, or an STL document (an object with `
      #
      #   @param language [String, nil] Template language code (e.g., en_US) (optional, auto-detected if not provided)
      #
      #   @param name [String, nil] Template display name (optional). When omitted or blank, a name is generated fro
      #
      #   @param sandbox [Boolean] Set to true to simulate this change. Validation can read live data. Rate limits
      #
      #   @param submit_for_review [Boolean] Whether to submit the template for review after creation (default: false)
      #
      #   @param idempotency_key [String]
      #
      #   @param x_profile_id [String]
      #
      #   @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}]
    end
  end
end
