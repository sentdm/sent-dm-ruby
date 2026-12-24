# frozen_string_literal: true

module Sentdm
  module Resources
    # What a phone number actually is, before you send to it.
    #
    # A lookup returns the number's country, line type and carrier, which is what
    # decides whether it is reachable on a channel and what it costs. Worth doing on
    # import rather than on send: a landline in a contact list is a message that can
    # never be delivered.
    class Numbers
      # Some parameter documentations has been truncated, see
      # {Sentdm::Models::NumberLookupParams} for more details.
      #
      # Looks up a normalized phone number. Available fields depend on the provider: a
      # carrier name can be available without line type, porting or VoIP data. The
      # internal fallback can create an index contact and seed channel records for a new
      # number, returning 200 with number, validity, line type and country code when
      # available.
      #
      # @overload lookup(phone_number, x_profile_id: nil, request_options: {})
      #
      # @param phone_number [String]
      #
      # @param x_profile_id [String] An organization can select one of its profiles. The caller's own UUID leaves sco
      #
      # @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}, nil]
      #
      # @return [Sentdm::Models::APIResponseOfNumberLookupResult]
      #
      # @see Sentdm::Models::NumberLookupParams
      def lookup(phone_number, params = {})
        parsed, options = Sentdm::NumberLookupParams.dump_request(params)
        @client.request(
          method: :get,
          path: ["v3/numbers/lookup/%1$s", phone_number],
          headers: parsed.transform_keys(x_profile_id: "x-profile-id"),
          model: Sentdm::APIResponseOfNumberLookupResult,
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
