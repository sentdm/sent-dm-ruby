# typed: strong

module Sentdm
  module Models
    class TemplateMmsBodyContent < Sentdm::Models::TemplateBodyContent
      OrHash = T.type_alias { T.any(Sentdm::TemplateMmsBodyContent, Sentdm::Internal::AnyHash) }

      sig { returns(T.attached_class) }
      def self.new; end

      sig { override.returns({}) }
      def to_hash; end
    end
  end
end
