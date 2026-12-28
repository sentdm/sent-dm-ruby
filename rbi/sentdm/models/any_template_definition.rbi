# typed: strong

module Sentdm
  module Models
    # What a template sends: a legacy definition, or an STL document (an object with
    # `stlVersion`).
    module AnyTemplateDefinition
      extend Sentdm::Internal::Type::Union

      Variants =
        T.type_alias { T.any(Sentdm::TemplateDefinition, Sentdm::StlDocument) }

      sig do
        override.returns(T::Array[Sentdm::AnyTemplateDefinition::Variants])
      end
      def self.variants
      end
    end
  end
end
