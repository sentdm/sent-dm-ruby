# typed: strong

module Sentdm
  module Models
    class TemplateRetrieveParams < Sentdm::Internal::Type::BaseModel
      extend Sentdm::Internal::Type::RequestParameters::Converter
      include Sentdm::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(Sentdm::TemplateRetrieveParams, Sentdm::Internal::AnyHash)
        end

      sig { returns(String) }
      attr_accessor :id

      # For a template written as content (STL): the version whose definition and
      # channel_definitions to return, a number from 1. Without it, what the template
      # sends now. A legacy template refuses it.
      sig { returns(T.nilable(Integer)) }
      attr_accessor :version

      sig { returns(T.nilable(String)) }
      attr_reader :x_profile_id

      sig { params(x_profile_id: String).void }
      attr_writer :x_profile_id

      sig do
        params(
          id: String,
          version: T.nilable(Integer),
          x_profile_id: String,
          request_options: Sentdm::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        id:,
        # For a template written as content (STL): the version whose definition and
        # channel_definitions to return, a number from 1. Without it, what the template
        # sends now. A legacy template refuses it.
        version: nil,
        x_profile_id: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            id: String,
            version: T.nilable(Integer),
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
