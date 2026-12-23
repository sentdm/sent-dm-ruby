# frozen_string_literal: true

module Sentdm
  module Internal
    # @generic Elem
    #
    # @example
    #   if sender_profiles_page.has_next?
    #     sender_profiles_page = sender_profiles_page.next_page
    #   end
    #
    # @example
    #   sender_profiles_page.auto_paging_each do |sender_profile|
    #     puts(sender_profile)
    #   end
    class SenderProfilesPage
      include Sentdm::Internal::Type::BasePage

      # @return [Data]
      attr_accessor :data

      # @return [Boolean]
      def next_page?
        data&.pagination&.has_more
      end

      # @raise [Sentdm::HTTP::Error]
      # @return [self]
      def next_page
        unless next_page?
          message = "No more pages available. Please check #next_page? before calling ##{__method__}"
          raise RuntimeError.new(message)
        end

        req = Sentdm::Internal::Util.deep_merge(@req, {query: {page: @req.fetch(:query).fetch(:page, 1).to_i.succ}})
        @client.request(req)
      end

      # @param blk [Proc]
      #
      # @yieldparam [generic<Elem>]
      def auto_paging_each(&blk)
        unless block_given?
          raise ArgumentError.new("A block must be given to ##{__method__}")
        end

        page = self
        loop do
          page.data&.sender_profiles&.each(&blk)

          break unless page.next_page?
          page = page.next_page
        end
      end

      # @api private
      #
      # @param client [Sentdm::Internal::Transport::BaseClient]
      # @param req [Hash{Symbol=>Object}]
      # @param headers [Hash{String=>String}]
      # @param page_data [Hash{Symbol=>Object}]
      def initialize(client:, req:, headers:, page_data:)
        super

        case page_data
        in {data: Hash | nil => data}
          if (sender_profiles = data[:sender_profiles]).is_a?(Array)
            data =
              {**data, sender_profiles: sender_profiles.map { Sentdm::Internal::Type::Converter.coerce(@model, _1) }}
          end
          @data = Sentdm::Internal::Type::Converter.coerce(Sentdm::Internal::SenderProfilesPage::Data, data)
        else
        end
      end

      # @api private
      #
      # @return [String]
      def inspect
        # rubocop:disable Layout/LineLength
        model = Sentdm::Internal::Type::Converter.inspect(@model, depth: 1)

        "#<#{self.class}[#{model}]:0x#{object_id.to_s(16)}>"
        # rubocop:enable Layout/LineLength
      end

      class Data < Sentdm::Internal::Type::BaseModel
        # @!attribute pagination
        #
        #   @return [Data::Pagination, nil]
        optional :pagination, -> { Data::Pagination }

        # @!attribute sender_profiles
        #
        #   @return [Array<Object>, nil]
        optional :sender_profiles, Sentdm::Internal::Type::ArrayOf[Sentdm::Internal::Type::Unknown]

        # @!method initialize(pagination: nil, sender_profiles: nil)
        #   @param pagination [Data::Pagination]
        #   @param sender_profiles [Array<Object>]

        # @see Data#pagination
        class Pagination < Sentdm::Internal::Type::BaseModel
          # @!attribute has_more
          #
          #   @return [Boolean, nil]
          optional :has_more, Sentdm::Internal::Type::Boolean

          # @!attribute page
          #
          #   @return [Integer, nil]
          optional :page, Integer

          # @!attribute page_size
          #
          #   @return [Integer, nil]
          optional :page_size, Integer

          # @!attribute total_count
          #
          #   @return [Integer, nil]
          optional :total_count, Integer

          # @!attribute total_pages
          #
          #   @return [Integer, nil]
          optional :total_pages, Integer

          # @!method initialize(has_more: nil, page: nil, page_size: nil, total_count: nil, total_pages: nil)
          #   @param has_more [Boolean]
          #   @param page [Integer]
          #   @param page_size [Integer]
          #   @param total_count [Integer]
          #   @param total_pages [Integer]
        end
      end
    end
  end
end
