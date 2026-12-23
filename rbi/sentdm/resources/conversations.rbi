# typed: strong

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
      # Lists messages across conversations, newest first. Recent messages can take a
      # moment to appear. Excludes WhatsApp Business app echoes and imported history.
      sig do
        params(
          page: Integer,
          page_size: Integer,
          x_profile_id: String,
          request_options: Sentdm::RequestOptions::OrHash
        ).returns(Sentdm::Internal::ConversationsPage[Sentdm::Message])
      end
      def list(
        # Query param
        page: nil,
        # Query param
        page_size: nil,
        # Header param: An organization can select one of its profiles. The caller's own
        # UUID leaves scope unchanged. A profile key cannot select another account.
        x_profile_id: nil,
        request_options: {}
      )
      end

      # Lists the authenticated customer's messages in one conversation, newest first.
      # Excludes WhatsApp Business app echoes and imported history.
      sig do
        params(
          id: String,
          page: Integer,
          page_size: Integer,
          x_profile_id: String,
          request_options: Sentdm::RequestOptions::OrHash
        ).returns(Sentdm::Internal::ConversationsPage[Sentdm::Message])
      end
      def list_messages(
        # Path param: Conversation id from the route.
        id,
        # Query param
        page: nil,
        # Query param
        page_size: nil,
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
