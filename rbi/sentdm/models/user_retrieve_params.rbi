# typed: strong

module Sentdm
  module Models
    class UserRetrieveParams < Sentdm::Internal::Type::BaseModel
      extend Sentdm::Internal::Type::RequestParameters::Converter
      include Sentdm::Internal::Type::RequestParameters

      OrHash = T.type_alias { T.any(Sentdm::UserRetrieveParams, Sentdm::Internal::AnyHash) }

      sig { returns(String) }
      attr_accessor :user_id

      sig { returns(T.nilable(String)) }
      attr_reader :x_profile_id

      sig { params(x_profile_id: String).void }
      attr_writer :x_profile_id

      sig do
        params(user_id: String, x_profile_id: String, request_options: Sentdm::RequestOptions::OrHash)
          .returns(T.attached_class)
      end
      def self.new(user_id:, x_profile_id: nil, request_options: {}); end

      sig { override.returns({user_id: String, x_profile_id: String, request_options: Sentdm::RequestOptions}) }
      def to_hash; end
    end
  end
end
