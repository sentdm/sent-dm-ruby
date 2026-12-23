# typed: strong

module Sentdm
  module Models
    class SenderProfileRetrieveParams < Sentdm::Internal::Type::BaseModel
      extend Sentdm::Internal::Type::RequestParameters::Converter
      include Sentdm::Internal::Type::RequestParameters

      OrHash = T.type_alias { T.any(Sentdm::SenderProfileRetrieveParams, Sentdm::Internal::AnyHash) }

      sig { returns(String) }
      attr_accessor :id

      sig { params(id: String, request_options: Sentdm::RequestOptions::OrHash).returns(T.attached_class) }
      def self.new(id:, request_options: {}); end

      sig { override.returns({id: String, request_options: Sentdm::RequestOptions}) }
      def to_hash; end
    end
  end
end
