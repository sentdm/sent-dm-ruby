# typed: strong

module Sentdm
  module Models
    module Voice
      class CatalogueListParams < Sentdm::Internal::Type::BaseModel
        extend Sentdm::Internal::Type::RequestParameters::Converter
        include Sentdm::Internal::Type::RequestParameters

        OrHash = T.type_alias { T.any(Sentdm::Voice::CatalogueListParams, Sentdm::Internal::AnyHash) }

        sig { returns(T.nilable(String)) }
        attr_reader :x_profile_id

        sig { params(x_profile_id: String).void }
        attr_writer :x_profile_id

        sig { params(x_profile_id: String, request_options: Sentdm::RequestOptions::OrHash).returns(T.attached_class) }
        def self.new(x_profile_id: nil, request_options: {}); end

        sig { override.returns({x_profile_id: String, request_options: Sentdm::RequestOptions}) }
        def to_hash; end
      end
    end
  end
end
