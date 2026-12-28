# typed: strong

module Sentdm
  module Models
    class TemplateVersion < Sentdm::Internal::Type::BaseModel
      OrHash =
        T.type_alias do
          T.any(Sentdm::TemplateVersion, Sentdm::Internal::AnyHash)
        end

      # For a template written as content (STL): the content of the channels that have
      # their own, by channel. A channel not listed uses definition. Omitted when there
      # is none.
      sig do
        returns(
          T.nilable(T::Hash[Symbol, Sentdm::AnyTemplateDefinition::Variants])
        )
      end
      attr_accessor :channel_definitions

      # The review on each channel, in canonical order: sms, whatsapp, rcs, mms. A
      # channel whose content did not change is not reviewed again and stays on its
      # older version, which is listed too.
      sig { returns(T.nilable(T::Array[Sentdm::TemplateVersionChannel])) }
      attr_reader :channels

      sig do
        params(channels: T::Array[Sentdm::TemplateVersionChannel::OrHash]).void
      end
      attr_writer :channels

      # What a template sends: a legacy definition, or an STL document (an object with
      # `stlVersion`).
      sig { returns(T.nilable(Sentdm::AnyTemplateDefinition::Variants)) }
      attr_accessor :definition

      # DRAFT for an edit not submitted yet, PENDING while it is in review, APPROVED
      # once at least one channel approved it, REJECTED when no channel approved it or
      # is reviewing it, or SUPERSEDED when a newer version replaced it before it was
      # decided. A legacy template's is the template's own status.
      sig { returns(T.nilable(String)) }
      attr_reader :status

      sig { params(status: String).void }
      attr_writer :status

      # When it was submitted for review. Null for a draft, and for a legacy template,
      # which does not record it.
      sig { returns(T.nilable(Time)) }
      attr_accessor :submitted_at

      # 1 for the first version, counting up
      sig { returns(T.nilable(Integer)) }
      attr_reader :version

      sig { params(version: Integer).void }
      attr_writer :version

      # One version of a template.
      sig do
        params(
          channel_definitions:
            T.nilable(
              T::Hash[
                Symbol,
                T.any(
                  Sentdm::TemplateDefinition::OrHash,
                  Sentdm::StlDocument::OrHash
                )
              ]
            ),
          channels: T::Array[Sentdm::TemplateVersionChannel::OrHash],
          definition:
            T.nilable(
              T.any(
                Sentdm::TemplateDefinition::OrHash,
                Sentdm::StlDocument::OrHash
              )
            ),
          status: String,
          submitted_at: T.nilable(Time),
          version: Integer
        ).returns(T.attached_class)
      end
      def self.new(
        # For a template written as content (STL): the content of the channels that have
        # their own, by channel. A channel not listed uses definition. Omitted when there
        # is none.
        channel_definitions: nil,
        # The review on each channel, in canonical order: sms, whatsapp, rcs, mms. A
        # channel whose content did not change is not reviewed again and stays on its
        # older version, which is listed too.
        channels: nil,
        # What a template sends: a legacy definition, or an STL document (an object with
        # `stlVersion`).
        definition: nil,
        # DRAFT for an edit not submitted yet, PENDING while it is in review, APPROVED
        # once at least one channel approved it, REJECTED when no channel approved it or
        # is reviewing it, or SUPERSEDED when a newer version replaced it before it was
        # decided. A legacy template's is the template's own status.
        status: nil,
        # When it was submitted for review. Null for a draft, and for a legacy template,
        # which does not record it.
        submitted_at: nil,
        # 1 for the first version, counting up
        version: nil
      )
      end

      sig do
        override.returns(
          {
            channel_definitions:
              T.nilable(
                T::Hash[Symbol, Sentdm::AnyTemplateDefinition::Variants]
              ),
            channels: T::Array[Sentdm::TemplateVersionChannel],
            definition: T.nilable(Sentdm::AnyTemplateDefinition::Variants),
            status: String,
            submitted_at: T.nilable(Time),
            version: Integer
          }
        )
      end
      def to_hash
      end
    end
  end
end
