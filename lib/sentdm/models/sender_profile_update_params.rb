# frozen_string_literal: true

module Sentdm
  module Models
    # @see Sentdm::Resources::SenderProfiles#update
    class SenderProfileUpdateParams < Sentdm::Internal::Type::BaseModel
      extend Sentdm::Internal::Type::RequestParameters::Converter
      include Sentdm::Internal::Type::RequestParameters

      # @!attribute id
      #
      #   @return [String]
      required :id, String

      # @!attribute body
      #   Changes a sender profile's own attributes.
      #
      #   Only the profile's own attributes. Its identity, its markets and its compliance
      #   each get a sub-resource of their own; accepting them here as well would give
      #   every one of those fields two writers with different validation, and no way to
      #   say which won.
      #
      #   Supply at least one change. Omitted fields keep their values. Only description
      #   can be cleared with null. Name, short_name and notifications must have a value
      #   when supplied.
      #
      #   @return [Sentdm::Models::SenderProfileUpdateParams::Body]
      required :body, -> { Sentdm::SenderProfileUpdateParams::Body }

      # @!attribute idempotency_key
      #
      #   @return [String, nil]
      optional :idempotency_key, String

      # @!method initialize(id:, body:, idempotency_key: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Sentdm::Models::SenderProfileUpdateParams} for more details.
      #
      #   @param id [String]
      #
      #   @param body [Sentdm::Models::SenderProfileUpdateParams::Body] Changes a sender profile's own attributes.
      #
      #   @param idempotency_key [String]
      #
      #   @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}]

      class Body < Sentdm::Models::MutationRequest
        # @!method initialize
        #   Changes a sender profile's own attributes.
        #
        #   Only the profile's own attributes. Its identity, its markets and its compliance
        #   each get a sub-resource of their own; accepting them here as well would give
        #   every one of those fields two writers with different validation, and no way to
        #   say which won.
        #
        #   Supply at least one change. Omitted fields keep their values. Only description
        #   can be cleared with null. Name, short_name and notifications must have a value
        #   when supplied.
      end
    end
  end
end
