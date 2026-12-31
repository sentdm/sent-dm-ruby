# frozen_string_literal: true

module Sentdm
  module Models
    # @see Sentdm::Resources::Webhooks#list
    class WebhookListParams < Sentdm::Internal::Type::BaseModel
      extend Sentdm::Internal::Type::RequestParameters::Converter
      include Sentdm::Internal::Type::RequestParameters

      # @!attribute agent_id
      #   Only the webhooks of this Sent agent.
      #
      #   @return [String, nil]
      optional :agent_id, String, nil?: true

      # @!attribute created_by_agent_id
      #   Only webhooks this agent created. Use `none` for webhooks no agent created.
      #
      #   @return [String, nil]
      optional :created_by_agent_id, String, nil?: true

      # @!attribute is_active
      #
      #   @return [Boolean, nil]
      optional :is_active, Sentdm::Internal::Type::Boolean, nil?: true

      # @!attribute page
      #
      #   @return [Integer, nil]
      optional :page, Integer

      # @!attribute page_size
      #
      #   @return [Integer, nil]
      optional :page_size, Integer

      # @!attribute search
      #
      #   @return [String, nil]
      optional :search, String, nil?: true

      # @!attribute x_profile_id
      #
      #   @return [String, nil]
      optional :x_profile_id, String

      # @!method initialize(agent_id: nil, created_by_agent_id: nil, is_active: nil, page: nil, page_size: nil, search: nil, x_profile_id: nil, request_options: {})
      #   @param agent_id [String, nil] Only the webhooks of this Sent agent.
      #
      #   @param created_by_agent_id [String, nil] Only webhooks this agent created. Use `none` for webhooks no agent created.
      #
      #   @param is_active [Boolean, nil]
      #
      #   @param page [Integer]
      #
      #   @param page_size [Integer]
      #
      #   @param search [String, nil]
      #
      #   @param x_profile_id [String]
      #
      #   @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}]
    end
  end
end
