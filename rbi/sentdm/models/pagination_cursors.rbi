# typed: strong

module Sentdm
  module Models
    class PaginationCursors < Sentdm::Internal::Type::BaseModel
      OrHash = T.type_alias { T.any(Sentdm::PaginationCursors, Sentdm::Internal::AnyHash) }

      # Cursor to fetch the next page.
      sig { returns(T.nilable(String)) }
      attr_accessor :after

      # Cursor to fetch the previous page.
      sig { returns(T.nilable(String)) }
      attr_accessor :before

      # Cursor-based pagination. Never populated — see Cursors.
      sig { params(after: T.nilable(String), before: T.nilable(String)).returns(T.attached_class) }
      def self.new(
        # Cursor to fetch the next page.
      after: nil,
        # Cursor to fetch the previous page.
      before: nil
      ); end

      sig { override.returns({after: T.nilable(String), before: T.nilable(String)}) }
      def to_hash; end
    end
  end
end
