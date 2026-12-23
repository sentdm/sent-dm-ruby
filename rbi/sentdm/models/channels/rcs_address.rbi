# typed: strong

module Sentdm
  module Models
    module Channels
      class RcsAddress < Sentdm::Internal::Type::BaseModel
        OrHash = T.type_alias { T.any(Sentdm::Channels::RcsAddress, Sentdm::Internal::AnyHash) }

        sig { returns(String) }
        attr_accessor :city

        sig { returns(String) }
        attr_accessor :country

        sig { returns(String) }
        attr_accessor :postal_code

        sig { returns(String) }
        attr_accessor :state

        sig { returns(String) }
        attr_accessor :street

        # The registered address of the company behind the agent.
        sig do
          params(city: String, country: String, postal_code: String, state: String, street: String)
            .returns(T.attached_class)
        end
        def self.new(city:, country:, postal_code:, state:, street:); end

        sig { override.returns({city: String, country: String, postal_code: String, state: String, street: String}) }
        def to_hash; end
      end
    end
  end
end
