# typed: strong

module Sentdm
  module Models
    class MessageButton < Sentdm::Internal::Type::BaseModel
      OrHash =
        T.type_alias { T.any(Sentdm::MessageButton, Sentdm::Internal::AnyHash) }

      # The event a calendar button adds: title, start and end as ISO 8601 date-times,
      # and a description.
      sig { returns(T.nilable(Sentdm::MessageButton::Event)) }
      attr_reader :event

      sig do
        params(event: T.nilable(Sentdm::MessageButton::Event::OrHash)).void
      end
      attr_writer :event

      # The place a view_location button shows: its coordinates, and the label on the
      # pin.
      sig { returns(T.nilable(Sentdm::MessageButton::Location)) }
      attr_reader :location

      sig do
        params(
          location: T.nilable(Sentdm::MessageButton::Location::OrHash)
        ).void
      end
      attr_writer :location

      sig { returns(T.nilable(String)) }
      attr_accessor :postback_data

      sig { returns(T.nilable(String)) }
      attr_accessor :text

      sig { returns(T.nilable(String)) }
      attr_reader :type

      sig { params(type: String).void }
      attr_writer :type

      sig { returns(T.nilable(String)) }
      attr_reader :value

      sig { params(value: String).void }
      attr_writer :value

      # A url button whose page RCS opens inside the chat: FULL, HALF or TALL, as Google
      # names the sizes. Null opens it in the browser.
      sig { returns(T.nilable(String)) }
      attr_accessor :webview

      sig do
        params(
          event: T.nilable(Sentdm::MessageButton::Event::OrHash),
          location: T.nilable(Sentdm::MessageButton::Location::OrHash),
          postback_data: T.nilable(String),
          text: T.nilable(String),
          type: String,
          value: String,
          webview: T.nilable(String)
        ).returns(T.attached_class)
      end
      def self.new(
        # The event a calendar button adds: title, start and end as ISO 8601 date-times,
        # and a description.
        event: nil,
        # The place a view_location button shows: its coordinates, and the label on the
        # pin.
        location: nil,
        postback_data: nil,
        text: nil,
        type: nil,
        value: nil,
        # A url button whose page RCS opens inside the chat: FULL, HALF or TALL, as Google
        # names the sizes. Null opens it in the browser.
        webview: nil
      )
      end

      sig do
        override.returns(
          {
            event: T.nilable(Sentdm::MessageButton::Event),
            location: T.nilable(Sentdm::MessageButton::Location),
            postback_data: T.nilable(String),
            text: T.nilable(String),
            type: String,
            value: String,
            webview: T.nilable(String)
          }
        )
      end
      def to_hash
      end

      class Event < Sentdm::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(Sentdm::MessageButton::Event, Sentdm::Internal::AnyHash)
          end

        sig { returns(T.nilable(String)) }
        attr_accessor :description

        sig { returns(T.nilable(String)) }
        attr_reader :end_

        sig { params(end_: String).void }
        attr_writer :end_

        sig { returns(T.nilable(String)) }
        attr_reader :start

        sig { params(start: String).void }
        attr_writer :start

        sig { returns(T.nilable(String)) }
        attr_reader :title

        sig { params(title: String).void }
        attr_writer :title

        # The event a calendar button adds: title, start and end as ISO 8601 date-times,
        # and a description.
        sig do
          params(
            description: T.nilable(String),
            end_: String,
            start: String,
            title: String
          ).returns(T.attached_class)
        end
        def self.new(description: nil, end_: nil, start: nil, title: nil)
        end

        sig do
          override.returns(
            {
              description: T.nilable(String),
              end_: String,
              start: String,
              title: String
            }
          )
        end
        def to_hash
        end
      end

      class Location < Sentdm::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(Sentdm::MessageButton::Location, Sentdm::Internal::AnyHash)
          end

        sig { returns(T.nilable(String)) }
        attr_accessor :label

        sig { returns(T.nilable(String)) }
        attr_reader :latitude

        sig { params(latitude: String).void }
        attr_writer :latitude

        sig { returns(T.nilable(String)) }
        attr_reader :longitude

        sig { params(longitude: String).void }
        attr_writer :longitude

        # The place a view_location button shows: its coordinates, and the label on the
        # pin.
        sig do
          params(
            label: T.nilable(String),
            latitude: String,
            longitude: String
          ).returns(T.attached_class)
        end
        def self.new(label: nil, latitude: nil, longitude: nil)
        end

        sig do
          override.returns(
            { label: T.nilable(String), latitude: String, longitude: String }
          )
        end
        def to_hash
        end
      end
    end
  end
end
