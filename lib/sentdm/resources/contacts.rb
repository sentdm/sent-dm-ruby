# frozen_string_literal: true

module Sentdm
  module Resources
    # The people you message, and their channel identities.
    #
    # A contact holds one identity per channel — a phone number, a WhatsApp number —
    # so routing can choose between them for the same person. Opt-out is recorded
    # against the contact and honoured on every send, whichever channel it came
    # through.
    #
    # `GET /v3/contacts/{id}/message-summary` is the per-contact view of what you have
    # sent and what happened to it.
    class Contacts
      # Some parameter documentations has been truncated, see
      # {Sentdm::Models::ContactCreateParams} for more details.
      #
      # Creates a new contact by phone number and associates it with the authenticated
      # customer.
      #
      # @overload create(phone_number:, sandbox: nil, idempotency_key: nil, x_profile_id: nil, request_options: {})
      #
      # @param phone_number [String] Body param: Phone number of the contact to create
      #
      # @param sandbox [Boolean] Body param: Set to true to simulate this change. Validation can read live data.
      #
      # @param idempotency_key [String] Header param: Use a fresh key per operation. Use 1–255 letters, decimal digits,
      #
      # @param x_profile_id [String] Header param: An organization can select one of its profiles. The caller's own U
      #
      # @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Sentdm::Models::APIResponseOfContact]
      #
      # @see Sentdm::Models::ContactCreateParams
      def create(params)
        parsed, options = Sentdm::ContactCreateParams.dump_request(params)
        header_params = {idempotency_key: "idempotency-key", x_profile_id: "x-profile-id"}
        @client.request(
          method: :post,
          path: "v3/contacts",
          headers: parsed.slice(*header_params.keys).transform_keys(header_params),
          body: parsed.except(*header_params.keys),
          model: Sentdm::APIResponseOfContact,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Sentdm::Models::ContactRetrieveParams} for more details.
      #
      # Retrieves a specific contact by their unique identifier. Returns detailed
      # contact information including phone formats, available channels, and opt-out
      # status.
      #
      # @overload retrieve(id, x_profile_id: nil, request_options: {})
      #
      # @param id [String] Contact ID from route parameter
      #
      # @param x_profile_id [String] An organization can select one of its profiles. The caller's own UUID leaves sco
      #
      # @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Sentdm::Models::APIResponseOfContact]
      #
      # @see Sentdm::Models::ContactRetrieveParams
      def retrieve(id, params = {})
        parsed, options = Sentdm::ContactRetrieveParams.dump_request(params)
        @client.request(
          method: :get,
          path: ["v3/contacts/%1$s", id],
          headers: parsed.transform_keys(x_profile_id: "x-profile-id"),
          model: Sentdm::APIResponseOfContact,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Sentdm::Models::ContactUpdateParams} for more details.
      #
      # Updates a contact's default channel and/or opt-out status.
      #
      # @overload update(id, default_channel: nil, opt_out: nil, sandbox: nil, idempotency_key: nil, x_profile_id: nil, request_options: {})
      #
      # @param id [String] Path param: Contact ID from route parameter
      #
      # @param default_channel [String, nil] Body param: Default messaging channel, such as sms, whatsapp or rcs. The channel
      #
      # @param opt_out [Boolean, nil] Body param: Whether the contact has opted out of messaging. Single source of tru
      #
      # @param sandbox [Boolean] Body param: Set to true to simulate this change. Validation can read live data.
      #
      # @param idempotency_key [String] Header param: Use a fresh key per operation. Use 1–255 letters, decimal digits,
      #
      # @param x_profile_id [String] Header param: An organization can select one of its profiles. The caller's own U
      #
      # @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Sentdm::Models::APIResponseOfContact]
      #
      # @see Sentdm::Models::ContactUpdateParams
      def update(id, params = {})
        parsed, options = Sentdm::ContactUpdateParams.dump_request(params)
        header_params = {idempotency_key: "idempotency-key", x_profile_id: "x-profile-id"}
        @client.request(
          method: :patch,
          path: ["v3/contacts/%1$s", id],
          headers: parsed.slice(*header_params.keys).transform_keys(header_params),
          body: parsed.except(*header_params.keys),
          model: Sentdm::APIResponseOfContact,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Sentdm::Models::ContactListParams} for more details.
      #
      # Lists contacts by search term, channel and the agent that created them. A
      # nonblank `phone` selects a single contact instead, bypassing those filters and
      # paging. An unmatched phone returns 404.
      #
      # @overload list(channel: nil, created_by_agent_id: nil, page: nil, page_size: nil, phone: nil, search: nil, x_profile_id: nil, request_options: {})
      #
      # @param channel [String, nil] Query param: Optional channel filter (sms, whatsapp)
      #
      # @param created_by_agent_id [String, nil] Query param: Only contacts this agent created. Use `none` for contacts with no a
      #
      # @param page [Integer] Query param: Page number (1-indexed)
      #
      # @param page_size [Integer] Query param: Number of items per page
      #
      # @param phone [String, nil] Query param: Optional phone number filter (alternative to list view)
      #
      # @param search [String, nil] Query param: Optional search term for filtering contacts
      #
      # @param x_profile_id [String] Header param: An organization can select one of its profiles. The caller's own U
      #
      # @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Sentdm::Internal::ContactsPage<Sentdm::Models::ContactResponse>]
      #
      # @see Sentdm::Models::ContactListParams
      def list(params = {})
        query_params = [:channel, :created_by_agent_id, :page, :page_size, :phone, :search]
        parsed, options = Sentdm::ContactListParams.dump_request(params)
        query = Sentdm::Internal::Util.encode_query_params(parsed.slice(*query_params))
        @client.request(
          method: :get,
          path: "v3/contacts",
          query: query,
          headers: parsed.except(*query_params).transform_keys(x_profile_id: "x-profile-id"),
          page: Sentdm::Internal::ContactsPage,
          model: Sentdm::ContactResponse,
          options: options
        )
      end

      # @deprecated
      #
      # Some parameter documentations has been truncated, see
      # {Sentdm::Models::ContactDeleteParams} for more details.
      #
      # **Deprecated.** Use `PATCH /v3/contacts/{id}` with `{"opt_out": true}` instead,
      # and expect this to be removed in a future release. It still behaves exactly as
      # before, so nothing needs to change today.
      #
      # Opting out stops sends while keeping the contact visible. Deletion removes the
      # association. Sent retains opt-out history and restores the opt-out when the
      # contact is added again.
      #
      # Dissociates a contact from the authenticated customer.
      #
      # @overload delete(id, sandbox: nil, x_profile_id: nil, request_options: {})
      #
      # @param id [String] Path param: Contact ID from route parameter
      #
      # @param sandbox [Boolean] Body param: Set to true to simulate this change. Validation can read live data.
      #
      # @param x_profile_id [String] Header param: An organization can select one of its profiles. The caller's own U
      #
      # @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [nil]
      #
      # @see Sentdm::Models::ContactDeleteParams
      def delete(id, params = {})
        parsed, options = Sentdm::ContactDeleteParams.dump_request(params)
        header_params = {x_profile_id: "x-profile-id"}
        @client.request(
          method: :delete,
          path: ["v3/contacts/%1$s", id],
          headers: parsed.slice(*header_params.keys).transform_keys(header_params),
          body: parsed.except(*header_params.keys),
          model: NilClass,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Sentdm::Models::ContactRetrieveMessageSummaryParams} for more details.
      #
      # Returns counts, time bounds and channels. Per-channel percentages exclude
      # FILTERED, BLOCKED, SCHEDULED and CANCELLED from the denominator; counts and
      # channels include them. Success: SENT, DELIVERED or READ outbound, RECEIVED
      # inbound. Failure: FAILED.
      #
      # @overload retrieve_message_summary(contact_id, x_profile_id: nil, request_options: {})
      #
      # @param contact_id [String]
      #
      # @param x_profile_id [String] An organization can select one of its profiles. The caller's own UUID leaves sco
      #
      # @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Sentdm::Models::APIResponseOfContactMessageSummary]
      #
      # @see Sentdm::Models::ContactRetrieveMessageSummaryParams
      def retrieve_message_summary(contact_id, params = {})
        parsed, options = Sentdm::ContactRetrieveMessageSummaryParams.dump_request(params)
        @client.request(
          method: :get,
          path: ["v3/contacts/%1$s/message-summary", contact_id],
          headers: parsed.transform_keys(x_profile_id: "x-profile-id"),
          model: Sentdm::APIResponseOfContactMessageSummary,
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
