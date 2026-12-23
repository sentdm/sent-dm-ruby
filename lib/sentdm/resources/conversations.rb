# frozen_string_literal: true

module Sentdm
  module Resources
    # Inbound and outbound messages, grouped by the person they are with.
    #
    # A conversation is the thread for one contact across every channel — a reply by
    # SMS and one by WhatsApp belong to the same conversation, because they are the
    # same person talking to you.
    #
    # Read-only. Sending is **Messages**; a reply arrives here and through your
    # webhooks.
    class Conversations
      # Some parameter documentations has been truncated, see
      # {Sentdm::Models::ConversationListParams} for more details.
      #
      # Lists messages across conversations, newest first. Recent messages can take a
      # moment to appear. Excludes WhatsApp Business app echoes and imported history.
      #
      # @overload list(page: nil, page_size: nil, x_profile_id: nil, request_options: {})
      #
      # @param page [Integer] Query param
      #
      # @param page_size [Integer] Query param
      #
      # @param x_profile_id [String] Header param: An organization can select one of its profiles. The caller's own U
      #
      # @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Sentdm::Internal::ConversationsPage<Sentdm::Models::Message>]
      #
      # @see Sentdm::Models::ConversationListParams
      def list(params = {})
        query_params = [:page, :page_size]
        parsed, options = Sentdm::ConversationListParams.dump_request(params)
        query = Sentdm::Internal::Util.encode_query_params(parsed.slice(*query_params))
        @client.request(
          method: :get,
          path: "v3/conversations",
          query: query,
          headers: parsed.except(*query_params).transform_keys(x_profile_id: "x-profile-id"),
          page: Sentdm::Internal::ConversationsPage,
          model: Sentdm::Message,
          options: options
        )
      end

      # Some parameter documentations has been truncated, see
      # {Sentdm::Models::ConversationListMessagesParams} for more details.
      #
      # Lists the authenticated customer's messages in one conversation, newest first.
      # Excludes WhatsApp Business app echoes and imported history.
      #
      # @overload list_messages(id, page: nil, page_size: nil, x_profile_id: nil, request_options: {})
      #
      # @param id [String] Path param: Conversation id from the route.
      #
      # @param page [Integer] Query param
      #
      # @param page_size [Integer] Query param
      #
      # @param x_profile_id [String] Header param: An organization can select one of its profiles. The caller's own U
      #
      # @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Sentdm::Internal::ConversationsPage<Sentdm::Models::Message>]
      #
      # @see Sentdm::Models::ConversationListMessagesParams
      def list_messages(id, params = {})
        query_params = [:page, :page_size]
        parsed, options = Sentdm::ConversationListMessagesParams.dump_request(params)
        query = Sentdm::Internal::Util.encode_query_params(parsed.slice(*query_params))
        @client.request(
          method: :get,
          path: ["v3/conversations/%1$s", id],
          query: query,
          headers: parsed.except(*query_params).transform_keys(x_profile_id: "x-profile-id"),
          page: Sentdm::Internal::ConversationsPage,
          model: Sentdm::Message,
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
