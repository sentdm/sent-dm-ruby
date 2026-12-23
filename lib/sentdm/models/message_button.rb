# frozen_string_literal: true

module Sentdm
  module Models
    class MessageButton < Sentdm::Internal::Type::BaseModel
      # @!attribute event
      #   The event a calendar button adds: title, start and end as ISO 8601 date-times,
      #   and a description.
      #
      #   @return [Sentdm::Models::MessageButton::Event, nil]
      optional :event, -> { Sentdm::MessageButton::Event }, nil?: true

      # @!attribute location
      #   The place a view_location button shows: its coordinates, and the label on the
      #   pin.
      #
      #   @return [Sentdm::Models::MessageButton::Location, nil]
      optional :location, -> { Sentdm::MessageButton::Location }, nil?: true

      # @!attribute postback_data
      #
      #   @return [String, nil]
      optional :postback_data, String, api_name: :postbackData, nil?: true

      # @!attribute text
      #
      #   @return [String, nil]
      optional :text, String, nil?: true

      # @!attribute type
      #
      #   @return [String, nil]
      optional :type, String

      # @!attribute value
      #
      #   @return [String, nil]
      optional :value, String

      # @!attribute webview
      #   A url button whose page RCS opens inside the chat: FULL, HALF or TALL, as Google
      #   names the sizes. Null opens it in the browser.
      #
      #   @return [String, nil]
      optional :webview, String, nil?: true

      # @!method initialize(event: nil, location: nil, postback_data: nil, text: nil, type: nil, value: nil, webview: nil)
      #   Some parameter documentations has been truncated, see
      #   {Sentdm::Models::MessageButton} for more details.
      #
      #   @param event [Sentdm::Models::MessageButton::Event, nil] The event a calendar button adds: title, start and end as ISO 8601 date-times, a
      #
      #   @param location [Sentdm::Models::MessageButton::Location, nil] The place a view_location button shows: its coordinates, and the label on the pi
      #
      #   @param postback_data [String, nil]
      #
      #   @param text [String, nil]
      #
      #   @param type [String]
      #
      #   @param value [String]
      #
      #   @param webview [String, nil] A url button whose page RCS opens inside the chat: FULL, HALF or TALL, as Google

      # @see Sentdm::Models::MessageButton#event
      class Event < Sentdm::Internal::Type::BaseModel
        # @!attribute description
        #
        #   @return [String, nil]
        optional :description, String, nil?: true

        # @!attribute end_
        #
        #   @return [String, nil]
        optional :end_, String, api_name: :end

        # @!attribute start
        #
        #   @return [String, nil]
        optional :start, String

        # @!attribute title
        #
        #   @return [String, nil]
        optional :title, String

        # @!method initialize(description: nil, end_: nil, start: nil, title: nil)
        #   The event a calendar button adds: title, start and end as ISO 8601 date-times,
        #   and a description.
        #
        #   @param description [String, nil]
        #   @param end_ [String]
        #   @param start [String]
        #   @param title [String]
      end

      # @see Sentdm::Models::MessageButton#location
      class Location < Sentdm::Internal::Type::BaseModel
        # @!attribute label
        #
        #   @return [String, nil]
        optional :label, String, nil?: true

        # @!attribute latitude
        #
        #   @return [String, nil]
        optional :latitude, String

        # @!attribute longitude
        #
        #   @return [String, nil]
        optional :longitude, String

        # @!method initialize(label: nil, latitude: nil, longitude: nil)
        #   The place a view_location button shows: its coordinates, and the label on the
        #   pin.
        #
        #   @param label [String, nil]
        #   @param latitude [String]
        #   @param longitude [String]
      end
    end
  end
end
