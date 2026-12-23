# frozen_string_literal: true

module Sentdm
  module Models
    class TemplateHeader < Sentdm::Internal::Type::BaseModel
      # @!attribute example_url
      #   Request-only. The s.dm URL of the asset Meta's reviewers see —
      #   https://s.dm/s/{ID}, eight uppercase characters, uploaded to s.dm out of band.
      #   NormalizeRichHeader folds it into the synthesized media variable's Props.Sample
      #   and clears it, so it never persists and a stored definition is indistinguishable
      #   from an imported one.
      #
      #   Stricter than the send path on purpose:
      #   TemplateUtils.ValidateMediaVariableValues accepts any absolute https URL for the
      #   per-send asset, because that one is the customer's and may live behind a signed
      #   CDN link. This one is the review sample, has to outlive every resubmission, and
      #   so must be ours. Do not "fix" one to match the other.
      #
      #   @return [String, nil]
      optional :example_url, String, nil?: true

      # @!attribute location
      #   Request-only, location headers only. Normalized into the four reserved
      #   LocationVariableNames variables and cleared, for the same reason as ExampleUrl.
      #
      #   @return [Sentdm::Models::TemplateHeaderLocation, Object, nil]
      optional :location, union: -> { Sentdm::TemplateHeader::Location }, nil?: true

      # @!attribute static_resource
      #   Whether the asset registered at creation is reused when a caller omits the
      #   header's variable at send time. Default false — the caller must supply it per
      #   message, which is the behaviour every existing template has. Written only when
      #   true, so a default-valued header serializes byte-identically to one imported
      #   from Meta.
      #
      #   Stored and validated but not yet honoured at send: that lands with the Resumable
      #   Upload work, alongside the code that lets such a template be approved in the
      #   first place.
      #
      #   @return [Boolean, nil]
      optional :static_resource, Sentdm::Internal::Type::Boolean

      # @!attribute template
      #   The header template text with optional variable placeholders (e.g., "Welcome to
      #   {{0:variable}}")
      #
      #   @return [String, nil]
      optional :template, String

      # @!attribute type
      #   Header kinds supported for Meta submission. Saving a draft can apply text rules
      #   to an unknown kind; submission rejects unsupported kinds. On creation, media
      #   headers require an s.dm sample in example_url or the media variable's sample. On
      #   update it is optional.
      #
      #   text — up to 60 characters, at most one variable. image — png, jpg or jpeg.
      #   video — mp4. gif — mp4, max 3.5MB. WhatsApp renders larger files as an ordinary
      #   video. document — pdf or docx; only the first page is shown as a thumbnail, so
      #   pdf is the practical choice. location — a map pin, supplied through Location.
      #
      #   Kept lowercase because MetaToTemplateConverter writes Meta's format through
      #   ToLowerInvariant() into this field on import, and the two are compared directly.
      #
      #   @return [String, nil]
      optional :type, String, nil?: true

      # @!attribute variables
      #   List of variables used in the header template
      #
      #   @return [Array<Sentdm::Models::TemplateVariable::UnionMember0, Sentdm::Models::TemplateVariable::UnionMember1, Sentdm::Models::TemplateVariable::UnionMember2>, nil]
      optional :variables, -> { Sentdm::Internal::Type::ArrayOf[union: Sentdm::TemplateVariable] }, nil?: true

      # @!method initialize(example_url: nil, location: nil, static_resource: nil, template: nil, type: nil, variables: nil)
      #   Some parameter documentations has been truncated, see
      #   {Sentdm::Models::TemplateHeader} for more details.
      #
      #   Header section of a message template
      #
      #   @param example_url [String, nil] Request-only. The s.dm URL of the asset Meta's reviewers see — https://s.dm/s/{I
      #
      #   @param location [Sentdm::Models::TemplateHeaderLocation, Object, nil] Request-only, location headers only. Normalized into the four reserved
      #
      #   @param static_resource [Boolean] Whether the asset registered at creation is reused when a caller omits the heade
      #
      #   @param template [String] The header template text with optional variable placeholders (e.g., "Welcome to
      #
      #   @param type [String, nil] Header kinds supported for Meta submission. Saving a draft can apply text rules
      #
      #   @param variables [Array<Sentdm::Models::TemplateVariable::UnionMember0, Sentdm::Models::TemplateVariable::UnionMember1, Sentdm::Models::TemplateVariable::UnionMember2>, nil] List of variables used in the header template

      # Request-only, location headers only. Normalized into the four reserved
      # LocationVariableNames variables and cleared, for the same reason as ExampleUrl.
      #
      # @see Sentdm::Models::TemplateHeader#location
      module Location
        extend Sentdm::Internal::Type::Union

        # The map pin a location header drops. Meta wants none of this at creation — the component is just
        # {"type":"header","format":"location"} — so these values exist for Sent: a preview, and the
        # default a StaticResource header falls back to at send.
        variant -> { Sentdm::TemplateHeaderLocation }

        variant Sentdm::Internal::Type::Unknown

        # @!method self.variants
        #   @return [Array(Sentdm::Models::TemplateHeaderLocation, Object)]
      end
    end
  end
end
