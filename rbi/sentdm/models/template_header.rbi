# typed: strong

module Sentdm
  module Models
    class TemplateHeader < Sentdm::Internal::Type::BaseModel
      OrHash = T.type_alias { T.any(Sentdm::TemplateHeader, Sentdm::Internal::AnyHash) }

      # Request-only. The s.dm URL of the asset Meta's reviewers see —
      # https://s.dm/s/{ID}, eight uppercase characters, uploaded to s.dm out of band.
      # NormalizeRichHeader folds it into the synthesized media variable's Props.Sample
      # and clears it, so it never persists and a stored definition is indistinguishable
      # from an imported one.
      #
      # Stricter than the send path on purpose:
      # TemplateUtils.ValidateMediaVariableValues accepts any absolute https URL for the
      # per-send asset, because that one is the customer's and may live behind a signed
      # CDN link. This one is the review sample, has to outlive every resubmission, and
      # so must be ours. Do not "fix" one to match the other.
      sig { returns(T.nilable(String)) }
      attr_accessor :example_url

      # Request-only, location headers only. Normalized into the four reserved
      # LocationVariableNames variables and cleared, for the same reason as ExampleUrl.
      sig { returns(T.nilable(T.any(Sentdm::TemplateHeaderLocation, T.anything))) }
      attr_accessor :location

      # Whether the asset registered at creation is reused when a caller omits the
      # header's variable at send time. Default false — the caller must supply it per
      # message, which is the behaviour every existing template has. Written only when
      # true, so a default-valued header serializes byte-identically to one imported
      # from Meta.
      #
      # Stored and validated but not yet honoured at send: that lands with the Resumable
      # Upload work, alongside the code that lets such a template be approved in the
      # first place.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :static_resource

      sig { params(static_resource: T::Boolean).void }
      attr_writer :static_resource

      # The header template text with optional variable placeholders (e.g., "Welcome to
      # {{0:variable}}")
      sig { returns(T.nilable(String)) }
      attr_reader :template

      sig { params(template: String).void }
      attr_writer :template

      # Header kinds supported for Meta submission. Saving a draft can apply text rules
      # to an unknown kind; submission rejects unsupported kinds. On creation, media
      # headers require an s.dm sample in example_url or the media variable's sample. On
      # update it is optional.
      #
      # text — up to 60 characters, at most one variable. image — png, jpg or jpeg.
      # video — mp4. gif — mp4, max 3.5MB. WhatsApp renders larger files as an ordinary
      # video. document — pdf or docx; only the first page is shown as a thumbnail, so
      # pdf is the practical choice. location — a map pin, supplied through Location.
      #
      # Kept lowercase because MetaToTemplateConverter writes Meta's format through
      # ToLowerInvariant() into this field on import, and the two are compared directly.
      sig { returns(T.nilable(String)) }
      attr_accessor :type

      # List of variables used in the header template
      sig do
        returns(
          T.nilable(
            T::Array[
              T.any(
                Sentdm::TemplateVariable::UnionMember0,
                Sentdm::TemplateVariable::UnionMember1,
                Sentdm::TemplateVariable::UnionMember2
              )
            ]
          )
        )
      end
      attr_accessor :variables

      # Header section of a message template
      sig do
        params(
          example_url: T.nilable(String),
          location: T.nilable(T.any(Sentdm::TemplateHeaderLocation::OrHash, T.anything)),
          static_resource: T::Boolean,
          template: String,
          type: T.nilable(String),
          variables: T.nilable(
            T::Array[
              T.any(
                Sentdm::TemplateVariable::UnionMember0::OrHash,
                Sentdm::TemplateVariable::UnionMember1::OrHash,
                Sentdm::TemplateVariable::UnionMember2::OrHash
              )
            ]
          )
        )
          .returns(T.attached_class)
      end
      def self.new(
        # Request-only. The s.dm URL of the asset Meta's reviewers see —
      # https://s.dm/s/{ID}, eight uppercase characters, uploaded to s.dm out of band.
      # NormalizeRichHeader folds it into the synthesized media variable's Props.Sample
      # and clears it, so it never persists and a stored definition is indistinguishable
      # from an imported one.
      #
      # Stricter than the send path on purpose:
      # TemplateUtils.ValidateMediaVariableValues accepts any absolute https URL for the
      # per-send asset, because that one is the customer's and may live behind a signed
      # CDN link. This one is the review sample, has to outlive every resubmission, and
      # so must be ours. Do not "fix" one to match the other.
      example_url: nil,
        # Request-only, location headers only. Normalized into the four reserved
      # LocationVariableNames variables and cleared, for the same reason as ExampleUrl.
      location: nil,
        # Whether the asset registered at creation is reused when a caller omits the
      # header's variable at send time. Default false — the caller must supply it per
      # message, which is the behaviour every existing template has. Written only when
      # true, so a default-valued header serializes byte-identically to one imported
      # from Meta.
      #
      # Stored and validated but not yet honoured at send: that lands with the Resumable
      # Upload work, alongside the code that lets such a template be approved in the
      # first place.
      static_resource: nil,
        # The header template text with optional variable placeholders (e.g., "Welcome to
      # {{0:variable}}")
      template: nil,
        # Header kinds supported for Meta submission. Saving a draft can apply text rules
      # to an unknown kind; submission rejects unsupported kinds. On creation, media
      # headers require an s.dm sample in example_url or the media variable's sample. On
      # update it is optional.
      #
      # text — up to 60 characters, at most one variable. image — png, jpg or jpeg.
      # video — mp4. gif — mp4, max 3.5MB. WhatsApp renders larger files as an ordinary
      # video. document — pdf or docx; only the first page is shown as a thumbnail, so
      # pdf is the practical choice. location — a map pin, supplied through Location.
      #
      # Kept lowercase because MetaToTemplateConverter writes Meta's format through
      # ToLowerInvariant() into this field on import, and the two are compared directly.
      type: nil,
        # List of variables used in the header template
      variables: nil
      ); end

      sig do
        override
          .returns(
            {
              example_url: T.nilable(String),
              location: T.nilable(T.any(Sentdm::TemplateHeaderLocation, T.anything)),
              static_resource: T::Boolean,
              template: String,
              type: T.nilable(String),
              variables: T.nilable(
                T::Array[
                  T.any(
                    Sentdm::TemplateVariable::UnionMember0,
                    Sentdm::TemplateVariable::UnionMember1,
                    Sentdm::TemplateVariable::UnionMember2
                  )
                ]
              )
            }
          )
      end
      def to_hash; end

      # Request-only, location headers only. Normalized into the four reserved
      # LocationVariableNames variables and cleared, for the same reason as ExampleUrl.
      module Location
        extend Sentdm::Internal::Type::Union

        Variants = T.type_alias { T.nilable(T.any(Sentdm::TemplateHeaderLocation, T.anything)) }

        sig { override.returns(T::Array[Sentdm::TemplateHeader::Location::Variants]) }
        def self.variants; end
      end
    end
  end
end
