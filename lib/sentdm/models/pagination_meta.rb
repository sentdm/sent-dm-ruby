# frozen_string_literal: true

module Sentdm
  module Models
    class PaginationMeta < Sentdm::Internal::Type::BaseModel
      # @!attribute cursors
      #   @deprecated
      #
      #   Always null. v3 pages by page and page_size; no endpoint has ever produced a
      #   cursor, so nothing was ever populated here.
      #
      #   Retained because every paginated v3 response published "cursors": null, and a
      #   field going from null to absent is the kind of difference that is invisible
      #   until some client's schema validation is stricter than ours. It is deprecated
      #   rather than removed so that stops being true on a date somebody chooses.
      #
      #   @return [Sentdm::Models::PaginationCursors, Object, nil]
      optional :cursors, union: -> { Sentdm::PaginationMeta::Cursors }, nil?: true

      # @!attribute has_more
      #   Whether there are more pages after this one
      #
      #   @return [Boolean, nil]
      optional :has_more, Sentdm::Internal::Type::Boolean

      # @!attribute page
      #   Current page number (1-indexed)
      #
      #   @return [Integer, nil]
      optional :page, Integer

      # @!attribute page_size
      #   Number of items per page
      #
      #   @return [Integer, nil]
      optional :page_size, Integer

      # @!attribute total_count
      #   Total number of items across all pages
      #
      #   @return [Integer, nil]
      optional :total_count, Integer

      # @!attribute total_pages
      #   Total number of pages
      #
      #   @return [Integer, nil]
      optional :total_pages, Integer

      # @!method initialize(cursors: nil, has_more: nil, page: nil, page_size: nil, total_count: nil, total_pages: nil)
      #   Some parameter documentations has been truncated, see
      #   {Sentdm::Models::PaginationMeta} for more details.
      #
      #   Pagination metadata for list responses
      #
      #   @param cursors [Sentdm::Models::PaginationCursors, Object, nil] Always null. v3 pages by page and page_size; no endpoint has ever produced a
      #
      #   @param has_more [Boolean] Whether there are more pages after this one
      #
      #   @param page [Integer] Current page number (1-indexed)
      #
      #   @param page_size [Integer] Number of items per page
      #
      #   @param total_count [Integer] Total number of items across all pages
      #
      #   @param total_pages [Integer] Total number of pages

      # @deprecated
      #
      # Always null. v3 pages by page and page_size; no endpoint has ever produced a
      # cursor, so nothing was ever populated here.
      #
      # Retained because every paginated v3 response published "cursors": null, and a
      # field going from null to absent is the kind of difference that is invisible
      # until some client's schema validation is stricter than ours. It is deprecated
      # rather than removed so that stops being true on a date somebody chooses.
      #
      # @see Sentdm::Models::PaginationMeta#cursors
      module Cursors
        extend Sentdm::Internal::Type::Union

        # Cursor-based pagination. Never populated — see Cursors.
        variant -> { Sentdm::PaginationCursors }

        variant Sentdm::Internal::Type::Unknown

        # @!method self.variants
        #   @return [Array(Sentdm::Models::PaginationCursors, Object)]
      end
    end
  end
end
