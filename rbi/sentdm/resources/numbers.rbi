# typed: strong

module Sentdm
  module Resources
    # What a phone number actually is, before you send to it.
    #
    # A lookup returns the number's country, line type and carrier, which is what
    # decides whether it is reachable on a channel and what it costs. Worth doing on
    # import rather than on send: a landline in a contact list is a message that can
    # never be delivered.
    class Numbers
      # Looks up a normalized phone number. Available fields depend on the provider: a
      # carrier name can be available without line type, porting or VoIP data. The
      # internal fallback can create an index contact and seed channel records for a new
      # number, returning 200 with number, validity, line type and country code when
      # available.
      sig do
        params(
          phone_number: String,
          x_profile_id: String,
          request_options: Sentdm::RequestOptions::OrHash
        ).returns(Sentdm::APIResponseOfNumberLookupResult)
      end
      def lookup(
        phone_number,
        # An organization can select one of its profiles. The caller's own UUID leaves
        # scope unchanged. A profile key cannot select another account.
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
