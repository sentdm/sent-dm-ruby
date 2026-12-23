# typed: strong

module Sentdm
  module Models
    class PaginationMeta < Sentdm::Internal::Type::BaseModel
      OrHash = T.type_alias { T.any(Sentdm::PaginationMeta, Sentdm::Internal::AnyHash) }

      # Always null. v3 pages by page and page_size; no endpoint has ever produced a
      # cursor, so nothing was ever populated here.
      #
      # Retained because every paginated v3 response published "cursors": null, and a
      # field going from null to absent is the kind of difference that is invisible
      # until some client's schema validation is stricter than ours. It is deprecated
      # rather than removed so that stops being true on a date somebody chooses.
      sig { returns(T.nilable(Sentdm::PaginationMeta::Cursors::Variants)) }
      attr_accessor :cursors

      # Whether there are more pages after this one
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :has_more

      sig { params(has_more: T::Boolean).void }
      attr_writer :has_more

      # Current page number (1-indexed)
      sig { returns(T.nilable(Integer)) }
      attr_reader :page

      sig { params(page: Integer).void }
      attr_writer :page

      # Number of items per page
      sig { returns(T.nilable(Integer)) }
      attr_reader :page_size

      sig { params(page_size: Integer).void }
      attr_writer :page_size

      # Total number of items across all pages
      sig { returns(T.nilable(Integer)) }
      attr_reader :total_count

      sig { params(total_count: Integer).void }
      attr_writer :total_count

      # Total number of pages
      sig { returns(T.nilable(Integer)) }
      attr_reader :total_pages

      sig { params(total_pages: Integer).void }
      attr_writer :total_pages

      # Pagination metadata for list responses
      sig do
        params(
          cursors: T.nilable(T.any(Sentdm::PaginationCursors::OrHash, T.anything)),
          has_more: T::Boolean,
          page: Integer,
          page_size: Integer,
          total_count: Integer,
          total_pages: Integer
        )
          .returns(T.attached_class)
      end
      def self.new(
        # Always null. v3 pages by page and page_size; no endpoint has ever produced a
      # cursor, so nothing was ever populated here.
      #
      # Retained because every paginated v3 response published "cursors": null, and a
      # field going from null to absent is the kind of difference that is invisible
      # until some client's schema validation is stricter than ours. It is deprecated
      # rather than removed so that stops being true on a date somebody chooses.
      cursors: nil,
        # Whether there are more pages after this one
      has_more: nil,
        # Current page number (1-indexed)
      page: nil,
        # Number of items per page
      page_size: nil,
        # Total number of items across all pages
      total_count: nil,
        # Total number of pages
      total_pages: nil
      ); end

      sig do
        override
          .returns(
            {
              cursors: T.nilable(Sentdm::PaginationMeta::Cursors::Variants),
              has_more: T::Boolean,
              page: Integer,
              page_size: Integer,
              total_count: Integer,
              total_pages: Integer
            }
          )
      end
      def to_hash; end

      # Always null. v3 pages by page and page_size; no endpoint has ever produced a
      # cursor, so nothing was ever populated here.
      #
      # Retained because every paginated v3 response published "cursors": null, and a
      # field going from null to absent is the kind of difference that is invisible
      # until some client's schema validation is stricter than ours. It is deprecated
      # rather than removed so that stops being true on a date somebody chooses.
      module Cursors
        extend Sentdm::Internal::Type::Union

        Variants = T.type_alias { T.nilable(T.any(Sentdm::PaginationCursors, T.anything)) }

        sig { override.returns(T::Array[Sentdm::PaginationMeta::Cursors::Variants]) }
        def self.variants; end
      end
    end
  end
end
