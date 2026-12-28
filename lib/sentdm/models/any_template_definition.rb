# frozen_string_literal: true

module Sentdm
  module Models
    # What a template sends: a legacy definition, or an STL document (an object with
    # `stlVersion`).
    module AnyTemplateDefinition
      extend Sentdm::Internal::Type::Union

      # Complete definition of a message template including header, body, footer, and buttons (the legacy definition).
      # Legacy definitions are deprecated and stop being accepted on 1 March 2027; write templates as STL (an object with `stlVersion`).
      variant -> { Sentdm::TemplateDefinition }

      # One message written in STL. Shared properties work on every channel that has the feature; x_<channel> blocks hold features only one channel has. Channel limits live in the descriptions, not in the shared properties, because they differ per channel. Extension blocks do encode their channel's limits.
      variant -> { Sentdm::StlDocument }

      # @!method self.variants
      #   @return [Array(Sentdm::Models::TemplateDefinition, Sentdm::Models::StlDocument)]
    end
  end
end
