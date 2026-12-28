# frozen_string_literal: true

module Sentdm
  module Models
    class StlDocument < Sentdm::Internal::Type::BaseModel
      # @!attribute body
      #   Aliases: Body, SMS body, Text, Caption, Content, Description, Prompt, Paragraph.
      #   Group: Text and length limits. Usage: Map it to the channel's main text field
      #   (body, text, caption, card description or list prompt). Show the main message
      #   text; every channel supports it, so never remove it.
      #
      #   @return [String]
      required :body, String

      # @!attribute stl_version
      #   Aliases: none. Group: none (document). Usage: Read it first to choose the
      #   parsing rules for the rest of the message. Never remove it.
      #
      #   @return [Symbol, Sentdm::Models::StlDocument::StlVersion]
      required :stl_version, enum: -> { Sentdm::StlDocument::StlVersion }, api_name: :stlVersion

      # @!attribute auth
      #   Aliases: Authentication template. Group: Payments and authentication. Usage: Map
      #   it to the WhatsApp authentication template or an RCS one-time code read by the
      #   SMS Retriever API. Give the recipient a one-time code; where a channel has no
      #   code feature, a good candidate to fall back to a code in the body.
      #
      #   @return [Sentdm::Models::StlDocument::Auth, nil]
      optional :auth, -> { Sentdm::StlDocument::Auth }

      # @!attribute buttons
      #   Aliases: Buttons, Suggestions, Suggested actions, Keyboards, CTA. Group: Buttons
      #   and suggested replies. Usage: Map each item to the channel's buttons,
      #   suggestions, keyboard or quick replies. Let the recipient reply or act in one
      #   tap; past a channel's limit, drop the last items first. Where a channel lacks a
      #   type, put its link, number or code in the body, or drop it.
      #
      #   @return [Array<Sentdm::Models::StlDocument::Button>, nil]
      optional :buttons, -> { Sentdm::Internal::Type::ArrayOf[Sentdm::StlDocument::Button] }

      # @!attribute card
      #
      #   @return [Sentdm::Models::StlDocument::Card, nil]
      optional :card, -> { Sentdm::StlDocument::Card }

      # @!attribute carousel
      #   Aliases: Carousel, Media card carousel, Rich media, Slideshow. Group: Carousel.
      #   Usage: Map it to the WhatsApp media card carousel, the RCS carousel, the Viber
      #   carousel or a Telegram media group or slideshow. Show several cards to swipe
      #   through; where a channel has no carousel, a good candidate to cut to its first
      #   card or to turn into a list.
      #
      #   @return [Sentdm::Models::StlDocument::Carousel, nil]
      optional :carousel, -> { Sentdm::StlDocument::Carousel }

      # @!attribute contact
      #
      #   @return [Sentdm::Models::StlDocument::Contact, nil]
      optional :contact, -> { Sentdm::StlDocument::Contact }

      # @!attribute footer
      #   Aliases: Footer. Group: Footer. Usage: Map it to the WhatsApp footer. Show a
      #   short static note under the body; a good candidate for removal, or for folding
      #   into the body, elsewhere.
      #
      #   @return [String, nil]
      optional :footer, String

      # @!attribute format_
      #   Aliases: Formatting; Markdown (markdown). Group: Text formatting. Usage: Read it
      #   to turn STL marks in the text into the channel's markup. Where a channel has no
      #   formatting, strip the marks and keep the words; a good candidate to simplify to
      #   plain.
      #
      #   @return [Symbol, Sentdm::Models::StlDocument::Format, nil]
      optional :format_, enum: -> { Sentdm::StlDocument::Format }, api_name: :format

      # @!attribute header
      #   Aliases: Header, Bubble title. Group: Header. Usage: Map it to the WhatsApp text
      #   header, the RCS card title, or the Apple bubble title (on a text message, its
      #   bold subject). Show a short title above the body; a good candidate to fold into
      #   the first line of the body where a channel has no header.
      #
      #   @return [String, nil]
      optional :header, String

      # @!attribute link
      #   Aliases: Link preview, Rich link, URL message. Group: Other message types.
      #   Usage: Map it to an RCS link preview, an Apple rich link or a Viber URL message.
      #   Show a web page as a tappable preview; elsewhere a good candidate to simplify
      #   into the URL in the body.
      #
      #   @return [Sentdm::Models::StlDocument::Link, nil]
      optional :link, -> { Sentdm::StlDocument::Link }

      # @!attribute list
      #   Aliases: List message, List picker. Group: Lists and pickers. Usage: Map it to
      #   the Viber list message or the Apple list picker; the body is the list's prompt.
      #   Let the recipient pick from a menu; elsewhere a good candidate to simplify into
      #   reply buttons or numbered lines in the body.
      #
      #   @return [Sentdm::Models::StlList, nil]
      optional :list, -> { Sentdm::StlList }

      # @!attribute location
      #
      #   @return [Sentdm::Models::StlDocument::Location, nil]
      optional :location, -> { Sentdm::StlDocument::Location }

      # @!attribute media
      #   Aliases: Media, Attachments, Header media, Media group. Group: Media
      #   attachments. Usage: Map each item to the channel's media field (header media,
      #   attachment, picture, file, or a Telegram media group). Show files with the
      #   message; where a channel takes fewer items, send the rest as messages of their
      #   own or drop them.
      #
      #   @return [Array<Sentdm::Models::StlDocument::Media>, nil]
      optional :media, -> { Sentdm::Internal::Type::ArrayOf[Sentdm::StlDocument::Media] }

      # @!attribute offer
      #   Aliases: Limited-time offer. Group: Commerce and offers. Usage: Map it to the
      #   WhatsApp limited-time offer's expiry date and countdown timer; elsewhere write
      #   the expiry as a date in the body. Show how long an offer lasts; elsewhere a good
      #   candidate to simplify into a date in the body.
      #
      #   @return [Sentdm::Models::StlDocument::Offer, nil]
      optional :offer, -> { Sentdm::StlDocument::Offer }

      # @!attribute subject
      #   Aliases: Subject, MMS subject. Group: Header. Usage: Map it to the MMS subject
      #   line. Show a short line above the message where the channel has a subject;
      #   channels without one ignore it, so never fold it into the body.
      #
      #   @return [String, nil]
      optional :subject, String

      # @!attribute template
      #   Aliases: Message template, Templates. Group: Approved templates and free-form
      #   messages. Usage: Map it to the channel's template object where one exists
      #   (WhatsApp; Viber in Russia, Ukraine and Belarus) to submit for approval;
      #   free-form channels read only its variables. Leave it out for a free-form
      #   message.
      #
      #   @return [Sentdm::Models::StlDocument::Template, nil]
      optional :template, -> { Sentdm::StlDocument::Template }

      # @!method initialize(body:, stl_version:, auth: nil, buttons: nil, card: nil, carousel: nil, contact: nil, footer: nil, format_: nil, header: nil, link: nil, list: nil, location: nil, media: nil, offer: nil, subject: nil, template: nil)
      #   Some parameter documentations has been truncated, see
      #   {Sentdm::Models::StlDocument} for more details.
      #
      #   One message written in STL. Shared properties work on every channel that has the
      #   feature; x\_<channel> blocks hold features only one channel has. Channel limits
      #   live in the descriptions, not in the shared properties, because they differ per
      #   channel. Extension blocks do encode their channel's limits.
      #
      #   @param body [String] Aliases: Body, SMS body, Text, Caption, Content, Description, Prompt, Paragraph.
      #
      #   @param stl_version [Symbol, Sentdm::Models::StlDocument::StlVersion] Aliases: none. Group: none (document). Usage: Read it first to choose the parsin
      #
      #   @param auth [Sentdm::Models::StlDocument::Auth] Aliases: Authentication template. Group: Payments and authentication. Usage: Map
      #
      #   @param buttons [Array<Sentdm::Models::StlDocument::Button>] Aliases: Buttons, Suggestions, Suggested actions, Keyboards, CTA. Group: Buttons
      #
      #   @param card [Sentdm::Models::StlDocument::Card]
      #
      #   @param carousel [Sentdm::Models::StlDocument::Carousel] Aliases: Carousel, Media card carousel, Rich media, Slideshow. Group: Carousel.
      #
      #   @param contact [Sentdm::Models::StlDocument::Contact]
      #
      #   @param footer [String] Aliases: Footer. Group: Footer. Usage: Map it to the WhatsApp footer. Show a sho
      #
      #   @param format_ [Symbol, Sentdm::Models::StlDocument::Format] Aliases: Formatting; Markdown (markdown). Group: Text formatting. Usage: Read it
      #
      #   @param header [String] Aliases: Header, Bubble title. Group: Header. Usage: Map it to the WhatsApp text
      #
      #   @param link [Sentdm::Models::StlDocument::Link] Aliases: Link preview, Rich link, URL message. Group: Other message types. Usage
      #
      #   @param list [Sentdm::Models::StlList] Aliases: List message, List picker. Group: Lists and pickers. Usage: Map it to t
      #
      #   @param location [Sentdm::Models::StlDocument::Location]
      #
      #   @param media [Array<Sentdm::Models::StlDocument::Media>] Aliases: Media, Attachments, Header media, Media group. Group: Media attachments
      #
      #   @param offer [Sentdm::Models::StlDocument::Offer] Aliases: Limited-time offer. Group: Commerce and offers. Usage: Map it to the Wh
      #
      #   @param subject [String] Aliases: Subject, MMS subject. Group: Header. Usage: Map it to the MMS subject l
      #
      #   @param template [Sentdm::Models::StlDocument::Template] Aliases: Message template, Templates. Group: Approved templates and free-form me

      # Aliases: none. Group: none (document). Usage: Read it first to choose the
      # parsing rules for the rest of the message. Never remove it.
      #
      # @see Sentdm::Models::StlDocument#stl_version
      module StlVersion
        extend Sentdm::Internal::Type::Enum

        STL_VERSION_1_0 = :"1.0"

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # @see Sentdm::Models::StlDocument#auth
      class Auth < Sentdm::Internal::Type::BaseModel
        # @!attribute code
        #   Aliases: OTP code. Group: Payments and authentication. Usage: Map it to the
        #   one-time code (on WhatsApp, the only variable). Give the recipient the code;
        #   never remove it.
        #
        #   @return [String]
        required :code, String

        # @!attribute method_
        #   Aliases: OTP (otp). Group: Payments and authentication. Usage: Read it to choose
        #   the kind of authentication; STL 1.0 has one-time codes only. Never remove it.
        #
        #   @return [Symbol, Sentdm::Models::StlDocument::Auth::Method]
        required :method_, enum: -> { Sentdm::StlDocument::Auth::Method }, api_name: :method

        # @!attribute apps
        #   Aliases: Supported apps, Autofill apps. Group: Payments and authentication.
        #   Usage: Map it to WhatsApp's supported apps for a one-tap button. Needed for
        #   one-tap; other channels ignore it today.
        #
        #   @return [Array<Sentdm::Models::StlDocument::Auth::App>, nil]
        optional :apps, -> { Sentdm::Internal::Type::ArrayOf[Sentdm::StlDocument::Auth::App] }

        # @!attribute delivery
        #   Aliases: OTP button; Copy code (copyCode); One-tap (oneTap). Group: Payments and
        #   authentication. Usage: Map it to the WhatsApp authentication button type. Let
        #   the recipient copy or autofill the code in one tap; drop it on channels without
        #   code buttons.
        #
        #   @return [Symbol, Sentdm::Models::StlDocument::Auth::Delivery, nil]
        optional :delivery, enum: -> { Sentdm::StlDocument::Auth::Delivery }

        # @!attribute expiry_minutes
        #   Aliases: Code expiration, Expiry note. Group: Payments and authentication.
        #   Usage: Map it to the expiry footer WhatsApp adds ("This code expires in 10
        #   minutes."). Say how long the code lasts; other channels ignore it, since their
        #   text is the body.
        #
        #   @return [Integer, nil]
        optional :expiry_minutes, Integer, api_name: :expiryMinutes

        # @!attribute label
        #   Aliases: Button label. Group: Payments and authentication. Usage: Map it to the
        #   label of the code button. Name the action; channels that set their own label
        #   ignore it.
        #
        #   @return [String, nil]
        optional :label, String

        # @!attribute security_note
        #   Aliases: Security recommendation. Group: Payments and authentication. Usage: Map
        #   it to the security line WhatsApp adds after the code ("For your security, do not
        #   share this code."). Warn the recipient not to share the code; other channels
        #   ignore it, since their text is the body.
        #
        #   @return [Boolean, nil]
        optional :security_note, Sentdm::Internal::Type::Boolean, api_name: :securityNote

        # @!method initialize(code:, method_:, apps: nil, delivery: nil, expiry_minutes: nil, label: nil, security_note: nil)
        #   Some parameter documentations has been truncated, see
        #   {Sentdm::Models::StlDocument::Auth} for more details.
        #
        #   Aliases: Authentication template. Group: Payments and authentication. Usage: Map
        #   it to the WhatsApp authentication template or an RCS one-time code read by the
        #   SMS Retriever API. Give the recipient a one-time code; where a channel has no
        #   code feature, a good candidate to fall back to a code in the body.
        #
        #   @param code [String] Aliases: OTP code. Group: Payments and authentication. Usage: Map it to the one-
        #
        #   @param method_ [Symbol, Sentdm::Models::StlDocument::Auth::Method] Aliases: OTP (otp). Group: Payments and authentication. Usage: Read it to choose
        #
        #   @param apps [Array<Sentdm::Models::StlDocument::Auth::App>] Aliases: Supported apps, Autofill apps. Group: Payments and authentication. Usag
        #
        #   @param delivery [Symbol, Sentdm::Models::StlDocument::Auth::Delivery] Aliases: OTP button; Copy code (copyCode); One-tap (oneTap). Group: Payments and
        #
        #   @param expiry_minutes [Integer] Aliases: Code expiration, Expiry note. Group: Payments and authentication. Usage
        #
        #   @param label [String] Aliases: Button label. Group: Payments and authentication. Usage: Map it to the
        #
        #   @param security_note [Boolean] Aliases: Security recommendation. Group: Payments and authentication. Usage: Map

        # Aliases: OTP (otp). Group: Payments and authentication. Usage: Read it to choose
        # the kind of authentication; STL 1.0 has one-time codes only. Never remove it.
        #
        # @see Sentdm::Models::StlDocument::Auth#method_
        module Method
          extend Sentdm::Internal::Type::Enum

          OTP = :otp

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        class App < Sentdm::Internal::Type::BaseModel
          # @!attribute package_name
          #   Aliases: Package name. Group: Payments and authentication. Usage: Map it to the
          #   Android package name of the app that fills in the code. Name the app; never
          #   remove it.
          #
          #   @return [String]
          required :package_name, String, api_name: :packageName

          # @!attribute signature_hash
          #   Aliases: App signature hash. Group: Payments and authentication. Usage: Map it
          #   to the app's 11-character signing-key hash, the one Android's SMS Retriever
          #   uses. Prove the app is the one named; never remove it.
          #
          #   @return [String]
          required :signature_hash, String, api_name: :signatureHash

          # @!method initialize(package_name:, signature_hash:)
          #   Some parameter documentations has been truncated, see
          #   {Sentdm::Models::StlDocument::Auth::App} for more details.
          #
          #   @param package_name [String] Aliases: Package name. Group: Payments and authentication. Usage: Map it to the
          #
          #   @param signature_hash [String] Aliases: App signature hash. Group: Payments and authentication. Usage: Map it t
        end

        # Aliases: OTP button; Copy code (copyCode); One-tap (oneTap). Group: Payments and
        # authentication. Usage: Map it to the WhatsApp authentication button type. Let
        # the recipient copy or autofill the code in one tap; drop it on channels without
        # code buttons.
        #
        # @see Sentdm::Models::StlDocument::Auth#delivery
        module Delivery
          extend Sentdm::Internal::Type::Enum

          COPY_CODE = :copyCode
          ONE_TAP = :oneTap

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      class Button < Sentdm::Internal::Type::BaseModel
        # @!attribute label
        #   Aliases: Button label. Group: Buttons and suggested replies. Usage: Map it to
        #   the button's text. Name the action; never remove it, and shorten it to the
        #   channel's limit (25 on WhatsApp and RCS, 30 on Viber).
        #
        #   @return [String]
        required :label, String

        # @!attribute type
        #   Aliases: Quick reply, Suggested reply, Callback (reply); URL button, Open URL,
        #   Mini App, Web app (url); Phone number, Dial (call); Copy code, Copy-text, Coupon
        #   code (copyCode); Share location, Request location (shareLocation); View location
        #   (viewLocation); Create calendar event (calendar); WhatsApp Flow (flow). Group:
        #   Buttons and suggested replies. Usage: Read it to pick the channel's button kind.
        #   Do the right thing on tap; drop the button where a channel lacks the kind.
        #
        #   @return [Symbol, Sentdm::Models::StlDocument::Button::Type]
        required :type, enum: -> { Sentdm::StlDocument::Button::Type }

        # @!attribute code
        #   Aliases: Code. Group: Buttons and suggested replies. Usage: Map it to the code a
        #   copyCode button copies (WhatsApp up to 20 characters). Put the code on the
        #   clipboard; required for copyCode.
        #
        #   @return [String, nil]
        optional :code, String

        # @!attribute event
        #   Aliases: Calendar event. Group: Buttons and suggested replies. Usage: Map it to
        #   the event an RCS create-calendar-event action adds. Save the event to the
        #   recipient's calendar; required for calendar.
        #
        #   @return [Sentdm::Models::StlDocument::Button::Event, nil]
        optional :event, -> { Sentdm::StlDocument::Button::Event }

        # @!attribute flow_id
        #   Aliases: Flow ID. Group: Buttons and suggested replies. Usage: Map it to the
        #   flow_id of a WhatsApp FLOW button: the id WhatsApp Manager shows for a Flow
        #   published on the WhatsApp account that sends the template. Open the Flow;
        #   required for flow. Only WhatsApp shows a flow button; drop it on every other
        #   channel.
        #
        #   @return [String, nil]
        optional :flow_id, String, api_name: :flowId

        # @!attribute location
        #
        #   @return [Sentdm::Models::StlDocument::Button::Location, nil]
        optional :location, -> { Sentdm::StlDocument::Button::Location }

        # @!attribute open_
        #   Aliases: Webview (webview). Group: Buttons and suggested replies. Usage: Map it
        #   to the RCS browser or webview choice, or a Telegram Mini App for webview. Open
        #   the page in a browser or inside the chat; where a channel opens a browser only,
        #   a good candidate to remove.
        #
        #   @return [Symbol, Sentdm::Models::StlDocument::Button::Open, nil]
        optional :open_, enum: -> { Sentdm::StlDocument::Button::Open }, api_name: :open

        # @!attribute payload
        #   Aliases: Postback data, Callback data. Group: Buttons and suggested replies.
        #   Usage: Send it back when a reply button is tapped (RCS up to 2,048 characters;
        #   Telegram 1–64 bytes). Tell the replies apart; where a channel sends back the
        #   label only, a good candidate to remove.
        #
        #   @return [String, nil]
        optional :payload, String

        # @!attribute phone
        #   Aliases: Number. Group: Buttons and suggested replies. Usage: Map it to the
        #   number a call button dials (WhatsApp 20 characters). Start a phone call;
        #   required for call.
        #
        #   @return [String, nil]
        optional :phone, String

        # @!attribute size
        #   Aliases: Webview mode. Group: Buttons and suggested replies. Usage: Map it to
        #   the RCS webview mode. Size the in-chat page; drop it on every other channel.
        #
        #   @return [Symbol, Sentdm::Models::StlDocument::Button::Size, nil]
        optional :size, enum: -> { Sentdm::StlDocument::Button::Size }

        # @!attribute url
        #   Aliases: none. Group: Buttons and suggested replies. Usage: Map it to the
        #   address a url button opens (WhatsApp up to 2,000 characters with 1 variable at
        #   the end; Viber 1,000). Open the page; required for url.
        #
        #   @return [Object, nil]
        optional :url, Sentdm::Internal::Type::Unknown

        # @!method initialize(label:, type:, code: nil, event: nil, flow_id: nil, location: nil, open_: nil, payload: nil, phone: nil, size: nil, url: nil)
        #   Some parameter documentations has been truncated, see
        #   {Sentdm::Models::StlDocument::Button} for more details.
        #
        #   @param label [String] Aliases: Button label. Group: Buttons and suggested replies. Usage: Map it to th
        #
        #   @param type [Symbol, Sentdm::Models::StlDocument::Button::Type] Aliases: Quick reply, Suggested reply, Callback (reply); URL button, Open URL, M
        #
        #   @param code [String] Aliases: Code. Group: Buttons and suggested replies. Usage: Map it to the code a
        #
        #   @param event [Sentdm::Models::StlDocument::Button::Event] Aliases: Calendar event. Group: Buttons and suggested replies. Usage: Map it to
        #
        #   @param flow_id [String] Aliases: Flow ID. Group: Buttons and suggested replies. Usage: Map it to the flo
        #
        #   @param location [Sentdm::Models::StlDocument::Button::Location]
        #
        #   @param open_ [Symbol, Sentdm::Models::StlDocument::Button::Open] Aliases: Webview (webview). Group: Buttons and suggested replies. Usage: Map it
        #
        #   @param payload [String] Aliases: Postback data, Callback data. Group: Buttons and suggested replies. Usa
        #
        #   @param phone [String] Aliases: Number. Group: Buttons and suggested replies. Usage: Map it to the numb
        #
        #   @param size [Symbol, Sentdm::Models::StlDocument::Button::Size] Aliases: Webview mode. Group: Buttons and suggested replies. Usage: Map it to th
        #
        #   @param url [Object] Aliases: none. Group: Buttons and suggested replies. Usage: Map it to the addres

        # Aliases: Quick reply, Suggested reply, Callback (reply); URL button, Open URL,
        # Mini App, Web app (url); Phone number, Dial (call); Copy code, Copy-text, Coupon
        # code (copyCode); Share location, Request location (shareLocation); View location
        # (viewLocation); Create calendar event (calendar); WhatsApp Flow (flow). Group:
        # Buttons and suggested replies. Usage: Read it to pick the channel's button kind.
        # Do the right thing on tap; drop the button where a channel lacks the kind.
        #
        # @see Sentdm::Models::StlDocument::Button#type
        module Type
          extend Sentdm::Internal::Type::Enum

          REPLY = :reply
          URL = :url
          CALL = :call
          COPY_CODE = :copyCode
          SHARE_LOCATION = :shareLocation
          VIEW_LOCATION = :viewLocation
          CALENDAR = :calendar
          FLOW = :flow

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # @see Sentdm::Models::StlDocument::Button#event
        class Event < Sentdm::Internal::Type::BaseModel
          # @!attribute end_
          #   Aliases: none. Group: Buttons and suggested replies. Usage: Map it to the
          #   event's end time. Place the event in the calendar; never remove it.
          #
          #   @return [Time]
          required :end_, Time, api_name: :end

          # @!attribute start
          #   Aliases: none. Group: Buttons and suggested replies. Usage: Map it to the
          #   event's start time. Place the event in the calendar; never remove it.
          #
          #   @return [Time]
          required :start, Time

          # @!attribute title
          #   Aliases: Event title. Group: Buttons and suggested replies. Usage: Map it to the
          #   event title (RCS up to 100 characters). Name the event; never remove it.
          #
          #   @return [String]
          required :title, String

          # @!attribute body
          #   Aliases: Event description. Group: Buttons and suggested replies. Usage: Map it
          #   to the event description (RCS up to 500 characters). Describe the event; a good
          #   candidate to remove when space is short.
          #
          #   @return [String, nil]
          optional :body, String

          # @!method initialize(end_:, start:, title:, body: nil)
          #   Some parameter documentations has been truncated, see
          #   {Sentdm::Models::StlDocument::Button::Event} for more details.
          #
          #   Aliases: Calendar event. Group: Buttons and suggested replies. Usage: Map it to
          #   the event an RCS create-calendar-event action adds. Save the event to the
          #   recipient's calendar; required for calendar.
          #
          #   @param end_ [Time] Aliases: none. Group: Buttons and suggested replies. Usage: Map it to the event'
          #
          #   @param start [Time] Aliases: none. Group: Buttons and suggested replies. Usage: Map it to the event'
          #
          #   @param title [String] Aliases: Event title. Group: Buttons and suggested replies. Usage: Map it to the
          #
          #   @param body [String] Aliases: Event description. Group: Buttons and suggested replies. Usage: Map it
        end

        # @see Sentdm::Models::StlDocument::Button#location
        class Location < Sentdm::Internal::Type::BaseModel
          # @!attribute latitude
          #   Aliases: none. Group: Location and contact. Usage: Map it to the location's
          #   latitude. Place the pin; never remove it. May be a variable ({{name}}) filled
          #   with a number per send.
          #
          #   @return [Float, String]
          required :latitude, union: -> { Sentdm::StlDocument::Button::Location::Latitude }

          # @!attribute longitude
          #   Aliases: none. Group: Location and contact. Usage: Map it to the location's
          #   longitude. Place the pin; never remove it. May be a variable ({{name}}) filled
          #   with a number per send.
          #
          #   @return [Float, String]
          required :longitude, union: -> { Sentdm::StlDocument::Button::Location::Longitude }

          # @!attribute address
          #   Aliases: Venue address. Group: Location and contact. Usage: Map it to the
          #   place's address (a Telegram venue's address). Describe where the place is; drop
          #   it where a channel shows the pin only.
          #
          #   @return [String, nil]
          optional :address, String

          # @!attribute name
          #   Aliases: Place name, Venue title. Group: Location and contact. Usage: Map it to
          #   the place's name (a Telegram venue's title). Name the place; drop it where a
          #   channel shows the pin only.
          #
          #   @return [String, nil]
          optional :name, String

          # @!method initialize(latitude:, longitude:, address: nil, name: nil)
          #   Some parameter documentations has been truncated, see
          #   {Sentdm::Models::StlDocument::Button::Location} for more details.
          #
          #   @param latitude [Float, String] Aliases: none. Group: Location and contact. Usage: Map it to the location's lati
          #
          #   @param longitude [Float, String] Aliases: none. Group: Location and contact. Usage: Map it to the location's long
          #
          #   @param address [String] Aliases: Venue address. Group: Location and contact. Usage: Map it to the place'
          #
          #   @param name [String] Aliases: Place name, Venue title. Group: Location and contact. Usage: Map it to

          # Aliases: none. Group: Location and contact. Usage: Map it to the location's
          # latitude. Place the pin; never remove it. May be a variable ({{name}}) filled
          # with a number per send.
          #
          # @see Sentdm::Models::StlDocument::Button::Location#latitude
          module Latitude
            extend Sentdm::Internal::Type::Union

            variant Float

            # A variable standing for a whole value, filled per send: the same names as template.variables.
            variant String

            # @!method self.variants
            #   @return [Array(Float, String)]
          end

          # Aliases: none. Group: Location and contact. Usage: Map it to the location's
          # longitude. Place the pin; never remove it. May be a variable ({{name}}) filled
          # with a number per send.
          #
          # @see Sentdm::Models::StlDocument::Button::Location#longitude
          module Longitude
            extend Sentdm::Internal::Type::Union

            variant Float

            # A variable standing for a whole value, filled per send: the same names as template.variables.
            variant String

            # @!method self.variants
            #   @return [Array(Float, String)]
          end
        end

        # Aliases: Webview (webview). Group: Buttons and suggested replies. Usage: Map it
        # to the RCS browser or webview choice, or a Telegram Mini App for webview. Open
        # the page in a browser or inside the chat; where a channel opens a browser only,
        # a good candidate to remove.
        #
        # @see Sentdm::Models::StlDocument::Button#open_
        module Open
          extend Sentdm::Internal::Type::Enum

          BROWSER = :browser
          WEBVIEW = :webview

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # Aliases: Webview mode. Group: Buttons and suggested replies. Usage: Map it to
        # the RCS webview mode. Size the in-chat page; drop it on every other channel.
        #
        # @see Sentdm::Models::StlDocument::Button#size
        module Size
          extend Sentdm::Internal::Type::Enum

          FULL = :full
          HALF = :half
          TALL = :tall

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      # @see Sentdm::Models::StlDocument#card
      class Card < Sentdm::Internal::Type::BaseModel
        # @!attribute body
        #   Aliases: Card body. Group: Rich card. Usage: Map it to the card text (RCS
        #   description 2,000; WhatsApp card body 160; Viber content 1,000, 200
        #   recommended). Describe the card; shorten it to the channel's limit.
        #
        #   @return [String, nil]
        optional :body, String

        # @!attribute buttons
        #   Aliases: Card buttons, Card suggestions. Group: Rich card. Usage: Map each item
        #   to a card button (RCS up to 4, WhatsApp carousel up to 2). Let the recipient act
        #   on this card; past the limit, drop the last items.
        #
        #   @return [Array<Sentdm::Models::StlDocument::Card::Button>, nil]
        optional :buttons, -> { Sentdm::Internal::Type::ArrayOf[Sentdm::StlDocument::Card::Button] }

        # @!attribute layout
        #   Aliases: Card layout. Group: Rich card. Usage: Map it to the RCS standalone
        #   card's orientation and media height. Arrange the card; drop it on every other
        #   channel.
        #
        #   @return [Sentdm::Models::StlDocument::Card::Layout, nil]
        optional :layout, -> { Sentdm::StlDocument::Card::Layout }

        # @!attribute media
        #
        #   @return [Sentdm::Models::StlDocument::Card::Media, nil]
        optional :media, -> { Sentdm::StlDocument::Card::Media }

        # @!attribute title
        #   Aliases: Title, Card title. Group: Rich card. Usage: Map it to the card title
        #   (RCS 200 characters; Viber 38). Name the card; a good candidate to fold into the
        #   card text where a channel has no card title (WhatsApp).
        #
        #   @return [String, nil]
        optional :title, String

        # @!method initialize(body: nil, buttons: nil, layout: nil, media: nil, title: nil)
        #   Some parameter documentations has been truncated, see
        #   {Sentdm::Models::StlDocument::Card} for more details.
        #
        #   @param body [String] Aliases: Card body. Group: Rich card. Usage: Map it to the card text (RCS descri
        #
        #   @param buttons [Array<Sentdm::Models::StlDocument::Card::Button>] Aliases: Card buttons, Card suggestions. Group: Rich card. Usage: Map each item
        #
        #   @param layout [Sentdm::Models::StlDocument::Card::Layout] Aliases: Card layout. Group: Rich card. Usage: Map it to the RCS standalone card
        #
        #   @param media [Sentdm::Models::StlDocument::Card::Media]
        #
        #   @param title [String] Aliases: Title, Card title. Group: Rich card. Usage: Map it to the card title (R

        class Button < Sentdm::Internal::Type::BaseModel
          # @!attribute label
          #   Aliases: Button label. Group: Buttons and suggested replies. Usage: Map it to
          #   the button's text. Name the action; never remove it, and shorten it to the
          #   channel's limit (25 on WhatsApp and RCS, 30 on Viber).
          #
          #   @return [String]
          required :label, String

          # @!attribute type
          #   Aliases: Quick reply, Suggested reply, Callback (reply); URL button, Open URL,
          #   Mini App, Web app (url); Phone number, Dial (call); Copy code, Copy-text, Coupon
          #   code (copyCode); Share location, Request location (shareLocation); View location
          #   (viewLocation); Create calendar event (calendar); WhatsApp Flow (flow). Group:
          #   Buttons and suggested replies. Usage: Read it to pick the channel's button kind.
          #   Do the right thing on tap; drop the button where a channel lacks the kind.
          #
          #   @return [Symbol, Sentdm::Models::StlDocument::Card::Button::Type]
          required :type, enum: -> { Sentdm::StlDocument::Card::Button::Type }

          # @!attribute code
          #   Aliases: Code. Group: Buttons and suggested replies. Usage: Map it to the code a
          #   copyCode button copies (WhatsApp up to 20 characters). Put the code on the
          #   clipboard; required for copyCode.
          #
          #   @return [String, nil]
          optional :code, String

          # @!attribute event
          #   Aliases: Calendar event. Group: Buttons and suggested replies. Usage: Map it to
          #   the event an RCS create-calendar-event action adds. Save the event to the
          #   recipient's calendar; required for calendar.
          #
          #   @return [Sentdm::Models::StlDocument::Card::Button::Event, nil]
          optional :event, -> { Sentdm::StlDocument::Card::Button::Event }

          # @!attribute flow_id
          #   Aliases: Flow ID. Group: Buttons and suggested replies. Usage: Map it to the
          #   flow_id of a WhatsApp FLOW button: the id WhatsApp Manager shows for a Flow
          #   published on the WhatsApp account that sends the template. Open the Flow;
          #   required for flow. Only WhatsApp shows a flow button; drop it on every other
          #   channel.
          #
          #   @return [String, nil]
          optional :flow_id, String, api_name: :flowId

          # @!attribute location
          #
          #   @return [Sentdm::Models::StlDocument::Card::Button::Location, nil]
          optional :location, -> { Sentdm::StlDocument::Card::Button::Location }

          # @!attribute open_
          #   Aliases: Webview (webview). Group: Buttons and suggested replies. Usage: Map it
          #   to the RCS browser or webview choice, or a Telegram Mini App for webview. Open
          #   the page in a browser or inside the chat; where a channel opens a browser only,
          #   a good candidate to remove.
          #
          #   @return [Symbol, Sentdm::Models::StlDocument::Card::Button::Open, nil]
          optional :open_, enum: -> { Sentdm::StlDocument::Card::Button::Open }, api_name: :open

          # @!attribute payload
          #   Aliases: Postback data, Callback data. Group: Buttons and suggested replies.
          #   Usage: Send it back when a reply button is tapped (RCS up to 2,048 characters;
          #   Telegram 1–64 bytes). Tell the replies apart; where a channel sends back the
          #   label only, a good candidate to remove.
          #
          #   @return [String, nil]
          optional :payload, String

          # @!attribute phone
          #   Aliases: Number. Group: Buttons and suggested replies. Usage: Map it to the
          #   number a call button dials (WhatsApp 20 characters). Start a phone call;
          #   required for call.
          #
          #   @return [String, nil]
          optional :phone, String

          # @!attribute size
          #   Aliases: Webview mode. Group: Buttons and suggested replies. Usage: Map it to
          #   the RCS webview mode. Size the in-chat page; drop it on every other channel.
          #
          #   @return [Symbol, Sentdm::Models::StlDocument::Card::Button::Size, nil]
          optional :size, enum: -> { Sentdm::StlDocument::Card::Button::Size }

          # @!attribute url
          #   Aliases: none. Group: Buttons and suggested replies. Usage: Map it to the
          #   address a url button opens (WhatsApp up to 2,000 characters with 1 variable at
          #   the end; Viber 1,000). Open the page; required for url.
          #
          #   @return [Object, nil]
          optional :url, Sentdm::Internal::Type::Unknown

          # @!method initialize(label:, type:, code: nil, event: nil, flow_id: nil, location: nil, open_: nil, payload: nil, phone: nil, size: nil, url: nil)
          #   Some parameter documentations has been truncated, see
          #   {Sentdm::Models::StlDocument::Card::Button} for more details.
          #
          #   @param label [String] Aliases: Button label. Group: Buttons and suggested replies. Usage: Map it to th
          #
          #   @param type [Symbol, Sentdm::Models::StlDocument::Card::Button::Type] Aliases: Quick reply, Suggested reply, Callback (reply); URL button, Open URL, M
          #
          #   @param code [String] Aliases: Code. Group: Buttons and suggested replies. Usage: Map it to the code a
          #
          #   @param event [Sentdm::Models::StlDocument::Card::Button::Event] Aliases: Calendar event. Group: Buttons and suggested replies. Usage: Map it to
          #
          #   @param flow_id [String] Aliases: Flow ID. Group: Buttons and suggested replies. Usage: Map it to the flo
          #
          #   @param location [Sentdm::Models::StlDocument::Card::Button::Location]
          #
          #   @param open_ [Symbol, Sentdm::Models::StlDocument::Card::Button::Open] Aliases: Webview (webview). Group: Buttons and suggested replies. Usage: Map it
          #
          #   @param payload [String] Aliases: Postback data, Callback data. Group: Buttons and suggested replies. Usa
          #
          #   @param phone [String] Aliases: Number. Group: Buttons and suggested replies. Usage: Map it to the numb
          #
          #   @param size [Symbol, Sentdm::Models::StlDocument::Card::Button::Size] Aliases: Webview mode. Group: Buttons and suggested replies. Usage: Map it to th
          #
          #   @param url [Object] Aliases: none. Group: Buttons and suggested replies. Usage: Map it to the addres

          # Aliases: Quick reply, Suggested reply, Callback (reply); URL button, Open URL,
          # Mini App, Web app (url); Phone number, Dial (call); Copy code, Copy-text, Coupon
          # code (copyCode); Share location, Request location (shareLocation); View location
          # (viewLocation); Create calendar event (calendar); WhatsApp Flow (flow). Group:
          # Buttons and suggested replies. Usage: Read it to pick the channel's button kind.
          # Do the right thing on tap; drop the button where a channel lacks the kind.
          #
          # @see Sentdm::Models::StlDocument::Card::Button#type
          module Type
            extend Sentdm::Internal::Type::Enum

            REPLY = :reply
            URL = :url
            CALL = :call
            COPY_CODE = :copyCode
            SHARE_LOCATION = :shareLocation
            VIEW_LOCATION = :viewLocation
            CALENDAR = :calendar
            FLOW = :flow

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see Sentdm::Models::StlDocument::Card::Button#event
          class Event < Sentdm::Internal::Type::BaseModel
            # @!attribute end_
            #   Aliases: none. Group: Buttons and suggested replies. Usage: Map it to the
            #   event's end time. Place the event in the calendar; never remove it.
            #
            #   @return [Time]
            required :end_, Time, api_name: :end

            # @!attribute start
            #   Aliases: none. Group: Buttons and suggested replies. Usage: Map it to the
            #   event's start time. Place the event in the calendar; never remove it.
            #
            #   @return [Time]
            required :start, Time

            # @!attribute title
            #   Aliases: Event title. Group: Buttons and suggested replies. Usage: Map it to the
            #   event title (RCS up to 100 characters). Name the event; never remove it.
            #
            #   @return [String]
            required :title, String

            # @!attribute body
            #   Aliases: Event description. Group: Buttons and suggested replies. Usage: Map it
            #   to the event description (RCS up to 500 characters). Describe the event; a good
            #   candidate to remove when space is short.
            #
            #   @return [String, nil]
            optional :body, String

            # @!method initialize(end_:, start:, title:, body: nil)
            #   Some parameter documentations has been truncated, see
            #   {Sentdm::Models::StlDocument::Card::Button::Event} for more details.
            #
            #   Aliases: Calendar event. Group: Buttons and suggested replies. Usage: Map it to
            #   the event an RCS create-calendar-event action adds. Save the event to the
            #   recipient's calendar; required for calendar.
            #
            #   @param end_ [Time] Aliases: none. Group: Buttons and suggested replies. Usage: Map it to the event'
            #
            #   @param start [Time] Aliases: none. Group: Buttons and suggested replies. Usage: Map it to the event'
            #
            #   @param title [String] Aliases: Event title. Group: Buttons and suggested replies. Usage: Map it to the
            #
            #   @param body [String] Aliases: Event description. Group: Buttons and suggested replies. Usage: Map it
          end

          # @see Sentdm::Models::StlDocument::Card::Button#location
          class Location < Sentdm::Internal::Type::BaseModel
            # @!attribute latitude
            #   Aliases: none. Group: Location and contact. Usage: Map it to the location's
            #   latitude. Place the pin; never remove it. May be a variable ({{name}}) filled
            #   with a number per send.
            #
            #   @return [Float, String]
            required :latitude, union: -> { Sentdm::StlDocument::Card::Button::Location::Latitude }

            # @!attribute longitude
            #   Aliases: none. Group: Location and contact. Usage: Map it to the location's
            #   longitude. Place the pin; never remove it. May be a variable ({{name}}) filled
            #   with a number per send.
            #
            #   @return [Float, String]
            required :longitude, union: -> { Sentdm::StlDocument::Card::Button::Location::Longitude }

            # @!attribute address
            #   Aliases: Venue address. Group: Location and contact. Usage: Map it to the
            #   place's address (a Telegram venue's address). Describe where the place is; drop
            #   it where a channel shows the pin only.
            #
            #   @return [String, nil]
            optional :address, String

            # @!attribute name
            #   Aliases: Place name, Venue title. Group: Location and contact. Usage: Map it to
            #   the place's name (a Telegram venue's title). Name the place; drop it where a
            #   channel shows the pin only.
            #
            #   @return [String, nil]
            optional :name, String

            # @!method initialize(latitude:, longitude:, address: nil, name: nil)
            #   Some parameter documentations has been truncated, see
            #   {Sentdm::Models::StlDocument::Card::Button::Location} for more details.
            #
            #   @param latitude [Float, String] Aliases: none. Group: Location and contact. Usage: Map it to the location's lati
            #
            #   @param longitude [Float, String] Aliases: none. Group: Location and contact. Usage: Map it to the location's long
            #
            #   @param address [String] Aliases: Venue address. Group: Location and contact. Usage: Map it to the place'
            #
            #   @param name [String] Aliases: Place name, Venue title. Group: Location and contact. Usage: Map it to

            # Aliases: none. Group: Location and contact. Usage: Map it to the location's
            # latitude. Place the pin; never remove it. May be a variable ({{name}}) filled
            # with a number per send.
            #
            # @see Sentdm::Models::StlDocument::Card::Button::Location#latitude
            module Latitude
              extend Sentdm::Internal::Type::Union

              variant Float

              # A variable standing for a whole value, filled per send: the same names as template.variables.
              variant String

              # @!method self.variants
              #   @return [Array(Float, String)]
            end

            # Aliases: none. Group: Location and contact. Usage: Map it to the location's
            # longitude. Place the pin; never remove it. May be a variable ({{name}}) filled
            # with a number per send.
            #
            # @see Sentdm::Models::StlDocument::Card::Button::Location#longitude
            module Longitude
              extend Sentdm::Internal::Type::Union

              variant Float

              # A variable standing for a whole value, filled per send: the same names as template.variables.
              variant String

              # @!method self.variants
              #   @return [Array(Float, String)]
            end
          end

          # Aliases: Webview (webview). Group: Buttons and suggested replies. Usage: Map it
          # to the RCS browser or webview choice, or a Telegram Mini App for webview. Open
          # the page in a browser or inside the chat; where a channel opens a browser only,
          # a good candidate to remove.
          #
          # @see Sentdm::Models::StlDocument::Card::Button#open_
          module Open
            extend Sentdm::Internal::Type::Enum

            BROWSER = :browser
            WEBVIEW = :webview

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # Aliases: Webview mode. Group: Buttons and suggested replies. Usage: Map it to
          # the RCS webview mode. Size the in-chat page; drop it on every other channel.
          #
          # @see Sentdm::Models::StlDocument::Card::Button#size
          module Size
            extend Sentdm::Internal::Type::Enum

            FULL = :full
            HALF = :half
            TALL = :tall

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # @see Sentdm::Models::StlDocument::Card#layout
        class Layout < Sentdm::Internal::Type::BaseModel
          # @!attribute media_height
          #   Aliases: Media height. Group: Rich card. Usage: Map it to the RCS media height
          #   (short 112, medium 168, tall 264 DP). Size the card's media; drop it elsewhere.
          #
          #   @return [Symbol, Sentdm::Models::StlDocument::Card::Layout::MediaHeight, nil]
          optional :media_height,
                   enum: -> { Sentdm::StlDocument::Card::Layout::MediaHeight },
                   api_name: :mediaHeight

          # @!attribute orientation
          #   Aliases: Card orientation. Group: Rich card. Usage: Map it to the RCS card
          #   orientation. Put the media above or beside the text; drop it elsewhere.
          #
          #   @return [Symbol, Sentdm::Models::StlDocument::Card::Layout::Orientation, nil]
          optional :orientation, enum: -> { Sentdm::StlDocument::Card::Layout::Orientation }

          # @!method initialize(media_height: nil, orientation: nil)
          #   Some parameter documentations has been truncated, see
          #   {Sentdm::Models::StlDocument::Card::Layout} for more details.
          #
          #   Aliases: Card layout. Group: Rich card. Usage: Map it to the RCS standalone
          #   card's orientation and media height. Arrange the card; drop it on every other
          #   channel.
          #
          #   @param media_height [Symbol, Sentdm::Models::StlDocument::Card::Layout::MediaHeight] Aliases: Media height. Group: Rich card. Usage: Map it to the RCS media height (
          #
          #   @param orientation [Symbol, Sentdm::Models::StlDocument::Card::Layout::Orientation] Aliases: Card orientation. Group: Rich card. Usage: Map it to the RCS card orien

          # Aliases: Media height. Group: Rich card. Usage: Map it to the RCS media height
          # (short 112, medium 168, tall 264 DP). Size the card's media; drop it elsewhere.
          #
          # @see Sentdm::Models::StlDocument::Card::Layout#media_height
          module MediaHeight
            extend Sentdm::Internal::Type::Enum

            SHORT = :short
            MEDIUM = :medium
            TALL = :tall

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # Aliases: Card orientation. Group: Rich card. Usage: Map it to the RCS card
          # orientation. Put the media above or beside the text; drop it elsewhere.
          #
          # @see Sentdm::Models::StlDocument::Card::Layout#orientation
          module Orientation
            extend Sentdm::Internal::Type::Enum

            VERTICAL = :vertical
            HORIZONTAL = :horizontal

            # @!method self.values
            #   @return [Array<Symbol>]
          end
        end

        # @see Sentdm::Models::StlDocument::Card#media
        class Media < Sentdm::Internal::Type::BaseModel
          # @!attribute type
          #   Aliases: Picture, Photos (image); File (document); GIF (animation); Voice note
          #   (voice). Group: Media attachments. Usage: Read it to pick the channel's media
          #   kind. Show the file the right way; where a channel lacks the kind, fall back
          #   (voice and videoNote to audio and video, livePhoto to image, animation to video)
          #   or drop the item.
          #
          #   @return [Symbol, Sentdm::Models::StlDocument::Card::Media::Type]
          required :type, enum: -> { Sentdm::StlDocument::Card::Media::Type }

          # @!attribute url
          #   Aliases: Media URL. Group: Media attachments. Usage: Read it to fetch or upload
          #   the file for the channel. Point to the file; never remove it. May be a variable
          #   alone ({{name}}) or contain variables, filled per send, so an approved template
          #   can send a different file each time.
          #
          #   @return [Object, String]
          required :url, union: -> { Sentdm::StlDocument::Card::Media::URL }

          # @!attribute thumbnail
          #   Aliases: Thumbnail. Group: Media attachments. Usage: Map it to the RCS thumbnail
          #   or the Viber video thumbnail. Show a preview while the file loads; drop it where
          #   a channel makes its own.
          #
          #   @return [String, nil]
          optional :thumbnail, String

          # @!method initialize(type:, url:, thumbnail: nil)
          #   Some parameter documentations has been truncated, see
          #   {Sentdm::Models::StlDocument::Card::Media} for more details.
          #
          #   @param type [Symbol, Sentdm::Models::StlDocument::Card::Media::Type] Aliases: Picture, Photos (image); File (document); GIF (animation); Voice note (
          #
          #   @param url [Object, String] Aliases: Media URL. Group: Media attachments. Usage: Read it to fetch or upload
          #
          #   @param thumbnail [String] Aliases: Thumbnail. Group: Media attachments. Usage: Map it to the RCS thumbnail

          # Aliases: Picture, Photos (image); File (document); GIF (animation); Voice note
          # (voice). Group: Media attachments. Usage: Read it to pick the channel's media
          # kind. Show the file the right way; where a channel lacks the kind, fall back
          # (voice and videoNote to audio and video, livePhoto to image, animation to video)
          # or drop the item.
          #
          # @see Sentdm::Models::StlDocument::Card::Media#type
          module Type
            extend Sentdm::Internal::Type::Enum

            IMAGE = :image
            VIDEO = :video
            AUDIO = :audio
            DOCUMENT = :document
            ANIMATION = :animation
            STICKER = :sticker
            VOICE = :voice
            VIDEO_NOTE = :videoNote
            LIVE_PHOTO = :livePhoto

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # Aliases: Media URL. Group: Media attachments. Usage: Read it to fetch or upload
          # the file for the channel. Point to the file; never remove it. May be a variable
          # alone ({{name}}) or contain variables, filled per send, so an approved template
          # can send a different file each time.
          #
          # @see Sentdm::Models::StlDocument::Card::Media#url
          module URL
            extend Sentdm::Internal::Type::Union

            variant Sentdm::Internal::Type::Unknown

            # A variable standing for a whole value, filled per send: the same names as template.variables.
            variant String

            # @!method self.variants
            #   @return [Array(Object, String)]
          end
        end
      end

      # @see Sentdm::Models::StlDocument#carousel
      class Carousel < Sentdm::Internal::Type::BaseModel
        # @!attribute cards
        #   Aliases: Cards. Group: Carousel. Usage: Map each item to one carousel card, in
        #   order. Show one swipeable card per item; past a channel's count (Viber 2–5),
        #   drop the last cards.
        #
        #   @return [Array<Sentdm::Models::StlDocument::Carousel::Card>]
        required :cards, -> { Sentdm::Internal::Type::ArrayOf[Sentdm::StlDocument::Carousel::Card] }

        # @!attribute width
        #   Aliases: Card width. Group: Carousel. Usage: Map it to the RCS carousel card
        #   width (small 180 DP, medium 296 DP). Size the cards; drop it on every other
        #   channel.
        #
        #   @return [Symbol, Sentdm::Models::StlDocument::Carousel::Width, nil]
        optional :width, enum: -> { Sentdm::StlDocument::Carousel::Width }

        # @!method initialize(cards:, width: nil)
        #   Some parameter documentations has been truncated, see
        #   {Sentdm::Models::StlDocument::Carousel} for more details.
        #
        #   Aliases: Carousel, Media card carousel, Rich media, Slideshow. Group: Carousel.
        #   Usage: Map it to the WhatsApp media card carousel, the RCS carousel, the Viber
        #   carousel or a Telegram media group or slideshow. Show several cards to swipe
        #   through; where a channel has no carousel, a good candidate to cut to its first
        #   card or to turn into a list.
        #
        #   @param cards [Array<Sentdm::Models::StlDocument::Carousel::Card>] Aliases: Cards. Group: Carousel. Usage: Map each item to one carousel card, in o
        #
        #   @param width [Symbol, Sentdm::Models::StlDocument::Carousel::Width] Aliases: Card width. Group: Carousel. Usage: Map it to the RCS carousel card wid

        class Card < Sentdm::Internal::Type::BaseModel
          # @!attribute body
          #   Aliases: Card body. Group: Rich card. Usage: Map it to the card text (RCS
          #   description 2,000; WhatsApp card body 160; Viber content 1,000, 200
          #   recommended). Describe the card; shorten it to the channel's limit.
          #
          #   @return [String, nil]
          optional :body, String

          # @!attribute buttons
          #   Aliases: Card buttons, Card suggestions. Group: Rich card. Usage: Map each item
          #   to a card button (RCS up to 4, WhatsApp carousel up to 2). Let the recipient act
          #   on this card; past the limit, drop the last items.
          #
          #   @return [Array<Sentdm::Models::StlDocument::Carousel::Card::Button>, nil]
          optional :buttons, -> { Sentdm::Internal::Type::ArrayOf[Sentdm::StlDocument::Carousel::Card::Button] }

          # @!attribute media
          #
          #   @return [Sentdm::Models::StlDocument::Carousel::Card::Media, nil]
          optional :media, -> { Sentdm::StlDocument::Carousel::Card::Media }

          # @!attribute title
          #   Aliases: Title, Card title. Group: Rich card. Usage: Map it to the card title
          #   (RCS 200 characters; Viber 38). Name the card; a good candidate to fold into the
          #   card text where a channel has no card title (WhatsApp).
          #
          #   @return [String, nil]
          optional :title, String

          # @!method initialize(body: nil, buttons: nil, media: nil, title: nil)
          #   Some parameter documentations has been truncated, see
          #   {Sentdm::Models::StlDocument::Carousel::Card} for more details.
          #
          #   @param body [String] Aliases: Card body. Group: Rich card. Usage: Map it to the card text (RCS descri
          #
          #   @param buttons [Array<Sentdm::Models::StlDocument::Carousel::Card::Button>] Aliases: Card buttons, Card suggestions. Group: Rich card. Usage: Map each item
          #
          #   @param media [Sentdm::Models::StlDocument::Carousel::Card::Media]
          #
          #   @param title [String] Aliases: Title, Card title. Group: Rich card. Usage: Map it to the card title (R

          class Button < Sentdm::Internal::Type::BaseModel
            # @!attribute label
            #   Aliases: Button label. Group: Buttons and suggested replies. Usage: Map it to
            #   the button's text. Name the action; never remove it, and shorten it to the
            #   channel's limit (25 on WhatsApp and RCS, 30 on Viber).
            #
            #   @return [String]
            required :label, String

            # @!attribute type
            #   Aliases: Quick reply, Suggested reply, Callback (reply); URL button, Open URL,
            #   Mini App, Web app (url); Phone number, Dial (call); Copy code, Copy-text, Coupon
            #   code (copyCode); Share location, Request location (shareLocation); View location
            #   (viewLocation); Create calendar event (calendar); WhatsApp Flow (flow). Group:
            #   Buttons and suggested replies. Usage: Read it to pick the channel's button kind.
            #   Do the right thing on tap; drop the button where a channel lacks the kind.
            #
            #   @return [Symbol, Sentdm::Models::StlDocument::Carousel::Card::Button::Type]
            required :type, enum: -> { Sentdm::StlDocument::Carousel::Card::Button::Type }

            # @!attribute code
            #   Aliases: Code. Group: Buttons and suggested replies. Usage: Map it to the code a
            #   copyCode button copies (WhatsApp up to 20 characters). Put the code on the
            #   clipboard; required for copyCode.
            #
            #   @return [String, nil]
            optional :code, String

            # @!attribute event
            #   Aliases: Calendar event. Group: Buttons and suggested replies. Usage: Map it to
            #   the event an RCS create-calendar-event action adds. Save the event to the
            #   recipient's calendar; required for calendar.
            #
            #   @return [Sentdm::Models::StlDocument::Carousel::Card::Button::Event, nil]
            optional :event, -> { Sentdm::StlDocument::Carousel::Card::Button::Event }

            # @!attribute flow_id
            #   Aliases: Flow ID. Group: Buttons and suggested replies. Usage: Map it to the
            #   flow_id of a WhatsApp FLOW button: the id WhatsApp Manager shows for a Flow
            #   published on the WhatsApp account that sends the template. Open the Flow;
            #   required for flow. Only WhatsApp shows a flow button; drop it on every other
            #   channel.
            #
            #   @return [String, nil]
            optional :flow_id, String, api_name: :flowId

            # @!attribute location
            #
            #   @return [Sentdm::Models::StlDocument::Carousel::Card::Button::Location, nil]
            optional :location, -> { Sentdm::StlDocument::Carousel::Card::Button::Location }

            # @!attribute open_
            #   Aliases: Webview (webview). Group: Buttons and suggested replies. Usage: Map it
            #   to the RCS browser or webview choice, or a Telegram Mini App for webview. Open
            #   the page in a browser or inside the chat; where a channel opens a browser only,
            #   a good candidate to remove.
            #
            #   @return [Symbol, Sentdm::Models::StlDocument::Carousel::Card::Button::Open, nil]
            optional :open_, enum: -> { Sentdm::StlDocument::Carousel::Card::Button::Open }, api_name: :open

            # @!attribute payload
            #   Aliases: Postback data, Callback data. Group: Buttons and suggested replies.
            #   Usage: Send it back when a reply button is tapped (RCS up to 2,048 characters;
            #   Telegram 1–64 bytes). Tell the replies apart; where a channel sends back the
            #   label only, a good candidate to remove.
            #
            #   @return [String, nil]
            optional :payload, String

            # @!attribute phone
            #   Aliases: Number. Group: Buttons and suggested replies. Usage: Map it to the
            #   number a call button dials (WhatsApp 20 characters). Start a phone call;
            #   required for call.
            #
            #   @return [String, nil]
            optional :phone, String

            # @!attribute size
            #   Aliases: Webview mode. Group: Buttons and suggested replies. Usage: Map it to
            #   the RCS webview mode. Size the in-chat page; drop it on every other channel.
            #
            #   @return [Symbol, Sentdm::Models::StlDocument::Carousel::Card::Button::Size, nil]
            optional :size, enum: -> { Sentdm::StlDocument::Carousel::Card::Button::Size }

            # @!attribute url
            #   Aliases: none. Group: Buttons and suggested replies. Usage: Map it to the
            #   address a url button opens (WhatsApp up to 2,000 characters with 1 variable at
            #   the end; Viber 1,000). Open the page; required for url.
            #
            #   @return [Object, nil]
            optional :url, Sentdm::Internal::Type::Unknown

            # @!method initialize(label:, type:, code: nil, event: nil, flow_id: nil, location: nil, open_: nil, payload: nil, phone: nil, size: nil, url: nil)
            #   Some parameter documentations has been truncated, see
            #   {Sentdm::Models::StlDocument::Carousel::Card::Button} for more details.
            #
            #   @param label [String] Aliases: Button label. Group: Buttons and suggested replies. Usage: Map it to th
            #
            #   @param type [Symbol, Sentdm::Models::StlDocument::Carousel::Card::Button::Type] Aliases: Quick reply, Suggested reply, Callback (reply); URL button, Open URL, M
            #
            #   @param code [String] Aliases: Code. Group: Buttons and suggested replies. Usage: Map it to the code a
            #
            #   @param event [Sentdm::Models::StlDocument::Carousel::Card::Button::Event] Aliases: Calendar event. Group: Buttons and suggested replies. Usage: Map it to
            #
            #   @param flow_id [String] Aliases: Flow ID. Group: Buttons and suggested replies. Usage: Map it to the flo
            #
            #   @param location [Sentdm::Models::StlDocument::Carousel::Card::Button::Location]
            #
            #   @param open_ [Symbol, Sentdm::Models::StlDocument::Carousel::Card::Button::Open] Aliases: Webview (webview). Group: Buttons and suggested replies. Usage: Map it
            #
            #   @param payload [String] Aliases: Postback data, Callback data. Group: Buttons and suggested replies. Usa
            #
            #   @param phone [String] Aliases: Number. Group: Buttons and suggested replies. Usage: Map it to the numb
            #
            #   @param size [Symbol, Sentdm::Models::StlDocument::Carousel::Card::Button::Size] Aliases: Webview mode. Group: Buttons and suggested replies. Usage: Map it to th
            #
            #   @param url [Object] Aliases: none. Group: Buttons and suggested replies. Usage: Map it to the addres

            # Aliases: Quick reply, Suggested reply, Callback (reply); URL button, Open URL,
            # Mini App, Web app (url); Phone number, Dial (call); Copy code, Copy-text, Coupon
            # code (copyCode); Share location, Request location (shareLocation); View location
            # (viewLocation); Create calendar event (calendar); WhatsApp Flow (flow). Group:
            # Buttons and suggested replies. Usage: Read it to pick the channel's button kind.
            # Do the right thing on tap; drop the button where a channel lacks the kind.
            #
            # @see Sentdm::Models::StlDocument::Carousel::Card::Button#type
            module Type
              extend Sentdm::Internal::Type::Enum

              REPLY = :reply
              URL = :url
              CALL = :call
              COPY_CODE = :copyCode
              SHARE_LOCATION = :shareLocation
              VIEW_LOCATION = :viewLocation
              CALENDAR = :calendar
              FLOW = :flow

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # @see Sentdm::Models::StlDocument::Carousel::Card::Button#event
            class Event < Sentdm::Internal::Type::BaseModel
              # @!attribute end_
              #   Aliases: none. Group: Buttons and suggested replies. Usage: Map it to the
              #   event's end time. Place the event in the calendar; never remove it.
              #
              #   @return [Time]
              required :end_, Time, api_name: :end

              # @!attribute start
              #   Aliases: none. Group: Buttons and suggested replies. Usage: Map it to the
              #   event's start time. Place the event in the calendar; never remove it.
              #
              #   @return [Time]
              required :start, Time

              # @!attribute title
              #   Aliases: Event title. Group: Buttons and suggested replies. Usage: Map it to the
              #   event title (RCS up to 100 characters). Name the event; never remove it.
              #
              #   @return [String]
              required :title, String

              # @!attribute body
              #   Aliases: Event description. Group: Buttons and suggested replies. Usage: Map it
              #   to the event description (RCS up to 500 characters). Describe the event; a good
              #   candidate to remove when space is short.
              #
              #   @return [String, nil]
              optional :body, String

              # @!method initialize(end_:, start:, title:, body: nil)
              #   Some parameter documentations has been truncated, see
              #   {Sentdm::Models::StlDocument::Carousel::Card::Button::Event} for more details.
              #
              #   Aliases: Calendar event. Group: Buttons and suggested replies. Usage: Map it to
              #   the event an RCS create-calendar-event action adds. Save the event to the
              #   recipient's calendar; required for calendar.
              #
              #   @param end_ [Time] Aliases: none. Group: Buttons and suggested replies. Usage: Map it to the event'
              #
              #   @param start [Time] Aliases: none. Group: Buttons and suggested replies. Usage: Map it to the event'
              #
              #   @param title [String] Aliases: Event title. Group: Buttons and suggested replies. Usage: Map it to the
              #
              #   @param body [String] Aliases: Event description. Group: Buttons and suggested replies. Usage: Map it
            end

            # @see Sentdm::Models::StlDocument::Carousel::Card::Button#location
            class Location < Sentdm::Internal::Type::BaseModel
              # @!attribute latitude
              #   Aliases: none. Group: Location and contact. Usage: Map it to the location's
              #   latitude. Place the pin; never remove it. May be a variable ({{name}}) filled
              #   with a number per send.
              #
              #   @return [Float, String]
              required :latitude, union: -> { Sentdm::StlDocument::Carousel::Card::Button::Location::Latitude }

              # @!attribute longitude
              #   Aliases: none. Group: Location and contact. Usage: Map it to the location's
              #   longitude. Place the pin; never remove it. May be a variable ({{name}}) filled
              #   with a number per send.
              #
              #   @return [Float, String]
              required :longitude, union: -> { Sentdm::StlDocument::Carousel::Card::Button::Location::Longitude }

              # @!attribute address
              #   Aliases: Venue address. Group: Location and contact. Usage: Map it to the
              #   place's address (a Telegram venue's address). Describe where the place is; drop
              #   it where a channel shows the pin only.
              #
              #   @return [String, nil]
              optional :address, String

              # @!attribute name
              #   Aliases: Place name, Venue title. Group: Location and contact. Usage: Map it to
              #   the place's name (a Telegram venue's title). Name the place; drop it where a
              #   channel shows the pin only.
              #
              #   @return [String, nil]
              optional :name, String

              # @!method initialize(latitude:, longitude:, address: nil, name: nil)
              #   Some parameter documentations has been truncated, see
              #   {Sentdm::Models::StlDocument::Carousel::Card::Button::Location} for more
              #   details.
              #
              #   @param latitude [Float, String] Aliases: none. Group: Location and contact. Usage: Map it to the location's lati
              #
              #   @param longitude [Float, String] Aliases: none. Group: Location and contact. Usage: Map it to the location's long
              #
              #   @param address [String] Aliases: Venue address. Group: Location and contact. Usage: Map it to the place'
              #
              #   @param name [String] Aliases: Place name, Venue title. Group: Location and contact. Usage: Map it to

              # Aliases: none. Group: Location and contact. Usage: Map it to the location's
              # latitude. Place the pin; never remove it. May be a variable ({{name}}) filled
              # with a number per send.
              #
              # @see Sentdm::Models::StlDocument::Carousel::Card::Button::Location#latitude
              module Latitude
                extend Sentdm::Internal::Type::Union

                variant Float

                # A variable standing for a whole value, filled per send: the same names as template.variables.
                variant String

                # @!method self.variants
                #   @return [Array(Float, String)]
              end

              # Aliases: none. Group: Location and contact. Usage: Map it to the location's
              # longitude. Place the pin; never remove it. May be a variable ({{name}}) filled
              # with a number per send.
              #
              # @see Sentdm::Models::StlDocument::Carousel::Card::Button::Location#longitude
              module Longitude
                extend Sentdm::Internal::Type::Union

                variant Float

                # A variable standing for a whole value, filled per send: the same names as template.variables.
                variant String

                # @!method self.variants
                #   @return [Array(Float, String)]
              end
            end

            # Aliases: Webview (webview). Group: Buttons and suggested replies. Usage: Map it
            # to the RCS browser or webview choice, or a Telegram Mini App for webview. Open
            # the page in a browser or inside the chat; where a channel opens a browser only,
            # a good candidate to remove.
            #
            # @see Sentdm::Models::StlDocument::Carousel::Card::Button#open_
            module Open
              extend Sentdm::Internal::Type::Enum

              BROWSER = :browser
              WEBVIEW = :webview

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # Aliases: Webview mode. Group: Buttons and suggested replies. Usage: Map it to
            # the RCS webview mode. Size the in-chat page; drop it on every other channel.
            #
            # @see Sentdm::Models::StlDocument::Carousel::Card::Button#size
            module Size
              extend Sentdm::Internal::Type::Enum

              FULL = :full
              HALF = :half
              TALL = :tall

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # @see Sentdm::Models::StlDocument::Carousel::Card#media
          class Media < Sentdm::Internal::Type::BaseModel
            # @!attribute type
            #   Aliases: Picture, Photos (image); File (document); GIF (animation); Voice note
            #   (voice). Group: Media attachments. Usage: Read it to pick the channel's media
            #   kind. Show the file the right way; where a channel lacks the kind, fall back
            #   (voice and videoNote to audio and video, livePhoto to image, animation to video)
            #   or drop the item.
            #
            #   @return [Symbol, Sentdm::Models::StlDocument::Carousel::Card::Media::Type]
            required :type, enum: -> { Sentdm::StlDocument::Carousel::Card::Media::Type }

            # @!attribute url
            #   Aliases: Media URL. Group: Media attachments. Usage: Read it to fetch or upload
            #   the file for the channel. Point to the file; never remove it. May be a variable
            #   alone ({{name}}) or contain variables, filled per send, so an approved template
            #   can send a different file each time.
            #
            #   @return [Object, String]
            required :url, union: -> { Sentdm::StlDocument::Carousel::Card::Media::URL }

            # @!attribute thumbnail
            #   Aliases: Thumbnail. Group: Media attachments. Usage: Map it to the RCS thumbnail
            #   or the Viber video thumbnail. Show a preview while the file loads; drop it where
            #   a channel makes its own.
            #
            #   @return [String, nil]
            optional :thumbnail, String

            # @!method initialize(type:, url:, thumbnail: nil)
            #   Some parameter documentations has been truncated, see
            #   {Sentdm::Models::StlDocument::Carousel::Card::Media} for more details.
            #
            #   @param type [Symbol, Sentdm::Models::StlDocument::Carousel::Card::Media::Type] Aliases: Picture, Photos (image); File (document); GIF (animation); Voice note (
            #
            #   @param url [Object, String] Aliases: Media URL. Group: Media attachments. Usage: Read it to fetch or upload
            #
            #   @param thumbnail [String] Aliases: Thumbnail. Group: Media attachments. Usage: Map it to the RCS thumbnail

            # Aliases: Picture, Photos (image); File (document); GIF (animation); Voice note
            # (voice). Group: Media attachments. Usage: Read it to pick the channel's media
            # kind. Show the file the right way; where a channel lacks the kind, fall back
            # (voice and videoNote to audio and video, livePhoto to image, animation to video)
            # or drop the item.
            #
            # @see Sentdm::Models::StlDocument::Carousel::Card::Media#type
            module Type
              extend Sentdm::Internal::Type::Enum

              IMAGE = :image
              VIDEO = :video
              AUDIO = :audio
              DOCUMENT = :document
              ANIMATION = :animation
              STICKER = :sticker
              VOICE = :voice
              VIDEO_NOTE = :videoNote
              LIVE_PHOTO = :livePhoto

              # @!method self.values
              #   @return [Array<Symbol>]
            end

            # Aliases: Media URL. Group: Media attachments. Usage: Read it to fetch or upload
            # the file for the channel. Point to the file; never remove it. May be a variable
            # alone ({{name}}) or contain variables, filled per send, so an approved template
            # can send a different file each time.
            #
            # @see Sentdm::Models::StlDocument::Carousel::Card::Media#url
            module URL
              extend Sentdm::Internal::Type::Union

              variant Sentdm::Internal::Type::Unknown

              # A variable standing for a whole value, filled per send: the same names as template.variables.
              variant String

              # @!method self.variants
              #   @return [Array(Object, String)]
            end
          end
        end

        # Aliases: Card width. Group: Carousel. Usage: Map it to the RCS carousel card
        # width (small 180 DP, medium 296 DP). Size the cards; drop it on every other
        # channel.
        #
        # @see Sentdm::Models::StlDocument::Carousel#width
        module Width
          extend Sentdm::Internal::Type::Enum

          SMALL = :small
          MEDIUM = :medium

          # @!method self.values
          #   @return [Array<Symbol>]
        end
      end

      # @see Sentdm::Models::StlDocument#contact
      class Contact < Sentdm::Internal::Type::BaseModel
        # @!attribute name
        #   Aliases: none. Group: Location and contact. Usage: Map it to the contact card's
        #   name. Name the contact; never remove it.
        #
        #   @return [String]
        required :name, String

        # @!attribute phone
        #   Aliases: none. Group: Location and contact. Usage: Map it to the contact card's
        #   phone number. Let the recipient save or call the number; keep it where the
        #   channel's card takes one.
        #
        #   @return [String, nil]
        optional :phone, String

        # @!method initialize(name:, phone: nil)
        #   Some parameter documentations has been truncated, see
        #   {Sentdm::Models::StlDocument::Contact} for more details.
        #
        #   @param name [String] Aliases: none. Group: Location and contact. Usage: Map it to the contact card's
        #
        #   @param phone [String] Aliases: none. Group: Location and contact. Usage: Map it to the contact card's
      end

      # Aliases: Formatting; Markdown (markdown). Group: Text formatting. Usage: Read it
      # to turn STL marks in the text into the channel's markup. Where a channel has no
      # formatting, strip the marks and keep the words; a good candidate to simplify to
      # plain.
      #
      # @see Sentdm::Models::StlDocument#format_
      module Format
        extend Sentdm::Internal::Type::Enum

        PLAIN = :plain
        MARKDOWN = :markdown

        # @!method self.values
        #   @return [Array<Symbol>]
      end

      # @see Sentdm::Models::StlDocument#link
      class Link < Sentdm::Internal::Type::BaseModel
        # @!attribute url
        #   Aliases: none. Group: Other message types. Usage: Map it to the previewed page's
        #   address. Open the page; never remove it.
        #
        #   @return [String]
        required :url, String

        # @!method initialize(url:)
        #   Some parameter documentations has been truncated, see
        #   {Sentdm::Models::StlDocument::Link} for more details.
        #
        #   Aliases: Link preview, Rich link, URL message. Group: Other message types.
        #   Usage: Map it to an RCS link preview, an Apple rich link or a Viber URL message.
        #   Show a web page as a tappable preview; elsewhere a good candidate to simplify
        #   into the URL in the body.
        #
        #   @param url [String] Aliases: none. Group: Other message types. Usage: Map it to the previewed page's
      end

      # @see Sentdm::Models::StlDocument#location
      class Location < Sentdm::Internal::Type::BaseModel
        # @!attribute latitude
        #   Aliases: none. Group: Location and contact. Usage: Map it to the location's
        #   latitude. Place the pin; never remove it. May be a variable ({{name}}) filled
        #   with a number per send.
        #
        #   @return [Float, String]
        required :latitude, union: -> { Sentdm::StlDocument::Location::Latitude }

        # @!attribute longitude
        #   Aliases: none. Group: Location and contact. Usage: Map it to the location's
        #   longitude. Place the pin; never remove it. May be a variable ({{name}}) filled
        #   with a number per send.
        #
        #   @return [Float, String]
        required :longitude, union: -> { Sentdm::StlDocument::Location::Longitude }

        # @!attribute address
        #   Aliases: Venue address. Group: Location and contact. Usage: Map it to the
        #   place's address (a Telegram venue's address). Describe where the place is; drop
        #   it where a channel shows the pin only.
        #
        #   @return [String, nil]
        optional :address, String

        # @!attribute name
        #   Aliases: Place name, Venue title. Group: Location and contact. Usage: Map it to
        #   the place's name (a Telegram venue's title). Name the place; drop it where a
        #   channel shows the pin only.
        #
        #   @return [String, nil]
        optional :name, String

        # @!method initialize(latitude:, longitude:, address: nil, name: nil)
        #   Some parameter documentations has been truncated, see
        #   {Sentdm::Models::StlDocument::Location} for more details.
        #
        #   @param latitude [Float, String] Aliases: none. Group: Location and contact. Usage: Map it to the location's lati
        #
        #   @param longitude [Float, String] Aliases: none. Group: Location and contact. Usage: Map it to the location's long
        #
        #   @param address [String] Aliases: Venue address. Group: Location and contact. Usage: Map it to the place'
        #
        #   @param name [String] Aliases: Place name, Venue title. Group: Location and contact. Usage: Map it to

        # Aliases: none. Group: Location and contact. Usage: Map it to the location's
        # latitude. Place the pin; never remove it. May be a variable ({{name}}) filled
        # with a number per send.
        #
        # @see Sentdm::Models::StlDocument::Location#latitude
        module Latitude
          extend Sentdm::Internal::Type::Union

          variant Float

          # A variable standing for a whole value, filled per send: the same names as template.variables.
          variant String

          # @!method self.variants
          #   @return [Array(Float, String)]
        end

        # Aliases: none. Group: Location and contact. Usage: Map it to the location's
        # longitude. Place the pin; never remove it. May be a variable ({{name}}) filled
        # with a number per send.
        #
        # @see Sentdm::Models::StlDocument::Location#longitude
        module Longitude
          extend Sentdm::Internal::Type::Union

          variant Float

          # A variable standing for a whole value, filled per send: the same names as template.variables.
          variant String

          # @!method self.variants
          #   @return [Array(Float, String)]
        end
      end

      class Media < Sentdm::Internal::Type::BaseModel
        # @!attribute type
        #   Aliases: Picture, Photos (image); File (document); GIF (animation); Voice note
        #   (voice). Group: Media attachments. Usage: Read it to pick the channel's media
        #   kind. Show the file the right way; where a channel lacks the kind, fall back
        #   (voice and videoNote to audio and video, livePhoto to image, animation to video)
        #   or drop the item.
        #
        #   @return [Symbol, Sentdm::Models::StlDocument::Media::Type]
        required :type, enum: -> { Sentdm::StlDocument::Media::Type }

        # @!attribute url
        #   Aliases: Media URL. Group: Media attachments. Usage: Read it to fetch or upload
        #   the file for the channel. Point to the file; never remove it. May be a variable
        #   alone ({{name}}) or contain variables, filled per send, so an approved template
        #   can send a different file each time.
        #
        #   @return [Object, String]
        required :url, union: -> { Sentdm::StlDocument::Media::URL }

        # @!attribute thumbnail
        #   Aliases: Thumbnail. Group: Media attachments. Usage: Map it to the RCS thumbnail
        #   or the Viber video thumbnail. Show a preview while the file loads; drop it where
        #   a channel makes its own.
        #
        #   @return [String, nil]
        optional :thumbnail, String

        # @!method initialize(type:, url:, thumbnail: nil)
        #   Some parameter documentations has been truncated, see
        #   {Sentdm::Models::StlDocument::Media} for more details.
        #
        #   @param type [Symbol, Sentdm::Models::StlDocument::Media::Type] Aliases: Picture, Photos (image); File (document); GIF (animation); Voice note (
        #
        #   @param url [Object, String] Aliases: Media URL. Group: Media attachments. Usage: Read it to fetch or upload
        #
        #   @param thumbnail [String] Aliases: Thumbnail. Group: Media attachments. Usage: Map it to the RCS thumbnail

        # Aliases: Picture, Photos (image); File (document); GIF (animation); Voice note
        # (voice). Group: Media attachments. Usage: Read it to pick the channel's media
        # kind. Show the file the right way; where a channel lacks the kind, fall back
        # (voice and videoNote to audio and video, livePhoto to image, animation to video)
        # or drop the item.
        #
        # @see Sentdm::Models::StlDocument::Media#type
        module Type
          extend Sentdm::Internal::Type::Enum

          IMAGE = :image
          VIDEO = :video
          AUDIO = :audio
          DOCUMENT = :document
          ANIMATION = :animation
          STICKER = :sticker
          VOICE = :voice
          VIDEO_NOTE = :videoNote
          LIVE_PHOTO = :livePhoto

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        # Aliases: Media URL. Group: Media attachments. Usage: Read it to fetch or upload
        # the file for the channel. Point to the file; never remove it. May be a variable
        # alone ({{name}}) or contain variables, filled per send, so an approved template
        # can send a different file each time.
        #
        # @see Sentdm::Models::StlDocument::Media#url
        module URL
          extend Sentdm::Internal::Type::Union

          variant Sentdm::Internal::Type::Unknown

          # A variable standing for a whole value, filled per send: the same names as template.variables.
          variant String

          # @!method self.variants
          #   @return [Array(Object, String)]
        end
      end

      # @see Sentdm::Models::StlDocument#offer
      class Offer < Sentdm::Internal::Type::BaseModel
        # @!attribute countdown
        #   Aliases: Countdown timer. Group: Commerce and offers. Usage: Map it to the
        #   offer's countdown timer (WhatsApp's has_expiration). Show the time left; false
        #   shows no expiry, and an offer without a countdown may leave out expiry.
        #
        #   @return [Boolean, nil]
        optional :countdown, Sentdm::Internal::Type::Boolean

        # @!attribute expiry
        #   Aliases: Expiry date. Group: Commerce and offers. Usage: Map it to the offer's
        #   expiry date. Say when the offer ends. May be a variable ({{name}}) filled with
        #   an ISO 8601 date-time per send. Required unless countdown is false.
        #
        #   @return [Object, String, nil]
        optional :expiry, union: -> { Sentdm::StlDocument::Offer::Expiry }

        # @!method initialize(countdown: nil, expiry: nil)
        #   Some parameter documentations has been truncated, see
        #   {Sentdm::Models::StlDocument::Offer} for more details.
        #
        #   Aliases: Limited-time offer. Group: Commerce and offers. Usage: Map it to the
        #   WhatsApp limited-time offer's expiry date and countdown timer; elsewhere write
        #   the expiry as a date in the body. Show how long an offer lasts; elsewhere a good
        #   candidate to simplify into a date in the body.
        #
        #   @param countdown [Boolean] Aliases: Countdown timer. Group: Commerce and offers. Usage: Map it to the offer
        #
        #   @param expiry [Object, String] Aliases: Expiry date. Group: Commerce and offers. Usage: Map it to the offer's e

        # Aliases: Expiry date. Group: Commerce and offers. Usage: Map it to the offer's
        # expiry date. Say when the offer ends. May be a variable ({{name}}) filled with
        # an ISO 8601 date-time per send. Required unless countdown is false.
        #
        # @see Sentdm::Models::StlDocument::Offer#expiry
        module Expiry
          extend Sentdm::Internal::Type::Union

          variant Sentdm::Internal::Type::Unknown

          # A variable standing for a whole value, filled per send: the same names as template.variables.
          variant String

          # @!method self.variants
          #   @return [Array(Object, String)]
        end
      end

      # @see Sentdm::Models::StlDocument#template
      class Template < Sentdm::Internal::Type::BaseModel
        # @!attribute category
        #   Aliases: Template category. Group: Approved templates and free-form messages.
        #   Usage: Map it to the template category for review, and check category-only
        #   features against it (a carousel is marketing only; a location header is utility
        #   and marketing only). Drop it on free-form channels.
        #
        #   @return [Symbol, Sentdm::Models::StlDocument::Template::Category, nil]
        optional :category, enum: -> { Sentdm::StlDocument::Template::Category }

        # @!attribute name
        #   Aliases: Template name. Group: Approved templates and free-form messages. Usage:
        #   Map it to the template name when submitting for approval. Not used on free-form
        #   channels; drop it there.
        #
        #   @return [String, nil]
        optional :name, String

        # @!attribute variables
        #   Aliases: Variables. Group: Approved templates and free-form messages. Usage:
        #   Read it to find each {{name}} in the text and its example value; send the
        #   examples for template review and fill the real values at send time. Keep it on
        #   every channel that sends personalized text.
        #
        #   @return [Hash{Symbol=>Sentdm::Models::StlDocument::Template::Variable}, nil]
        optional :variables, -> { Sentdm::Internal::Type::HashOf[Sentdm::StlDocument::Template::Variable] }

        # @!method initialize(category: nil, name: nil, variables: nil)
        #   Some parameter documentations has been truncated, see
        #   {Sentdm::Models::StlDocument::Template} for more details.
        #
        #   Aliases: Message template, Templates. Group: Approved templates and free-form
        #   messages. Usage: Map it to the channel's template object where one exists
        #   (WhatsApp; Viber in Russia, Ukraine and Belarus) to submit for approval;
        #   free-form channels read only its variables. Leave it out for a free-form
        #   message.
        #
        #   @param category [Symbol, Sentdm::Models::StlDocument::Template::Category] Aliases: Template category. Group: Approved templates and free-form messages. Us
        #
        #   @param name [String] Aliases: Template name. Group: Approved templates and free-form messages. Usage:
        #
        #   @param variables [Hash{Symbol=>Sentdm::Models::StlDocument::Template::Variable}] Aliases: Variables. Group: Approved templates and free-form messages. Usage: Rea

        # Aliases: Template category. Group: Approved templates and free-form messages.
        # Usage: Map it to the template category for review, and check category-only
        # features against it (a carousel is marketing only; a location header is utility
        # and marketing only). Drop it on free-form channels.
        #
        # @see Sentdm::Models::StlDocument::Template#category
        module Category
          extend Sentdm::Internal::Type::Enum

          MARKETING = :marketing
          UTILITY = :utility
          AUTHENTICATION = :authentication

          # @!method self.values
          #   @return [Array<Symbol>]
        end

        class Variable < Sentdm::Internal::Type::BaseModel
          # @!attribute example
          #   Aliases: Sample value. Group: Approved templates and free-form messages. Usage:
          #   Send it as the variable's sample for template review, and show it in previews.
          #   Not needed on free-form channels.
          #
          #   @return [String]
          required :example, String

          # @!attribute default
          #   Aliases: Fallback value, Saved value. Group: Approved templates and free-form
          #   messages. Usage: Fill the variable with it when a send gives no value, so the
          #   variable is optional; a send that gives one overrides it. Leave it out to make
          #   every send give a value.
          #
          #   @return [String, nil]
          optional :default, String

          # @!attribute pattern
          #   Aliases: Format, Validation, Regex. Group: Approved templates and free-form
          #   messages. Usage: Refuse a send whose value for the variable does not match this
          #   regular expression, which is not anchored: write ^ and $ to match the whole
          #   value. The example and the default must match it. Only for a variable standing
          #   for text; a file's address, a coordinate or a date-time has its own format.
          #
          #   @return [String, nil]
          optional :pattern, String

          # @!method initialize(example:, default: nil, pattern: nil)
          #   Some parameter documentations has been truncated, see
          #   {Sentdm::Models::StlDocument::Template::Variable} for more details.
          #
          #   @param example [String] Aliases: Sample value. Group: Approved templates and free-form messages. Usage:
          #
          #   @param default [String] Aliases: Fallback value, Saved value. Group: Approved templates and free-form me
          #
          #   @param pattern [String] Aliases: Format, Validation, Regex. Group: Approved templates and free-form mess
        end
      end
    end
  end
end
