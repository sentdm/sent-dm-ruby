# frozen_string_literal: true

module Sentdm
  module Models
    class TemplateVersion < Sentdm::Internal::Type::BaseModel
      # @!attribute channel_definitions
      #   For a template written as content (STL): the content of the channels that have
      #   their own, by channel. A channel not listed uses definition. Omitted when there
      #   is none.
      #
      #   @return [Hash{Symbol=>Sentdm::Models::TemplateDefinition, Sentdm::Models::StlDocument}, nil]
      optional :channel_definitions,
               -> { Sentdm::Internal::Type::HashOf[union: Sentdm::AnyTemplateDefinition] },
               nil?: true

      # @!attribute channels
      #   The review on each channel, in canonical order: sms, whatsapp, rcs, mms. A
      #   channel whose content did not change is not reviewed again and stays on its
      #   older version, which is listed too.
      #
      #   @return [Array<Sentdm::Models::TemplateVersionChannel>, nil]
      optional :channels, -> { Sentdm::Internal::Type::ArrayOf[Sentdm::TemplateVersionChannel] }

      # @!attribute definition
      #   What a template sends: a legacy definition, or an STL document (an object with
      #   `stlVersion`).
      #
      #   @return [Sentdm::Models::TemplateDefinition, Sentdm::Models::StlDocument, nil]
      optional :definition, union: -> { Sentdm::AnyTemplateDefinition }, nil?: true

      # @!attribute status
      #   DRAFT for an edit not submitted yet, PENDING while it is in review, APPROVED
      #   once at least one channel approved it, REJECTED when no channel approved it or
      #   is reviewing it, or SUPERSEDED when a newer version replaced it before it was
      #   decided. A legacy template's is the template's own status.
      #
      #   @return [String, nil]
      optional :status, String

      # @!attribute submitted_at
      #   When it was submitted for review. Null for a draft, and for a legacy template,
      #   which does not record it.
      #
      #   @return [Time, nil]
      optional :submitted_at, Time, nil?: true

      # @!attribute version
      #   1 for the first version, counting up
      #
      #   @return [Integer, nil]
      optional :version, Integer

      # @!method initialize(channel_definitions: nil, channels: nil, definition: nil, status: nil, submitted_at: nil, version: nil)
      #   Some parameter documentations has been truncated, see
      #   {Sentdm::Models::TemplateVersion} for more details.
      #
      #   One version of a template.
      #
      #   @param channel_definitions [Hash{Symbol=>Sentdm::Models::TemplateDefinition, Sentdm::Models::StlDocument}, nil] For a template written as content (STL): the content of the channels that have t
      #
      #   @param channels [Array<Sentdm::Models::TemplateVersionChannel>] The review on each channel, in canonical order: sms, whatsapp, rcs, mms. A chann
      #
      #   @param definition [Sentdm::Models::TemplateDefinition, Sentdm::Models::StlDocument, nil] What a template sends: a legacy definition, or an STL document (an object with `
      #
      #   @param status [String] DRAFT for an edit not submitted yet, PENDING while it is in review, APPROVED onc
      #
      #   @param submitted_at [Time, nil] When it was submitted for review. Null for a draft, and for a legacy template, w
      #
      #   @param version [Integer] 1 for the first version, counting up
    end
  end
end
