# typed: strong

module Sentdm
  module Models
    class WebhookListParams < Sentdm::Internal::Type::BaseModel
      extend Sentdm::Internal::Type::RequestParameters::Converter
      include Sentdm::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(Sentdm::WebhookListParams, Sentdm::Internal::AnyHash)
        end

      # Only the webhooks of this Sent agent.
      sig { returns(T.nilable(String)) }
      attr_accessor :agent_id

      # Only webhooks this agent created. Use `none` for webhooks no agent created.
      sig { returns(T.nilable(String)) }
      attr_accessor :created_by_agent_id

      sig { returns(T.nilable(T::Boolean)) }
      attr_accessor :is_active

      sig { returns(T.nilable(Integer)) }
      attr_reader :page

      sig { params(page: Integer).void }
      attr_writer :page

      sig { returns(T.nilable(Integer)) }
      attr_reader :page_size

      sig { params(page_size: Integer).void }
      attr_writer :page_size

      sig { returns(T.nilable(String)) }
      attr_accessor :search

      sig { returns(T.nilable(String)) }
      attr_reader :x_profile_id

      sig { params(x_profile_id: String).void }
      attr_writer :x_profile_id

      sig do
        params(
          agent_id: T.nilable(String),
          created_by_agent_id: T.nilable(String),
          is_active: T.nilable(T::Boolean),
          page: Integer,
          page_size: Integer,
          search: T.nilable(String),
          x_profile_id: String,
          request_options: Sentdm::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # Only the webhooks of this Sent agent.
        agent_id: nil,
        # Only webhooks this agent created. Use `none` for webhooks no agent created.
        created_by_agent_id: nil,
        is_active: nil,
        page: nil,
        page_size: nil,
        search: nil,
        x_profile_id: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            agent_id: T.nilable(String),
            created_by_agent_id: T.nilable(String),
            is_active: T.nilable(T::Boolean),
            page: Integer,
            page_size: Integer,
            search: T.nilable(String),
            x_profile_id: String,
            request_options: Sentdm::RequestOptions
          }
        )
      end
      def to_hash
      end
    end
  end
end
