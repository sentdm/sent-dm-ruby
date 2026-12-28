# typed: strong

module Sentdm
  module Models
    class StlDocument < Sentdm::Internal::Type::BaseModel
      OrHash =
        T.type_alias { T.any(Sentdm::StlDocument, Sentdm::Internal::AnyHash) }

      # Aliases: Body, SMS body, Text, Caption, Content, Description, Prompt, Paragraph.
      # Group: Text and length limits. Usage: Map it to the channel's main text field
      # (body, text, caption, card description or list prompt). Show the main message
      # text; every channel supports it, so never remove it.
      sig { returns(String) }
      attr_accessor :body

      # Aliases: none. Group: none (document). Usage: Read it first to choose the
      # parsing rules for the rest of the message. Never remove it.
      sig { returns(Sentdm::StlDocument::StlVersion::OrSymbol) }
      attr_accessor :stl_version

      # Aliases: Authentication template. Group: Payments and authentication. Usage: Map
      # it to the WhatsApp authentication template or an RCS one-time code read by the
      # SMS Retriever API. Give the recipient a one-time code; where a channel has no
      # code feature, a good candidate to fall back to a code in the body.
      sig { returns(T.nilable(Sentdm::StlDocument::Auth)) }
      attr_reader :auth

      sig { params(auth: Sentdm::StlDocument::Auth::OrHash).void }
      attr_writer :auth

      # Aliases: Buttons, Suggestions, Suggested actions, Keyboards, CTA. Group: Buttons
      # and suggested replies. Usage: Map each item to the channel's buttons,
      # suggestions, keyboard or quick replies. Let the recipient reply or act in one
      # tap; past a channel's limit, drop the last items first. Where a channel lacks a
      # type, put its link, number or code in the body, or drop it.
      sig { returns(T.nilable(T::Array[Sentdm::StlDocument::Button])) }
      attr_reader :buttons

      sig do
        params(buttons: T::Array[Sentdm::StlDocument::Button::OrHash]).void
      end
      attr_writer :buttons

      sig { returns(T.nilable(Sentdm::StlDocument::Card)) }
      attr_reader :card

      sig { params(card: Sentdm::StlDocument::Card::OrHash).void }
      attr_writer :card

      # Aliases: Carousel, Media card carousel, Rich media, Slideshow. Group: Carousel.
      # Usage: Map it to the WhatsApp media card carousel, the RCS carousel, the Viber
      # carousel or a Telegram media group or slideshow. Show several cards to swipe
      # through; where a channel has no carousel, a good candidate to cut to its first
      # card or to turn into a list.
      sig { returns(T.nilable(Sentdm::StlDocument::Carousel)) }
      attr_reader :carousel

      sig { params(carousel: Sentdm::StlDocument::Carousel::OrHash).void }
      attr_writer :carousel

      sig { returns(T.nilable(Sentdm::StlDocument::Contact)) }
      attr_reader :contact

      sig { params(contact: Sentdm::StlDocument::Contact::OrHash).void }
      attr_writer :contact

      # Aliases: Footer. Group: Footer. Usage: Map it to the WhatsApp footer. Show a
      # short static note under the body; a good candidate for removal, or for folding
      # into the body, elsewhere.
      sig { returns(T.nilable(String)) }
      attr_reader :footer

      sig { params(footer: String).void }
      attr_writer :footer

      # Aliases: Formatting; Markdown (markdown). Group: Text formatting. Usage: Read it
      # to turn STL marks in the text into the channel's markup. Where a channel has no
      # formatting, strip the marks and keep the words; a good candidate to simplify to
      # plain.
      sig { returns(T.nilable(Sentdm::StlDocument::Format::OrSymbol)) }
      attr_reader :format_

      sig { params(format_: Sentdm::StlDocument::Format::OrSymbol).void }
      attr_writer :format_

      # Aliases: Header, Bubble title. Group: Header. Usage: Map it to the WhatsApp text
      # header, the RCS card title, or the Apple bubble title (on a text message, its
      # bold subject). Show a short title above the body; a good candidate to fold into
      # the first line of the body where a channel has no header.
      sig { returns(T.nilable(String)) }
      attr_reader :header

      sig { params(header: String).void }
      attr_writer :header

      # Aliases: Link preview, Rich link, URL message. Group: Other message types.
      # Usage: Map it to an RCS link preview, an Apple rich link or a Viber URL message.
      # Show a web page as a tappable preview; elsewhere a good candidate to simplify
      # into the URL in the body.
      sig { returns(T.nilable(Sentdm::StlDocument::Link)) }
      attr_reader :link

      sig { params(link: Sentdm::StlDocument::Link::OrHash).void }
      attr_writer :link

      # Aliases: List message, List picker. Group: Lists and pickers. Usage: Map it to
      # the Viber list message or the Apple list picker; the body is the list's prompt.
      # Let the recipient pick from a menu; elsewhere a good candidate to simplify into
      # reply buttons or numbered lines in the body.
      sig { returns(T.nilable(Sentdm::StlList)) }
      attr_reader :list

      sig { params(list: Sentdm::StlList::OrHash).void }
      attr_writer :list

      sig { returns(T.nilable(Sentdm::StlDocument::Location)) }
      attr_reader :location

      sig { params(location: Sentdm::StlDocument::Location::OrHash).void }
      attr_writer :location

      # Aliases: Media, Attachments, Header media, Media group. Group: Media
      # attachments. Usage: Map each item to the channel's media field (header media,
      # attachment, picture, file, or a Telegram media group). Show files with the
      # message; where a channel takes fewer items, send the rest as messages of their
      # own or drop them.
      sig { returns(T.nilable(T::Array[Sentdm::StlDocument::Media])) }
      attr_reader :media

      sig { params(media: T::Array[Sentdm::StlDocument::Media::OrHash]).void }
      attr_writer :media

      # Aliases: Limited-time offer. Group: Commerce and offers. Usage: Map it to the
      # WhatsApp limited-time offer's expiry date and countdown timer; elsewhere write
      # the expiry as a date in the body. Show how long an offer lasts; elsewhere a good
      # candidate to simplify into a date in the body.
      sig { returns(T.nilable(Sentdm::StlDocument::Offer)) }
      attr_reader :offer

      sig { params(offer: Sentdm::StlDocument::Offer::OrHash).void }
      attr_writer :offer

      # Aliases: Subject, MMS subject. Group: Header. Usage: Map it to the MMS subject
      # line. Show a short line above the message where the channel has a subject;
      # channels without one ignore it, so never fold it into the body.
      sig { returns(T.nilable(String)) }
      attr_reader :subject

      sig { params(subject: String).void }
      attr_writer :subject

      # Aliases: Message template, Templates. Group: Approved templates and free-form
      # messages. Usage: Map it to the channel's template object where one exists
      # (WhatsApp; Viber in Russia, Ukraine and Belarus) to submit for approval;
      # free-form channels read only its variables. Leave it out for a free-form
      # message.
      sig { returns(T.nilable(Sentdm::StlDocument::Template)) }
      attr_reader :template

      sig { params(template: Sentdm::StlDocument::Template::OrHash).void }
      attr_writer :template

      # One message written in STL. Shared properties work on every channel that has the
      # feature; x\_<channel> blocks hold features only one channel has. Channel limits
      # live in the descriptions, not in the shared properties, because they differ per
      # channel. Extension blocks do encode their channel's limits.
      sig do
        params(
          body: String,
          stl_version: Sentdm::StlDocument::StlVersion::OrSymbol,
          auth: Sentdm::StlDocument::Auth::OrHash,
          buttons: T::Array[Sentdm::StlDocument::Button::OrHash],
          card: Sentdm::StlDocument::Card::OrHash,
          carousel: Sentdm::StlDocument::Carousel::OrHash,
          contact: Sentdm::StlDocument::Contact::OrHash,
          footer: String,
          format_: Sentdm::StlDocument::Format::OrSymbol,
          header: String,
          link: Sentdm::StlDocument::Link::OrHash,
          list: Sentdm::StlList::OrHash,
          location: Sentdm::StlDocument::Location::OrHash,
          media: T::Array[Sentdm::StlDocument::Media::OrHash],
          offer: Sentdm::StlDocument::Offer::OrHash,
          subject: String,
          template: Sentdm::StlDocument::Template::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # Aliases: Body, SMS body, Text, Caption, Content, Description, Prompt, Paragraph.
        # Group: Text and length limits. Usage: Map it to the channel's main text field
        # (body, text, caption, card description or list prompt). Show the main message
        # text; every channel supports it, so never remove it.
        body:,
        # Aliases: none. Group: none (document). Usage: Read it first to choose the
        # parsing rules for the rest of the message. Never remove it.
        stl_version:,
        # Aliases: Authentication template. Group: Payments and authentication. Usage: Map
        # it to the WhatsApp authentication template or an RCS one-time code read by the
        # SMS Retriever API. Give the recipient a one-time code; where a channel has no
        # code feature, a good candidate to fall back to a code in the body.
        auth: nil,
        # Aliases: Buttons, Suggestions, Suggested actions, Keyboards, CTA. Group: Buttons
        # and suggested replies. Usage: Map each item to the channel's buttons,
        # suggestions, keyboard or quick replies. Let the recipient reply or act in one
        # tap; past a channel's limit, drop the last items first. Where a channel lacks a
        # type, put its link, number or code in the body, or drop it.
        buttons: nil,
        card: nil,
        # Aliases: Carousel, Media card carousel, Rich media, Slideshow. Group: Carousel.
        # Usage: Map it to the WhatsApp media card carousel, the RCS carousel, the Viber
        # carousel or a Telegram media group or slideshow. Show several cards to swipe
        # through; where a channel has no carousel, a good candidate to cut to its first
        # card or to turn into a list.
        carousel: nil,
        contact: nil,
        # Aliases: Footer. Group: Footer. Usage: Map it to the WhatsApp footer. Show a
        # short static note under the body; a good candidate for removal, or for folding
        # into the body, elsewhere.
        footer: nil,
        # Aliases: Formatting; Markdown (markdown). Group: Text formatting. Usage: Read it
        # to turn STL marks in the text into the channel's markup. Where a channel has no
        # formatting, strip the marks and keep the words; a good candidate to simplify to
        # plain.
        format_: nil,
        # Aliases: Header, Bubble title. Group: Header. Usage: Map it to the WhatsApp text
        # header, the RCS card title, or the Apple bubble title (on a text message, its
        # bold subject). Show a short title above the body; a good candidate to fold into
        # the first line of the body where a channel has no header.
        header: nil,
        # Aliases: Link preview, Rich link, URL message. Group: Other message types.
        # Usage: Map it to an RCS link preview, an Apple rich link or a Viber URL message.
        # Show a web page as a tappable preview; elsewhere a good candidate to simplify
        # into the URL in the body.
        link: nil,
        # Aliases: List message, List picker. Group: Lists and pickers. Usage: Map it to
        # the Viber list message or the Apple list picker; the body is the list's prompt.
        # Let the recipient pick from a menu; elsewhere a good candidate to simplify into
        # reply buttons or numbered lines in the body.
        list: nil,
        location: nil,
        # Aliases: Media, Attachments, Header media, Media group. Group: Media
        # attachments. Usage: Map each item to the channel's media field (header media,
        # attachment, picture, file, or a Telegram media group). Show files with the
        # message; where a channel takes fewer items, send the rest as messages of their
        # own or drop them.
        media: nil,
        # Aliases: Limited-time offer. Group: Commerce and offers. Usage: Map it to the
        # WhatsApp limited-time offer's expiry date and countdown timer; elsewhere write
        # the expiry as a date in the body. Show how long an offer lasts; elsewhere a good
        # candidate to simplify into a date in the body.
        offer: nil,
        # Aliases: Subject, MMS subject. Group: Header. Usage: Map it to the MMS subject
        # line. Show a short line above the message where the channel has a subject;
        # channels without one ignore it, so never fold it into the body.
        subject: nil,
        # Aliases: Message template, Templates. Group: Approved templates and free-form
        # messages. Usage: Map it to the channel's template object where one exists
        # (WhatsApp; Viber in Russia, Ukraine and Belarus) to submit for approval;
        # free-form channels read only its variables. Leave it out for a free-form
        # message.
        template: nil
      )
      end

      sig do
        override.returns(
          {
            body: String,
            stl_version: Sentdm::StlDocument::StlVersion::OrSymbol,
            auth: Sentdm::StlDocument::Auth,
            buttons: T::Array[Sentdm::StlDocument::Button],
            card: Sentdm::StlDocument::Card,
            carousel: Sentdm::StlDocument::Carousel,
            contact: Sentdm::StlDocument::Contact,
            footer: String,
            format_: Sentdm::StlDocument::Format::OrSymbol,
            header: String,
            link: Sentdm::StlDocument::Link,
            list: Sentdm::StlList,
            location: Sentdm::StlDocument::Location,
            media: T::Array[Sentdm::StlDocument::Media],
            offer: Sentdm::StlDocument::Offer,
            subject: String,
            template: Sentdm::StlDocument::Template
          }
        )
      end
      def to_hash
      end

      # Aliases: none. Group: none (document). Usage: Read it first to choose the
      # parsing rules for the rest of the message. Never remove it.
      module StlVersion
        extend Sentdm::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, Sentdm::StlDocument::StlVersion) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        STL_VERSION_1_0 =
          T.let(:"1.0", Sentdm::StlDocument::StlVersion::TaggedSymbol)

        sig do
          override.returns(
            T::Array[Sentdm::StlDocument::StlVersion::TaggedSymbol]
          )
        end
        def self.values
        end
      end

      class Auth < Sentdm::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(Sentdm::StlDocument::Auth, Sentdm::Internal::AnyHash)
          end

        # Aliases: OTP code. Group: Payments and authentication. Usage: Map it to the
        # one-time code (on WhatsApp, the only variable). Give the recipient the code;
        # never remove it.
        sig { returns(String) }
        attr_accessor :code

        # Aliases: OTP (otp). Group: Payments and authentication. Usage: Read it to choose
        # the kind of authentication; STL 1.0 has one-time codes only. Never remove it.
        sig { returns(Sentdm::StlDocument::Auth::Method::OrSymbol) }
        attr_accessor :method_

        # Aliases: Supported apps, Autofill apps. Group: Payments and authentication.
        # Usage: Map it to WhatsApp's supported apps for a one-tap button. Needed for
        # one-tap; other channels ignore it today.
        sig { returns(T.nilable(T::Array[Sentdm::StlDocument::Auth::App])) }
        attr_reader :apps

        sig do
          params(apps: T::Array[Sentdm::StlDocument::Auth::App::OrHash]).void
        end
        attr_writer :apps

        # Aliases: OTP button; Copy code (copyCode); One-tap (oneTap). Group: Payments and
        # authentication. Usage: Map it to the WhatsApp authentication button type. Let
        # the recipient copy or autofill the code in one tap; drop it on channels without
        # code buttons.
        sig do
          returns(T.nilable(Sentdm::StlDocument::Auth::Delivery::OrSymbol))
        end
        attr_reader :delivery

        sig do
          params(delivery: Sentdm::StlDocument::Auth::Delivery::OrSymbol).void
        end
        attr_writer :delivery

        # Aliases: Code expiration, Expiry note. Group: Payments and authentication.
        # Usage: Map it to the expiry footer WhatsApp adds ("This code expires in 10
        # minutes."). Say how long the code lasts; other channels ignore it, since their
        # text is the body.
        sig { returns(T.nilable(Integer)) }
        attr_reader :expiry_minutes

        sig { params(expiry_minutes: Integer).void }
        attr_writer :expiry_minutes

        # Aliases: Button label. Group: Payments and authentication. Usage: Map it to the
        # label of the code button. Name the action; channels that set their own label
        # ignore it.
        sig { returns(T.nilable(String)) }
        attr_reader :label

        sig { params(label: String).void }
        attr_writer :label

        # Aliases: Security recommendation. Group: Payments and authentication. Usage: Map
        # it to the security line WhatsApp adds after the code ("For your security, do not
        # share this code."). Warn the recipient not to share the code; other channels
        # ignore it, since their text is the body.
        sig { returns(T.nilable(T::Boolean)) }
        attr_reader :security_note

        sig { params(security_note: T::Boolean).void }
        attr_writer :security_note

        # Aliases: Authentication template. Group: Payments and authentication. Usage: Map
        # it to the WhatsApp authentication template or an RCS one-time code read by the
        # SMS Retriever API. Give the recipient a one-time code; where a channel has no
        # code feature, a good candidate to fall back to a code in the body.
        sig do
          params(
            code: String,
            method_: Sentdm::StlDocument::Auth::Method::OrSymbol,
            apps: T::Array[Sentdm::StlDocument::Auth::App::OrHash],
            delivery: Sentdm::StlDocument::Auth::Delivery::OrSymbol,
            expiry_minutes: Integer,
            label: String,
            security_note: T::Boolean
          ).returns(T.attached_class)
        end
        def self.new(
          # Aliases: OTP code. Group: Payments and authentication. Usage: Map it to the
          # one-time code (on WhatsApp, the only variable). Give the recipient the code;
          # never remove it.
          code:,
          # Aliases: OTP (otp). Group: Payments and authentication. Usage: Read it to choose
          # the kind of authentication; STL 1.0 has one-time codes only. Never remove it.
          method_:,
          # Aliases: Supported apps, Autofill apps. Group: Payments and authentication.
          # Usage: Map it to WhatsApp's supported apps for a one-tap button. Needed for
          # one-tap; other channels ignore it today.
          apps: nil,
          # Aliases: OTP button; Copy code (copyCode); One-tap (oneTap). Group: Payments and
          # authentication. Usage: Map it to the WhatsApp authentication button type. Let
          # the recipient copy or autofill the code in one tap; drop it on channels without
          # code buttons.
          delivery: nil,
          # Aliases: Code expiration, Expiry note. Group: Payments and authentication.
          # Usage: Map it to the expiry footer WhatsApp adds ("This code expires in 10
          # minutes."). Say how long the code lasts; other channels ignore it, since their
          # text is the body.
          expiry_minutes: nil,
          # Aliases: Button label. Group: Payments and authentication. Usage: Map it to the
          # label of the code button. Name the action; channels that set their own label
          # ignore it.
          label: nil,
          # Aliases: Security recommendation. Group: Payments and authentication. Usage: Map
          # it to the security line WhatsApp adds after the code ("For your security, do not
          # share this code."). Warn the recipient not to share the code; other channels
          # ignore it, since their text is the body.
          security_note: nil
        )
        end

        sig do
          override.returns(
            {
              code: String,
              method_: Sentdm::StlDocument::Auth::Method::OrSymbol,
              apps: T::Array[Sentdm::StlDocument::Auth::App],
              delivery: Sentdm::StlDocument::Auth::Delivery::OrSymbol,
              expiry_minutes: Integer,
              label: String,
              security_note: T::Boolean
            }
          )
        end
        def to_hash
        end

        # Aliases: OTP (otp). Group: Payments and authentication. Usage: Read it to choose
        # the kind of authentication; STL 1.0 has one-time codes only. Never remove it.
        module Method
          extend Sentdm::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias { T.all(Symbol, Sentdm::StlDocument::Auth::Method) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          OTP = T.let(:otp, Sentdm::StlDocument::Auth::Method::TaggedSymbol)

          sig do
            override.returns(
              T::Array[Sentdm::StlDocument::Auth::Method::TaggedSymbol]
            )
          end
          def self.values
          end
        end

        class App < Sentdm::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(Sentdm::StlDocument::Auth::App, Sentdm::Internal::AnyHash)
            end

          # Aliases: Package name. Group: Payments and authentication. Usage: Map it to the
          # Android package name of the app that fills in the code. Name the app; never
          # remove it.
          sig { returns(String) }
          attr_accessor :package_name

          # Aliases: App signature hash. Group: Payments and authentication. Usage: Map it
          # to the app's 11-character signing-key hash, the one Android's SMS Retriever
          # uses. Prove the app is the one named; never remove it.
          sig { returns(String) }
          attr_accessor :signature_hash

          sig do
            params(package_name: String, signature_hash: String).returns(
              T.attached_class
            )
          end
          def self.new(
            # Aliases: Package name. Group: Payments and authentication. Usage: Map it to the
            # Android package name of the app that fills in the code. Name the app; never
            # remove it.
            package_name:,
            # Aliases: App signature hash. Group: Payments and authentication. Usage: Map it
            # to the app's 11-character signing-key hash, the one Android's SMS Retriever
            # uses. Prove the app is the one named; never remove it.
            signature_hash:
          )
          end

          sig do
            override.returns({ package_name: String, signature_hash: String })
          end
          def to_hash
          end
        end

        # Aliases: OTP button; Copy code (copyCode); One-tap (oneTap). Group: Payments and
        # authentication. Usage: Map it to the WhatsApp authentication button type. Let
        # the recipient copy or autofill the code in one tap; drop it on channels without
        # code buttons.
        module Delivery
          extend Sentdm::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias { T.all(Symbol, Sentdm::StlDocument::Auth::Delivery) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          COPY_CODE =
            T.let(:copyCode, Sentdm::StlDocument::Auth::Delivery::TaggedSymbol)
          ONE_TAP =
            T.let(:oneTap, Sentdm::StlDocument::Auth::Delivery::TaggedSymbol)

          sig do
            override.returns(
              T::Array[Sentdm::StlDocument::Auth::Delivery::TaggedSymbol]
            )
          end
          def self.values
          end
        end
      end

      class Button < Sentdm::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(Sentdm::StlDocument::Button, Sentdm::Internal::AnyHash)
          end

        # Aliases: Button label. Group: Buttons and suggested replies. Usage: Map it to
        # the button's text. Name the action; never remove it, and shorten it to the
        # channel's limit (25 on WhatsApp and RCS, 30 on Viber).
        sig { returns(String) }
        attr_accessor :label

        # Aliases: Quick reply, Suggested reply, Callback (reply); URL button, Open URL,
        # Mini App, Web app (url); Phone number, Dial (call); Copy code, Copy-text, Coupon
        # code (copyCode); Share location, Request location (shareLocation); View location
        # (viewLocation); Create calendar event (calendar); WhatsApp Flow (flow). Group:
        # Buttons and suggested replies. Usage: Read it to pick the channel's button kind.
        # Do the right thing on tap; drop the button where a channel lacks the kind.
        sig { returns(Sentdm::StlDocument::Button::Type::OrSymbol) }
        attr_accessor :type

        # Aliases: Code. Group: Buttons and suggested replies. Usage: Map it to the code a
        # copyCode button copies (WhatsApp up to 20 characters). Put the code on the
        # clipboard; required for copyCode.
        sig { returns(T.nilable(String)) }
        attr_reader :code

        sig { params(code: String).void }
        attr_writer :code

        # Aliases: Calendar event. Group: Buttons and suggested replies. Usage: Map it to
        # the event an RCS create-calendar-event action adds. Save the event to the
        # recipient's calendar; required for calendar.
        sig { returns(T.nilable(Sentdm::StlDocument::Button::Event)) }
        attr_reader :event

        sig { params(event: Sentdm::StlDocument::Button::Event::OrHash).void }
        attr_writer :event

        # Aliases: Flow ID. Group: Buttons and suggested replies. Usage: Map it to the
        # flow_id of a WhatsApp FLOW button: the id WhatsApp Manager shows for a Flow
        # published on the WhatsApp account that sends the template. Open the Flow;
        # required for flow. Only WhatsApp shows a flow button; drop it on every other
        # channel.
        sig { returns(T.nilable(String)) }
        attr_reader :flow_id

        sig { params(flow_id: String).void }
        attr_writer :flow_id

        sig { returns(T.nilable(Sentdm::StlDocument::Button::Location)) }
        attr_reader :location

        sig do
          params(location: Sentdm::StlDocument::Button::Location::OrHash).void
        end
        attr_writer :location

        # Aliases: Webview (webview). Group: Buttons and suggested replies. Usage: Map it
        # to the RCS browser or webview choice, or a Telegram Mini App for webview. Open
        # the page in a browser or inside the chat; where a channel opens a browser only,
        # a good candidate to remove.
        sig { returns(T.nilable(Sentdm::StlDocument::Button::Open::OrSymbol)) }
        attr_reader :open_

        sig { params(open_: Sentdm::StlDocument::Button::Open::OrSymbol).void }
        attr_writer :open_

        # Aliases: Postback data, Callback data. Group: Buttons and suggested replies.
        # Usage: Send it back when a reply button is tapped (RCS up to 2,048 characters;
        # Telegram 1–64 bytes). Tell the replies apart; where a channel sends back the
        # label only, a good candidate to remove.
        sig { returns(T.nilable(String)) }
        attr_reader :payload

        sig { params(payload: String).void }
        attr_writer :payload

        # Aliases: Number. Group: Buttons and suggested replies. Usage: Map it to the
        # number a call button dials (WhatsApp 20 characters). Start a phone call;
        # required for call.
        sig { returns(T.nilable(String)) }
        attr_reader :phone

        sig { params(phone: String).void }
        attr_writer :phone

        # Aliases: Webview mode. Group: Buttons and suggested replies. Usage: Map it to
        # the RCS webview mode. Size the in-chat page; drop it on every other channel.
        sig { returns(T.nilable(Sentdm::StlDocument::Button::Size::OrSymbol)) }
        attr_reader :size

        sig { params(size: Sentdm::StlDocument::Button::Size::OrSymbol).void }
        attr_writer :size

        # Aliases: none. Group: Buttons and suggested replies. Usage: Map it to the
        # address a url button opens (WhatsApp up to 2,000 characters with 1 variable at
        # the end; Viber 1,000). Open the page; required for url.
        sig { returns(T.nilable(T.anything)) }
        attr_reader :url

        sig { params(url: T.anything).void }
        attr_writer :url

        sig do
          params(
            label: String,
            type: Sentdm::StlDocument::Button::Type::OrSymbol,
            code: String,
            event: Sentdm::StlDocument::Button::Event::OrHash,
            flow_id: String,
            location: Sentdm::StlDocument::Button::Location::OrHash,
            open_: Sentdm::StlDocument::Button::Open::OrSymbol,
            payload: String,
            phone: String,
            size: Sentdm::StlDocument::Button::Size::OrSymbol,
            url: T.anything
          ).returns(T.attached_class)
        end
        def self.new(
          # Aliases: Button label. Group: Buttons and suggested replies. Usage: Map it to
          # the button's text. Name the action; never remove it, and shorten it to the
          # channel's limit (25 on WhatsApp and RCS, 30 on Viber).
          label:,
          # Aliases: Quick reply, Suggested reply, Callback (reply); URL button, Open URL,
          # Mini App, Web app (url); Phone number, Dial (call); Copy code, Copy-text, Coupon
          # code (copyCode); Share location, Request location (shareLocation); View location
          # (viewLocation); Create calendar event (calendar); WhatsApp Flow (flow). Group:
          # Buttons and suggested replies. Usage: Read it to pick the channel's button kind.
          # Do the right thing on tap; drop the button where a channel lacks the kind.
          type:,
          # Aliases: Code. Group: Buttons and suggested replies. Usage: Map it to the code a
          # copyCode button copies (WhatsApp up to 20 characters). Put the code on the
          # clipboard; required for copyCode.
          code: nil,
          # Aliases: Calendar event. Group: Buttons and suggested replies. Usage: Map it to
          # the event an RCS create-calendar-event action adds. Save the event to the
          # recipient's calendar; required for calendar.
          event: nil,
          # Aliases: Flow ID. Group: Buttons and suggested replies. Usage: Map it to the
          # flow_id of a WhatsApp FLOW button: the id WhatsApp Manager shows for a Flow
          # published on the WhatsApp account that sends the template. Open the Flow;
          # required for flow. Only WhatsApp shows a flow button; drop it on every other
          # channel.
          flow_id: nil,
          location: nil,
          # Aliases: Webview (webview). Group: Buttons and suggested replies. Usage: Map it
          # to the RCS browser or webview choice, or a Telegram Mini App for webview. Open
          # the page in a browser or inside the chat; where a channel opens a browser only,
          # a good candidate to remove.
          open_: nil,
          # Aliases: Postback data, Callback data. Group: Buttons and suggested replies.
          # Usage: Send it back when a reply button is tapped (RCS up to 2,048 characters;
          # Telegram 1–64 bytes). Tell the replies apart; where a channel sends back the
          # label only, a good candidate to remove.
          payload: nil,
          # Aliases: Number. Group: Buttons and suggested replies. Usage: Map it to the
          # number a call button dials (WhatsApp 20 characters). Start a phone call;
          # required for call.
          phone: nil,
          # Aliases: Webview mode. Group: Buttons and suggested replies. Usage: Map it to
          # the RCS webview mode. Size the in-chat page; drop it on every other channel.
          size: nil,
          # Aliases: none. Group: Buttons and suggested replies. Usage: Map it to the
          # address a url button opens (WhatsApp up to 2,000 characters with 1 variable at
          # the end; Viber 1,000). Open the page; required for url.
          url: nil
        )
        end

        sig do
          override.returns(
            {
              label: String,
              type: Sentdm::StlDocument::Button::Type::OrSymbol,
              code: String,
              event: Sentdm::StlDocument::Button::Event,
              flow_id: String,
              location: Sentdm::StlDocument::Button::Location,
              open_: Sentdm::StlDocument::Button::Open::OrSymbol,
              payload: String,
              phone: String,
              size: Sentdm::StlDocument::Button::Size::OrSymbol,
              url: T.anything
            }
          )
        end
        def to_hash
        end

        # Aliases: Quick reply, Suggested reply, Callback (reply); URL button, Open URL,
        # Mini App, Web app (url); Phone number, Dial (call); Copy code, Copy-text, Coupon
        # code (copyCode); Share location, Request location (shareLocation); View location
        # (viewLocation); Create calendar event (calendar); WhatsApp Flow (flow). Group:
        # Buttons and suggested replies. Usage: Read it to pick the channel's button kind.
        # Do the right thing on tap; drop the button where a channel lacks the kind.
        module Type
          extend Sentdm::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias { T.all(Symbol, Sentdm::StlDocument::Button::Type) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          REPLY = T.let(:reply, Sentdm::StlDocument::Button::Type::TaggedSymbol)
          URL = T.let(:url, Sentdm::StlDocument::Button::Type::TaggedSymbol)
          CALL = T.let(:call, Sentdm::StlDocument::Button::Type::TaggedSymbol)
          COPY_CODE =
            T.let(:copyCode, Sentdm::StlDocument::Button::Type::TaggedSymbol)
          SHARE_LOCATION =
            T.let(
              :shareLocation,
              Sentdm::StlDocument::Button::Type::TaggedSymbol
            )
          VIEW_LOCATION =
            T.let(
              :viewLocation,
              Sentdm::StlDocument::Button::Type::TaggedSymbol
            )
          CALENDAR =
            T.let(:calendar, Sentdm::StlDocument::Button::Type::TaggedSymbol)
          FLOW = T.let(:flow, Sentdm::StlDocument::Button::Type::TaggedSymbol)

          sig do
            override.returns(
              T::Array[Sentdm::StlDocument::Button::Type::TaggedSymbol]
            )
          end
          def self.values
          end
        end

        class Event < Sentdm::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Sentdm::StlDocument::Button::Event,
                Sentdm::Internal::AnyHash
              )
            end

          # Aliases: none. Group: Buttons and suggested replies. Usage: Map it to the
          # event's end time. Place the event in the calendar; never remove it.
          sig { returns(Time) }
          attr_accessor :end_

          # Aliases: none. Group: Buttons and suggested replies. Usage: Map it to the
          # event's start time. Place the event in the calendar; never remove it.
          sig { returns(Time) }
          attr_accessor :start

          # Aliases: Event title. Group: Buttons and suggested replies. Usage: Map it to the
          # event title (RCS up to 100 characters). Name the event; never remove it.
          sig { returns(String) }
          attr_accessor :title

          # Aliases: Event description. Group: Buttons and suggested replies. Usage: Map it
          # to the event description (RCS up to 500 characters). Describe the event; a good
          # candidate to remove when space is short.
          sig { returns(T.nilable(String)) }
          attr_reader :body

          sig { params(body: String).void }
          attr_writer :body

          # Aliases: Calendar event. Group: Buttons and suggested replies. Usage: Map it to
          # the event an RCS create-calendar-event action adds. Save the event to the
          # recipient's calendar; required for calendar.
          sig do
            params(
              end_: Time,
              start: Time,
              title: String,
              body: String
            ).returns(T.attached_class)
          end
          def self.new(
            # Aliases: none. Group: Buttons and suggested replies. Usage: Map it to the
            # event's end time. Place the event in the calendar; never remove it.
            end_:,
            # Aliases: none. Group: Buttons and suggested replies. Usage: Map it to the
            # event's start time. Place the event in the calendar; never remove it.
            start:,
            # Aliases: Event title. Group: Buttons and suggested replies. Usage: Map it to the
            # event title (RCS up to 100 characters). Name the event; never remove it.
            title:,
            # Aliases: Event description. Group: Buttons and suggested replies. Usage: Map it
            # to the event description (RCS up to 500 characters). Describe the event; a good
            # candidate to remove when space is short.
            body: nil
          )
          end

          sig do
            override.returns(
              { end_: Time, start: Time, title: String, body: String }
            )
          end
          def to_hash
          end
        end

        class Location < Sentdm::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Sentdm::StlDocument::Button::Location,
                Sentdm::Internal::AnyHash
              )
            end

          # Aliases: none. Group: Location and contact. Usage: Map it to the location's
          # latitude. Place the pin; never remove it. May be a variable ({{name}}) filled
          # with a number per send.
          sig do
            returns(Sentdm::StlDocument::Button::Location::Latitude::Variants)
          end
          attr_accessor :latitude

          # Aliases: none. Group: Location and contact. Usage: Map it to the location's
          # longitude. Place the pin; never remove it. May be a variable ({{name}}) filled
          # with a number per send.
          sig do
            returns(Sentdm::StlDocument::Button::Location::Longitude::Variants)
          end
          attr_accessor :longitude

          # Aliases: Venue address. Group: Location and contact. Usage: Map it to the
          # place's address (a Telegram venue's address). Describe where the place is; drop
          # it where a channel shows the pin only.
          sig { returns(T.nilable(String)) }
          attr_reader :address

          sig { params(address: String).void }
          attr_writer :address

          # Aliases: Place name, Venue title. Group: Location and contact. Usage: Map it to
          # the place's name (a Telegram venue's title). Name the place; drop it where a
          # channel shows the pin only.
          sig { returns(T.nilable(String)) }
          attr_reader :name

          sig { params(name: String).void }
          attr_writer :name

          sig do
            params(
              latitude:
                Sentdm::StlDocument::Button::Location::Latitude::Variants,
              longitude:
                Sentdm::StlDocument::Button::Location::Longitude::Variants,
              address: String,
              name: String
            ).returns(T.attached_class)
          end
          def self.new(
            # Aliases: none. Group: Location and contact. Usage: Map it to the location's
            # latitude. Place the pin; never remove it. May be a variable ({{name}}) filled
            # with a number per send.
            latitude:,
            # Aliases: none. Group: Location and contact. Usage: Map it to the location's
            # longitude. Place the pin; never remove it. May be a variable ({{name}}) filled
            # with a number per send.
            longitude:,
            # Aliases: Venue address. Group: Location and contact. Usage: Map it to the
            # place's address (a Telegram venue's address). Describe where the place is; drop
            # it where a channel shows the pin only.
            address: nil,
            # Aliases: Place name, Venue title. Group: Location and contact. Usage: Map it to
            # the place's name (a Telegram venue's title). Name the place; drop it where a
            # channel shows the pin only.
            name: nil
          )
          end

          sig do
            override.returns(
              {
                latitude:
                  Sentdm::StlDocument::Button::Location::Latitude::Variants,
                longitude:
                  Sentdm::StlDocument::Button::Location::Longitude::Variants,
                address: String,
                name: String
              }
            )
          end
          def to_hash
          end

          # Aliases: none. Group: Location and contact. Usage: Map it to the location's
          # latitude. Place the pin; never remove it. May be a variable ({{name}}) filled
          # with a number per send.
          module Latitude
            extend Sentdm::Internal::Type::Union

            Variants = T.type_alias { T.any(Float, String) }

            sig do
              override.returns(
                T::Array[
                  Sentdm::StlDocument::Button::Location::Latitude::Variants
                ]
              )
            end
            def self.variants
            end
          end

          # Aliases: none. Group: Location and contact. Usage: Map it to the location's
          # longitude. Place the pin; never remove it. May be a variable ({{name}}) filled
          # with a number per send.
          module Longitude
            extend Sentdm::Internal::Type::Union

            Variants = T.type_alias { T.any(Float, String) }

            sig do
              override.returns(
                T::Array[
                  Sentdm::StlDocument::Button::Location::Longitude::Variants
                ]
              )
            end
            def self.variants
            end
          end
        end

        # Aliases: Webview (webview). Group: Buttons and suggested replies. Usage: Map it
        # to the RCS browser or webview choice, or a Telegram Mini App for webview. Open
        # the page in a browser or inside the chat; where a channel opens a browser only,
        # a good candidate to remove.
        module Open
          extend Sentdm::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias { T.all(Symbol, Sentdm::StlDocument::Button::Open) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          BROWSER =
            T.let(:browser, Sentdm::StlDocument::Button::Open::TaggedSymbol)
          WEBVIEW =
            T.let(:webview, Sentdm::StlDocument::Button::Open::TaggedSymbol)

          sig do
            override.returns(
              T::Array[Sentdm::StlDocument::Button::Open::TaggedSymbol]
            )
          end
          def self.values
          end
        end

        # Aliases: Webview mode. Group: Buttons and suggested replies. Usage: Map it to
        # the RCS webview mode. Size the in-chat page; drop it on every other channel.
        module Size
          extend Sentdm::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias { T.all(Symbol, Sentdm::StlDocument::Button::Size) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          FULL = T.let(:full, Sentdm::StlDocument::Button::Size::TaggedSymbol)
          HALF = T.let(:half, Sentdm::StlDocument::Button::Size::TaggedSymbol)
          TALL = T.let(:tall, Sentdm::StlDocument::Button::Size::TaggedSymbol)

          sig do
            override.returns(
              T::Array[Sentdm::StlDocument::Button::Size::TaggedSymbol]
            )
          end
          def self.values
          end
        end
      end

      class Card < Sentdm::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(Sentdm::StlDocument::Card, Sentdm::Internal::AnyHash)
          end

        # Aliases: Card body. Group: Rich card. Usage: Map it to the card text (RCS
        # description 2,000; WhatsApp card body 160; Viber content 1,000, 200
        # recommended). Describe the card; shorten it to the channel's limit.
        sig { returns(T.nilable(String)) }
        attr_reader :body

        sig { params(body: String).void }
        attr_writer :body

        # Aliases: Card buttons, Card suggestions. Group: Rich card. Usage: Map each item
        # to a card button (RCS up to 4, WhatsApp carousel up to 2). Let the recipient act
        # on this card; past the limit, drop the last items.
        sig { returns(T.nilable(T::Array[Sentdm::StlDocument::Card::Button])) }
        attr_reader :buttons

        sig do
          params(
            buttons: T::Array[Sentdm::StlDocument::Card::Button::OrHash]
          ).void
        end
        attr_writer :buttons

        # Aliases: Card layout. Group: Rich card. Usage: Map it to the RCS standalone
        # card's orientation and media height. Arrange the card; drop it on every other
        # channel.
        sig { returns(T.nilable(Sentdm::StlDocument::Card::Layout)) }
        attr_reader :layout

        sig { params(layout: Sentdm::StlDocument::Card::Layout::OrHash).void }
        attr_writer :layout

        sig { returns(T.nilable(Sentdm::StlDocument::Card::Media)) }
        attr_reader :media

        sig { params(media: Sentdm::StlDocument::Card::Media::OrHash).void }
        attr_writer :media

        # Aliases: Title, Card title. Group: Rich card. Usage: Map it to the card title
        # (RCS 200 characters; Viber 38). Name the card; a good candidate to fold into the
        # card text where a channel has no card title (WhatsApp).
        sig { returns(T.nilable(String)) }
        attr_reader :title

        sig { params(title: String).void }
        attr_writer :title

        sig do
          params(
            body: String,
            buttons: T::Array[Sentdm::StlDocument::Card::Button::OrHash],
            layout: Sentdm::StlDocument::Card::Layout::OrHash,
            media: Sentdm::StlDocument::Card::Media::OrHash,
            title: String
          ).returns(T.attached_class)
        end
        def self.new(
          # Aliases: Card body. Group: Rich card. Usage: Map it to the card text (RCS
          # description 2,000; WhatsApp card body 160; Viber content 1,000, 200
          # recommended). Describe the card; shorten it to the channel's limit.
          body: nil,
          # Aliases: Card buttons, Card suggestions. Group: Rich card. Usage: Map each item
          # to a card button (RCS up to 4, WhatsApp carousel up to 2). Let the recipient act
          # on this card; past the limit, drop the last items.
          buttons: nil,
          # Aliases: Card layout. Group: Rich card. Usage: Map it to the RCS standalone
          # card's orientation and media height. Arrange the card; drop it on every other
          # channel.
          layout: nil,
          media: nil,
          # Aliases: Title, Card title. Group: Rich card. Usage: Map it to the card title
          # (RCS 200 characters; Viber 38). Name the card; a good candidate to fold into the
          # card text where a channel has no card title (WhatsApp).
          title: nil
        )
        end

        sig do
          override.returns(
            {
              body: String,
              buttons: T::Array[Sentdm::StlDocument::Card::Button],
              layout: Sentdm::StlDocument::Card::Layout,
              media: Sentdm::StlDocument::Card::Media,
              title: String
            }
          )
        end
        def to_hash
        end

        class Button < Sentdm::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Sentdm::StlDocument::Card::Button,
                Sentdm::Internal::AnyHash
              )
            end

          # Aliases: Button label. Group: Buttons and suggested replies. Usage: Map it to
          # the button's text. Name the action; never remove it, and shorten it to the
          # channel's limit (25 on WhatsApp and RCS, 30 on Viber).
          sig { returns(String) }
          attr_accessor :label

          # Aliases: Quick reply, Suggested reply, Callback (reply); URL button, Open URL,
          # Mini App, Web app (url); Phone number, Dial (call); Copy code, Copy-text, Coupon
          # code (copyCode); Share location, Request location (shareLocation); View location
          # (viewLocation); Create calendar event (calendar); WhatsApp Flow (flow). Group:
          # Buttons and suggested replies. Usage: Read it to pick the channel's button kind.
          # Do the right thing on tap; drop the button where a channel lacks the kind.
          sig { returns(Sentdm::StlDocument::Card::Button::Type::OrSymbol) }
          attr_accessor :type

          # Aliases: Code. Group: Buttons and suggested replies. Usage: Map it to the code a
          # copyCode button copies (WhatsApp up to 20 characters). Put the code on the
          # clipboard; required for copyCode.
          sig { returns(T.nilable(String)) }
          attr_reader :code

          sig { params(code: String).void }
          attr_writer :code

          # Aliases: Calendar event. Group: Buttons and suggested replies. Usage: Map it to
          # the event an RCS create-calendar-event action adds. Save the event to the
          # recipient's calendar; required for calendar.
          sig { returns(T.nilable(Sentdm::StlDocument::Card::Button::Event)) }
          attr_reader :event

          sig do
            params(event: Sentdm::StlDocument::Card::Button::Event::OrHash).void
          end
          attr_writer :event

          # Aliases: Flow ID. Group: Buttons and suggested replies. Usage: Map it to the
          # flow_id of a WhatsApp FLOW button: the id WhatsApp Manager shows for a Flow
          # published on the WhatsApp account that sends the template. Open the Flow;
          # required for flow. Only WhatsApp shows a flow button; drop it on every other
          # channel.
          sig { returns(T.nilable(String)) }
          attr_reader :flow_id

          sig { params(flow_id: String).void }
          attr_writer :flow_id

          sig do
            returns(T.nilable(Sentdm::StlDocument::Card::Button::Location))
          end
          attr_reader :location

          sig do
            params(
              location: Sentdm::StlDocument::Card::Button::Location::OrHash
            ).void
          end
          attr_writer :location

          # Aliases: Webview (webview). Group: Buttons and suggested replies. Usage: Map it
          # to the RCS browser or webview choice, or a Telegram Mini App for webview. Open
          # the page in a browser or inside the chat; where a channel opens a browser only,
          # a good candidate to remove.
          sig do
            returns(
              T.nilable(Sentdm::StlDocument::Card::Button::Open::OrSymbol)
            )
          end
          attr_reader :open_

          sig do
            params(
              open_: Sentdm::StlDocument::Card::Button::Open::OrSymbol
            ).void
          end
          attr_writer :open_

          # Aliases: Postback data, Callback data. Group: Buttons and suggested replies.
          # Usage: Send it back when a reply button is tapped (RCS up to 2,048 characters;
          # Telegram 1–64 bytes). Tell the replies apart; where a channel sends back the
          # label only, a good candidate to remove.
          sig { returns(T.nilable(String)) }
          attr_reader :payload

          sig { params(payload: String).void }
          attr_writer :payload

          # Aliases: Number. Group: Buttons and suggested replies. Usage: Map it to the
          # number a call button dials (WhatsApp 20 characters). Start a phone call;
          # required for call.
          sig { returns(T.nilable(String)) }
          attr_reader :phone

          sig { params(phone: String).void }
          attr_writer :phone

          # Aliases: Webview mode. Group: Buttons and suggested replies. Usage: Map it to
          # the RCS webview mode. Size the in-chat page; drop it on every other channel.
          sig do
            returns(
              T.nilable(Sentdm::StlDocument::Card::Button::Size::OrSymbol)
            )
          end
          attr_reader :size

          sig do
            params(size: Sentdm::StlDocument::Card::Button::Size::OrSymbol).void
          end
          attr_writer :size

          # Aliases: none. Group: Buttons and suggested replies. Usage: Map it to the
          # address a url button opens (WhatsApp up to 2,000 characters with 1 variable at
          # the end; Viber 1,000). Open the page; required for url.
          sig { returns(T.nilable(T.anything)) }
          attr_reader :url

          sig { params(url: T.anything).void }
          attr_writer :url

          sig do
            params(
              label: String,
              type: Sentdm::StlDocument::Card::Button::Type::OrSymbol,
              code: String,
              event: Sentdm::StlDocument::Card::Button::Event::OrHash,
              flow_id: String,
              location: Sentdm::StlDocument::Card::Button::Location::OrHash,
              open_: Sentdm::StlDocument::Card::Button::Open::OrSymbol,
              payload: String,
              phone: String,
              size: Sentdm::StlDocument::Card::Button::Size::OrSymbol,
              url: T.anything
            ).returns(T.attached_class)
          end
          def self.new(
            # Aliases: Button label. Group: Buttons and suggested replies. Usage: Map it to
            # the button's text. Name the action; never remove it, and shorten it to the
            # channel's limit (25 on WhatsApp and RCS, 30 on Viber).
            label:,
            # Aliases: Quick reply, Suggested reply, Callback (reply); URL button, Open URL,
            # Mini App, Web app (url); Phone number, Dial (call); Copy code, Copy-text, Coupon
            # code (copyCode); Share location, Request location (shareLocation); View location
            # (viewLocation); Create calendar event (calendar); WhatsApp Flow (flow). Group:
            # Buttons and suggested replies. Usage: Read it to pick the channel's button kind.
            # Do the right thing on tap; drop the button where a channel lacks the kind.
            type:,
            # Aliases: Code. Group: Buttons and suggested replies. Usage: Map it to the code a
            # copyCode button copies (WhatsApp up to 20 characters). Put the code on the
            # clipboard; required for copyCode.
            code: nil,
            # Aliases: Calendar event. Group: Buttons and suggested replies. Usage: Map it to
            # the event an RCS create-calendar-event action adds. Save the event to the
            # recipient's calendar; required for calendar.
            event: nil,
            # Aliases: Flow ID. Group: Buttons and suggested replies. Usage: Map it to the
            # flow_id of a WhatsApp FLOW button: the id WhatsApp Manager shows for a Flow
            # published on the WhatsApp account that sends the template. Open the Flow;
            # required for flow. Only WhatsApp shows a flow button; drop it on every other
            # channel.
            flow_id: nil,
            location: nil,
            # Aliases: Webview (webview). Group: Buttons and suggested replies. Usage: Map it
            # to the RCS browser or webview choice, or a Telegram Mini App for webview. Open
            # the page in a browser or inside the chat; where a channel opens a browser only,
            # a good candidate to remove.
            open_: nil,
            # Aliases: Postback data, Callback data. Group: Buttons and suggested replies.
            # Usage: Send it back when a reply button is tapped (RCS up to 2,048 characters;
            # Telegram 1–64 bytes). Tell the replies apart; where a channel sends back the
            # label only, a good candidate to remove.
            payload: nil,
            # Aliases: Number. Group: Buttons and suggested replies. Usage: Map it to the
            # number a call button dials (WhatsApp 20 characters). Start a phone call;
            # required for call.
            phone: nil,
            # Aliases: Webview mode. Group: Buttons and suggested replies. Usage: Map it to
            # the RCS webview mode. Size the in-chat page; drop it on every other channel.
            size: nil,
            # Aliases: none. Group: Buttons and suggested replies. Usage: Map it to the
            # address a url button opens (WhatsApp up to 2,000 characters with 1 variable at
            # the end; Viber 1,000). Open the page; required for url.
            url: nil
          )
          end

          sig do
            override.returns(
              {
                label: String,
                type: Sentdm::StlDocument::Card::Button::Type::OrSymbol,
                code: String,
                event: Sentdm::StlDocument::Card::Button::Event,
                flow_id: String,
                location: Sentdm::StlDocument::Card::Button::Location,
                open_: Sentdm::StlDocument::Card::Button::Open::OrSymbol,
                payload: String,
                phone: String,
                size: Sentdm::StlDocument::Card::Button::Size::OrSymbol,
                url: T.anything
              }
            )
          end
          def to_hash
          end

          # Aliases: Quick reply, Suggested reply, Callback (reply); URL button, Open URL,
          # Mini App, Web app (url); Phone number, Dial (call); Copy code, Copy-text, Coupon
          # code (copyCode); Share location, Request location (shareLocation); View location
          # (viewLocation); Create calendar event (calendar); WhatsApp Flow (flow). Group:
          # Buttons and suggested replies. Usage: Read it to pick the channel's button kind.
          # Do the right thing on tap; drop the button where a channel lacks the kind.
          module Type
            extend Sentdm::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(Symbol, Sentdm::StlDocument::Card::Button::Type)
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            REPLY =
              T.let(
                :reply,
                Sentdm::StlDocument::Card::Button::Type::TaggedSymbol
              )
            URL =
              T.let(:url, Sentdm::StlDocument::Card::Button::Type::TaggedSymbol)
            CALL =
              T.let(
                :call,
                Sentdm::StlDocument::Card::Button::Type::TaggedSymbol
              )
            COPY_CODE =
              T.let(
                :copyCode,
                Sentdm::StlDocument::Card::Button::Type::TaggedSymbol
              )
            SHARE_LOCATION =
              T.let(
                :shareLocation,
                Sentdm::StlDocument::Card::Button::Type::TaggedSymbol
              )
            VIEW_LOCATION =
              T.let(
                :viewLocation,
                Sentdm::StlDocument::Card::Button::Type::TaggedSymbol
              )
            CALENDAR =
              T.let(
                :calendar,
                Sentdm::StlDocument::Card::Button::Type::TaggedSymbol
              )
            FLOW =
              T.let(
                :flow,
                Sentdm::StlDocument::Card::Button::Type::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[Sentdm::StlDocument::Card::Button::Type::TaggedSymbol]
              )
            end
            def self.values
            end
          end

          class Event < Sentdm::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Sentdm::StlDocument::Card::Button::Event,
                  Sentdm::Internal::AnyHash
                )
              end

            # Aliases: none. Group: Buttons and suggested replies. Usage: Map it to the
            # event's end time. Place the event in the calendar; never remove it.
            sig { returns(Time) }
            attr_accessor :end_

            # Aliases: none. Group: Buttons and suggested replies. Usage: Map it to the
            # event's start time. Place the event in the calendar; never remove it.
            sig { returns(Time) }
            attr_accessor :start

            # Aliases: Event title. Group: Buttons and suggested replies. Usage: Map it to the
            # event title (RCS up to 100 characters). Name the event; never remove it.
            sig { returns(String) }
            attr_accessor :title

            # Aliases: Event description. Group: Buttons and suggested replies. Usage: Map it
            # to the event description (RCS up to 500 characters). Describe the event; a good
            # candidate to remove when space is short.
            sig { returns(T.nilable(String)) }
            attr_reader :body

            sig { params(body: String).void }
            attr_writer :body

            # Aliases: Calendar event. Group: Buttons and suggested replies. Usage: Map it to
            # the event an RCS create-calendar-event action adds. Save the event to the
            # recipient's calendar; required for calendar.
            sig do
              params(
                end_: Time,
                start: Time,
                title: String,
                body: String
              ).returns(T.attached_class)
            end
            def self.new(
              # Aliases: none. Group: Buttons and suggested replies. Usage: Map it to the
              # event's end time. Place the event in the calendar; never remove it.
              end_:,
              # Aliases: none. Group: Buttons and suggested replies. Usage: Map it to the
              # event's start time. Place the event in the calendar; never remove it.
              start:,
              # Aliases: Event title. Group: Buttons and suggested replies. Usage: Map it to the
              # event title (RCS up to 100 characters). Name the event; never remove it.
              title:,
              # Aliases: Event description. Group: Buttons and suggested replies. Usage: Map it
              # to the event description (RCS up to 500 characters). Describe the event; a good
              # candidate to remove when space is short.
              body: nil
            )
            end

            sig do
              override.returns(
                { end_: Time, start: Time, title: String, body: String }
              )
            end
            def to_hash
            end
          end

          class Location < Sentdm::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Sentdm::StlDocument::Card::Button::Location,
                  Sentdm::Internal::AnyHash
                )
              end

            # Aliases: none. Group: Location and contact. Usage: Map it to the location's
            # latitude. Place the pin; never remove it. May be a variable ({{name}}) filled
            # with a number per send.
            sig do
              returns(
                Sentdm::StlDocument::Card::Button::Location::Latitude::Variants
              )
            end
            attr_accessor :latitude

            # Aliases: none. Group: Location and contact. Usage: Map it to the location's
            # longitude. Place the pin; never remove it. May be a variable ({{name}}) filled
            # with a number per send.
            sig do
              returns(
                Sentdm::StlDocument::Card::Button::Location::Longitude::Variants
              )
            end
            attr_accessor :longitude

            # Aliases: Venue address. Group: Location and contact. Usage: Map it to the
            # place's address (a Telegram venue's address). Describe where the place is; drop
            # it where a channel shows the pin only.
            sig { returns(T.nilable(String)) }
            attr_reader :address

            sig { params(address: String).void }
            attr_writer :address

            # Aliases: Place name, Venue title. Group: Location and contact. Usage: Map it to
            # the place's name (a Telegram venue's title). Name the place; drop it where a
            # channel shows the pin only.
            sig { returns(T.nilable(String)) }
            attr_reader :name

            sig { params(name: String).void }
            attr_writer :name

            sig do
              params(
                latitude:
                  Sentdm::StlDocument::Card::Button::Location::Latitude::Variants,
                longitude:
                  Sentdm::StlDocument::Card::Button::Location::Longitude::Variants,
                address: String,
                name: String
              ).returns(T.attached_class)
            end
            def self.new(
              # Aliases: none. Group: Location and contact. Usage: Map it to the location's
              # latitude. Place the pin; never remove it. May be a variable ({{name}}) filled
              # with a number per send.
              latitude:,
              # Aliases: none. Group: Location and contact. Usage: Map it to the location's
              # longitude. Place the pin; never remove it. May be a variable ({{name}}) filled
              # with a number per send.
              longitude:,
              # Aliases: Venue address. Group: Location and contact. Usage: Map it to the
              # place's address (a Telegram venue's address). Describe where the place is; drop
              # it where a channel shows the pin only.
              address: nil,
              # Aliases: Place name, Venue title. Group: Location and contact. Usage: Map it to
              # the place's name (a Telegram venue's title). Name the place; drop it where a
              # channel shows the pin only.
              name: nil
            )
            end

            sig do
              override.returns(
                {
                  latitude:
                    Sentdm::StlDocument::Card::Button::Location::Latitude::Variants,
                  longitude:
                    Sentdm::StlDocument::Card::Button::Location::Longitude::Variants,
                  address: String,
                  name: String
                }
              )
            end
            def to_hash
            end

            # Aliases: none. Group: Location and contact. Usage: Map it to the location's
            # latitude. Place the pin; never remove it. May be a variable ({{name}}) filled
            # with a number per send.
            module Latitude
              extend Sentdm::Internal::Type::Union

              Variants = T.type_alias { T.any(Float, String) }

              sig do
                override.returns(
                  T::Array[
                    Sentdm::StlDocument::Card::Button::Location::Latitude::Variants
                  ]
                )
              end
              def self.variants
              end
            end

            # Aliases: none. Group: Location and contact. Usage: Map it to the location's
            # longitude. Place the pin; never remove it. May be a variable ({{name}}) filled
            # with a number per send.
            module Longitude
              extend Sentdm::Internal::Type::Union

              Variants = T.type_alias { T.any(Float, String) }

              sig do
                override.returns(
                  T::Array[
                    Sentdm::StlDocument::Card::Button::Location::Longitude::Variants
                  ]
                )
              end
              def self.variants
              end
            end
          end

          # Aliases: Webview (webview). Group: Buttons and suggested replies. Usage: Map it
          # to the RCS browser or webview choice, or a Telegram Mini App for webview. Open
          # the page in a browser or inside the chat; where a channel opens a browser only,
          # a good candidate to remove.
          module Open
            extend Sentdm::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(Symbol, Sentdm::StlDocument::Card::Button::Open)
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            BROWSER =
              T.let(
                :browser,
                Sentdm::StlDocument::Card::Button::Open::TaggedSymbol
              )
            WEBVIEW =
              T.let(
                :webview,
                Sentdm::StlDocument::Card::Button::Open::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[Sentdm::StlDocument::Card::Button::Open::TaggedSymbol]
              )
            end
            def self.values
            end
          end

          # Aliases: Webview mode. Group: Buttons and suggested replies. Usage: Map it to
          # the RCS webview mode. Size the in-chat page; drop it on every other channel.
          module Size
            extend Sentdm::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(Symbol, Sentdm::StlDocument::Card::Button::Size)
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            FULL =
              T.let(
                :full,
                Sentdm::StlDocument::Card::Button::Size::TaggedSymbol
              )
            HALF =
              T.let(
                :half,
                Sentdm::StlDocument::Card::Button::Size::TaggedSymbol
              )
            TALL =
              T.let(
                :tall,
                Sentdm::StlDocument::Card::Button::Size::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[Sentdm::StlDocument::Card::Button::Size::TaggedSymbol]
              )
            end
            def self.values
            end
          end
        end

        class Layout < Sentdm::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Sentdm::StlDocument::Card::Layout,
                Sentdm::Internal::AnyHash
              )
            end

          # Aliases: Media height. Group: Rich card. Usage: Map it to the RCS media height
          # (short 112, medium 168, tall 264 DP). Size the card's media; drop it elsewhere.
          sig do
            returns(
              T.nilable(
                Sentdm::StlDocument::Card::Layout::MediaHeight::OrSymbol
              )
            )
          end
          attr_reader :media_height

          sig do
            params(
              media_height:
                Sentdm::StlDocument::Card::Layout::MediaHeight::OrSymbol
            ).void
          end
          attr_writer :media_height

          # Aliases: Card orientation. Group: Rich card. Usage: Map it to the RCS card
          # orientation. Put the media above or beside the text; drop it elsewhere.
          sig do
            returns(
              T.nilable(
                Sentdm::StlDocument::Card::Layout::Orientation::OrSymbol
              )
            )
          end
          attr_reader :orientation

          sig do
            params(
              orientation:
                Sentdm::StlDocument::Card::Layout::Orientation::OrSymbol
            ).void
          end
          attr_writer :orientation

          # Aliases: Card layout. Group: Rich card. Usage: Map it to the RCS standalone
          # card's orientation and media height. Arrange the card; drop it on every other
          # channel.
          sig do
            params(
              media_height:
                Sentdm::StlDocument::Card::Layout::MediaHeight::OrSymbol,
              orientation:
                Sentdm::StlDocument::Card::Layout::Orientation::OrSymbol
            ).returns(T.attached_class)
          end
          def self.new(
            # Aliases: Media height. Group: Rich card. Usage: Map it to the RCS media height
            # (short 112, medium 168, tall 264 DP). Size the card's media; drop it elsewhere.
            media_height: nil,
            # Aliases: Card orientation. Group: Rich card. Usage: Map it to the RCS card
            # orientation. Put the media above or beside the text; drop it elsewhere.
            orientation: nil
          )
          end

          sig do
            override.returns(
              {
                media_height:
                  Sentdm::StlDocument::Card::Layout::MediaHeight::OrSymbol,
                orientation:
                  Sentdm::StlDocument::Card::Layout::Orientation::OrSymbol
              }
            )
          end
          def to_hash
          end

          # Aliases: Media height. Group: Rich card. Usage: Map it to the RCS media height
          # (short 112, medium 168, tall 264 DP). Size the card's media; drop it elsewhere.
          module MediaHeight
            extend Sentdm::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(Symbol, Sentdm::StlDocument::Card::Layout::MediaHeight)
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            SHORT =
              T.let(
                :short,
                Sentdm::StlDocument::Card::Layout::MediaHeight::TaggedSymbol
              )
            MEDIUM =
              T.let(
                :medium,
                Sentdm::StlDocument::Card::Layout::MediaHeight::TaggedSymbol
              )
            TALL =
              T.let(
                :tall,
                Sentdm::StlDocument::Card::Layout::MediaHeight::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Sentdm::StlDocument::Card::Layout::MediaHeight::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          # Aliases: Card orientation. Group: Rich card. Usage: Map it to the RCS card
          # orientation. Put the media above or beside the text; drop it elsewhere.
          module Orientation
            extend Sentdm::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(Symbol, Sentdm::StlDocument::Card::Layout::Orientation)
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            VERTICAL =
              T.let(
                :vertical,
                Sentdm::StlDocument::Card::Layout::Orientation::TaggedSymbol
              )
            HORIZONTAL =
              T.let(
                :horizontal,
                Sentdm::StlDocument::Card::Layout::Orientation::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Sentdm::StlDocument::Card::Layout::Orientation::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end
        end

        class Media < Sentdm::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(Sentdm::StlDocument::Card::Media, Sentdm::Internal::AnyHash)
            end

          # Aliases: Picture, Photos (image); File (document); GIF (animation); Voice note
          # (voice). Group: Media attachments. Usage: Read it to pick the channel's media
          # kind. Show the file the right way; where a channel lacks the kind, fall back
          # (voice and videoNote to audio and video, livePhoto to image, animation to video)
          # or drop the item.
          sig { returns(Sentdm::StlDocument::Card::Media::Type::OrSymbol) }
          attr_accessor :type

          # Aliases: Media URL. Group: Media attachments. Usage: Read it to fetch or upload
          # the file for the channel. Point to the file; never remove it. May be a variable
          # alone ({{name}}) or contain variables, filled per send, so an approved template
          # can send a different file each time.
          sig { returns(Sentdm::StlDocument::Card::Media::URL::Variants) }
          attr_accessor :url

          # Aliases: Thumbnail. Group: Media attachments. Usage: Map it to the RCS thumbnail
          # or the Viber video thumbnail. Show a preview while the file loads; drop it where
          # a channel makes its own.
          sig { returns(T.nilable(String)) }
          attr_reader :thumbnail

          sig { params(thumbnail: String).void }
          attr_writer :thumbnail

          sig do
            params(
              type: Sentdm::StlDocument::Card::Media::Type::OrSymbol,
              url: Sentdm::StlDocument::Card::Media::URL::Variants,
              thumbnail: String
            ).returns(T.attached_class)
          end
          def self.new(
            # Aliases: Picture, Photos (image); File (document); GIF (animation); Voice note
            # (voice). Group: Media attachments. Usage: Read it to pick the channel's media
            # kind. Show the file the right way; where a channel lacks the kind, fall back
            # (voice and videoNote to audio and video, livePhoto to image, animation to video)
            # or drop the item.
            type:,
            # Aliases: Media URL. Group: Media attachments. Usage: Read it to fetch or upload
            # the file for the channel. Point to the file; never remove it. May be a variable
            # alone ({{name}}) or contain variables, filled per send, so an approved template
            # can send a different file each time.
            url:,
            # Aliases: Thumbnail. Group: Media attachments. Usage: Map it to the RCS thumbnail
            # or the Viber video thumbnail. Show a preview while the file loads; drop it where
            # a channel makes its own.
            thumbnail: nil
          )
          end

          sig do
            override.returns(
              {
                type: Sentdm::StlDocument::Card::Media::Type::OrSymbol,
                url: Sentdm::StlDocument::Card::Media::URL::Variants,
                thumbnail: String
              }
            )
          end
          def to_hash
          end

          # Aliases: Picture, Photos (image); File (document); GIF (animation); Voice note
          # (voice). Group: Media attachments. Usage: Read it to pick the channel's media
          # kind. Show the file the right way; where a channel lacks the kind, fall back
          # (voice and videoNote to audio and video, livePhoto to image, animation to video)
          # or drop the item.
          module Type
            extend Sentdm::Internal::Type::Enum

            TaggedSymbol =
              T.type_alias do
                T.all(Symbol, Sentdm::StlDocument::Card::Media::Type)
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            IMAGE =
              T.let(
                :image,
                Sentdm::StlDocument::Card::Media::Type::TaggedSymbol
              )
            VIDEO =
              T.let(
                :video,
                Sentdm::StlDocument::Card::Media::Type::TaggedSymbol
              )
            AUDIO =
              T.let(
                :audio,
                Sentdm::StlDocument::Card::Media::Type::TaggedSymbol
              )
            DOCUMENT =
              T.let(
                :document,
                Sentdm::StlDocument::Card::Media::Type::TaggedSymbol
              )
            ANIMATION =
              T.let(
                :animation,
                Sentdm::StlDocument::Card::Media::Type::TaggedSymbol
              )
            STICKER =
              T.let(
                :sticker,
                Sentdm::StlDocument::Card::Media::Type::TaggedSymbol
              )
            VOICE =
              T.let(
                :voice,
                Sentdm::StlDocument::Card::Media::Type::TaggedSymbol
              )
            VIDEO_NOTE =
              T.let(
                :videoNote,
                Sentdm::StlDocument::Card::Media::Type::TaggedSymbol
              )
            LIVE_PHOTO =
              T.let(
                :livePhoto,
                Sentdm::StlDocument::Card::Media::Type::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[Sentdm::StlDocument::Card::Media::Type::TaggedSymbol]
              )
            end
            def self.values
            end
          end

          # Aliases: Media URL. Group: Media attachments. Usage: Read it to fetch or upload
          # the file for the channel. Point to the file; never remove it. May be a variable
          # alone ({{name}}) or contain variables, filled per send, so an approved template
          # can send a different file each time.
          module URL
            extend Sentdm::Internal::Type::Union

            Variants = T.type_alias { T.any(T.anything, String) }

            sig do
              override.returns(
                T::Array[Sentdm::StlDocument::Card::Media::URL::Variants]
              )
            end
            def self.variants
            end
          end
        end
      end

      class Carousel < Sentdm::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(Sentdm::StlDocument::Carousel, Sentdm::Internal::AnyHash)
          end

        # Aliases: Cards. Group: Carousel. Usage: Map each item to one carousel card, in
        # order. Show one swipeable card per item; past a channel's count (Viber 2–5),
        # drop the last cards.
        sig { returns(T::Array[Sentdm::StlDocument::Carousel::Card]) }
        attr_accessor :cards

        # Aliases: Card width. Group: Carousel. Usage: Map it to the RCS carousel card
        # width (small 180 DP, medium 296 DP). Size the cards; drop it on every other
        # channel.
        sig do
          returns(T.nilable(Sentdm::StlDocument::Carousel::Width::OrSymbol))
        end
        attr_reader :width

        sig do
          params(width: Sentdm::StlDocument::Carousel::Width::OrSymbol).void
        end
        attr_writer :width

        # Aliases: Carousel, Media card carousel, Rich media, Slideshow. Group: Carousel.
        # Usage: Map it to the WhatsApp media card carousel, the RCS carousel, the Viber
        # carousel or a Telegram media group or slideshow. Show several cards to swipe
        # through; where a channel has no carousel, a good candidate to cut to its first
        # card or to turn into a list.
        sig do
          params(
            cards: T::Array[Sentdm::StlDocument::Carousel::Card::OrHash],
            width: Sentdm::StlDocument::Carousel::Width::OrSymbol
          ).returns(T.attached_class)
        end
        def self.new(
          # Aliases: Cards. Group: Carousel. Usage: Map each item to one carousel card, in
          # order. Show one swipeable card per item; past a channel's count (Viber 2–5),
          # drop the last cards.
          cards:,
          # Aliases: Card width. Group: Carousel. Usage: Map it to the RCS carousel card
          # width (small 180 DP, medium 296 DP). Size the cards; drop it on every other
          # channel.
          width: nil
        )
        end

        sig do
          override.returns(
            {
              cards: T::Array[Sentdm::StlDocument::Carousel::Card],
              width: Sentdm::StlDocument::Carousel::Width::OrSymbol
            }
          )
        end
        def to_hash
        end

        class Card < Sentdm::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Sentdm::StlDocument::Carousel::Card,
                Sentdm::Internal::AnyHash
              )
            end

          # Aliases: Card body. Group: Rich card. Usage: Map it to the card text (RCS
          # description 2,000; WhatsApp card body 160; Viber content 1,000, 200
          # recommended). Describe the card; shorten it to the channel's limit.
          sig { returns(T.nilable(String)) }
          attr_reader :body

          sig { params(body: String).void }
          attr_writer :body

          # Aliases: Card buttons, Card suggestions. Group: Rich card. Usage: Map each item
          # to a card button (RCS up to 4, WhatsApp carousel up to 2). Let the recipient act
          # on this card; past the limit, drop the last items.
          sig do
            returns(
              T.nilable(T::Array[Sentdm::StlDocument::Carousel::Card::Button])
            )
          end
          attr_reader :buttons

          sig do
            params(
              buttons:
                T::Array[Sentdm::StlDocument::Carousel::Card::Button::OrHash]
            ).void
          end
          attr_writer :buttons

          sig { returns(T.nilable(Sentdm::StlDocument::Carousel::Card::Media)) }
          attr_reader :media

          sig do
            params(
              media: Sentdm::StlDocument::Carousel::Card::Media::OrHash
            ).void
          end
          attr_writer :media

          # Aliases: Title, Card title. Group: Rich card. Usage: Map it to the card title
          # (RCS 200 characters; Viber 38). Name the card; a good candidate to fold into the
          # card text where a channel has no card title (WhatsApp).
          sig { returns(T.nilable(String)) }
          attr_reader :title

          sig { params(title: String).void }
          attr_writer :title

          sig do
            params(
              body: String,
              buttons:
                T::Array[Sentdm::StlDocument::Carousel::Card::Button::OrHash],
              media: Sentdm::StlDocument::Carousel::Card::Media::OrHash,
              title: String
            ).returns(T.attached_class)
          end
          def self.new(
            # Aliases: Card body. Group: Rich card. Usage: Map it to the card text (RCS
            # description 2,000; WhatsApp card body 160; Viber content 1,000, 200
            # recommended). Describe the card; shorten it to the channel's limit.
            body: nil,
            # Aliases: Card buttons, Card suggestions. Group: Rich card. Usage: Map each item
            # to a card button (RCS up to 4, WhatsApp carousel up to 2). Let the recipient act
            # on this card; past the limit, drop the last items.
            buttons: nil,
            media: nil,
            # Aliases: Title, Card title. Group: Rich card. Usage: Map it to the card title
            # (RCS 200 characters; Viber 38). Name the card; a good candidate to fold into the
            # card text where a channel has no card title (WhatsApp).
            title: nil
          )
          end

          sig do
            override.returns(
              {
                body: String,
                buttons: T::Array[Sentdm::StlDocument::Carousel::Card::Button],
                media: Sentdm::StlDocument::Carousel::Card::Media,
                title: String
              }
            )
          end
          def to_hash
          end

          class Button < Sentdm::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Sentdm::StlDocument::Carousel::Card::Button,
                  Sentdm::Internal::AnyHash
                )
              end

            # Aliases: Button label. Group: Buttons and suggested replies. Usage: Map it to
            # the button's text. Name the action; never remove it, and shorten it to the
            # channel's limit (25 on WhatsApp and RCS, 30 on Viber).
            sig { returns(String) }
            attr_accessor :label

            # Aliases: Quick reply, Suggested reply, Callback (reply); URL button, Open URL,
            # Mini App, Web app (url); Phone number, Dial (call); Copy code, Copy-text, Coupon
            # code (copyCode); Share location, Request location (shareLocation); View location
            # (viewLocation); Create calendar event (calendar); WhatsApp Flow (flow). Group:
            # Buttons and suggested replies. Usage: Read it to pick the channel's button kind.
            # Do the right thing on tap; drop the button where a channel lacks the kind.
            sig do
              returns(
                Sentdm::StlDocument::Carousel::Card::Button::Type::OrSymbol
              )
            end
            attr_accessor :type

            # Aliases: Code. Group: Buttons and suggested replies. Usage: Map it to the code a
            # copyCode button copies (WhatsApp up to 20 characters). Put the code on the
            # clipboard; required for copyCode.
            sig { returns(T.nilable(String)) }
            attr_reader :code

            sig { params(code: String).void }
            attr_writer :code

            # Aliases: Calendar event. Group: Buttons and suggested replies. Usage: Map it to
            # the event an RCS create-calendar-event action adds. Save the event to the
            # recipient's calendar; required for calendar.
            sig do
              returns(
                T.nilable(Sentdm::StlDocument::Carousel::Card::Button::Event)
              )
            end
            attr_reader :event

            sig do
              params(
                event:
                  Sentdm::StlDocument::Carousel::Card::Button::Event::OrHash
              ).void
            end
            attr_writer :event

            # Aliases: Flow ID. Group: Buttons and suggested replies. Usage: Map it to the
            # flow_id of a WhatsApp FLOW button: the id WhatsApp Manager shows for a Flow
            # published on the WhatsApp account that sends the template. Open the Flow;
            # required for flow. Only WhatsApp shows a flow button; drop it on every other
            # channel.
            sig { returns(T.nilable(String)) }
            attr_reader :flow_id

            sig { params(flow_id: String).void }
            attr_writer :flow_id

            sig do
              returns(
                T.nilable(Sentdm::StlDocument::Carousel::Card::Button::Location)
              )
            end
            attr_reader :location

            sig do
              params(
                location:
                  Sentdm::StlDocument::Carousel::Card::Button::Location::OrHash
              ).void
            end
            attr_writer :location

            # Aliases: Webview (webview). Group: Buttons and suggested replies. Usage: Map it
            # to the RCS browser or webview choice, or a Telegram Mini App for webview. Open
            # the page in a browser or inside the chat; where a channel opens a browser only,
            # a good candidate to remove.
            sig do
              returns(
                T.nilable(
                  Sentdm::StlDocument::Carousel::Card::Button::Open::OrSymbol
                )
              )
            end
            attr_reader :open_

            sig do
              params(
                open_:
                  Sentdm::StlDocument::Carousel::Card::Button::Open::OrSymbol
              ).void
            end
            attr_writer :open_

            # Aliases: Postback data, Callback data. Group: Buttons and suggested replies.
            # Usage: Send it back when a reply button is tapped (RCS up to 2,048 characters;
            # Telegram 1–64 bytes). Tell the replies apart; where a channel sends back the
            # label only, a good candidate to remove.
            sig { returns(T.nilable(String)) }
            attr_reader :payload

            sig { params(payload: String).void }
            attr_writer :payload

            # Aliases: Number. Group: Buttons and suggested replies. Usage: Map it to the
            # number a call button dials (WhatsApp 20 characters). Start a phone call;
            # required for call.
            sig { returns(T.nilable(String)) }
            attr_reader :phone

            sig { params(phone: String).void }
            attr_writer :phone

            # Aliases: Webview mode. Group: Buttons and suggested replies. Usage: Map it to
            # the RCS webview mode. Size the in-chat page; drop it on every other channel.
            sig do
              returns(
                T.nilable(
                  Sentdm::StlDocument::Carousel::Card::Button::Size::OrSymbol
                )
              )
            end
            attr_reader :size

            sig do
              params(
                size:
                  Sentdm::StlDocument::Carousel::Card::Button::Size::OrSymbol
              ).void
            end
            attr_writer :size

            # Aliases: none. Group: Buttons and suggested replies. Usage: Map it to the
            # address a url button opens (WhatsApp up to 2,000 characters with 1 variable at
            # the end; Viber 1,000). Open the page; required for url.
            sig { returns(T.nilable(T.anything)) }
            attr_reader :url

            sig { params(url: T.anything).void }
            attr_writer :url

            sig do
              params(
                label: String,
                type:
                  Sentdm::StlDocument::Carousel::Card::Button::Type::OrSymbol,
                code: String,
                event:
                  Sentdm::StlDocument::Carousel::Card::Button::Event::OrHash,
                flow_id: String,
                location:
                  Sentdm::StlDocument::Carousel::Card::Button::Location::OrHash,
                open_:
                  Sentdm::StlDocument::Carousel::Card::Button::Open::OrSymbol,
                payload: String,
                phone: String,
                size:
                  Sentdm::StlDocument::Carousel::Card::Button::Size::OrSymbol,
                url: T.anything
              ).returns(T.attached_class)
            end
            def self.new(
              # Aliases: Button label. Group: Buttons and suggested replies. Usage: Map it to
              # the button's text. Name the action; never remove it, and shorten it to the
              # channel's limit (25 on WhatsApp and RCS, 30 on Viber).
              label:,
              # Aliases: Quick reply, Suggested reply, Callback (reply); URL button, Open URL,
              # Mini App, Web app (url); Phone number, Dial (call); Copy code, Copy-text, Coupon
              # code (copyCode); Share location, Request location (shareLocation); View location
              # (viewLocation); Create calendar event (calendar); WhatsApp Flow (flow). Group:
              # Buttons and suggested replies. Usage: Read it to pick the channel's button kind.
              # Do the right thing on tap; drop the button where a channel lacks the kind.
              type:,
              # Aliases: Code. Group: Buttons and suggested replies. Usage: Map it to the code a
              # copyCode button copies (WhatsApp up to 20 characters). Put the code on the
              # clipboard; required for copyCode.
              code: nil,
              # Aliases: Calendar event. Group: Buttons and suggested replies. Usage: Map it to
              # the event an RCS create-calendar-event action adds. Save the event to the
              # recipient's calendar; required for calendar.
              event: nil,
              # Aliases: Flow ID. Group: Buttons and suggested replies. Usage: Map it to the
              # flow_id of a WhatsApp FLOW button: the id WhatsApp Manager shows for a Flow
              # published on the WhatsApp account that sends the template. Open the Flow;
              # required for flow. Only WhatsApp shows a flow button; drop it on every other
              # channel.
              flow_id: nil,
              location: nil,
              # Aliases: Webview (webview). Group: Buttons and suggested replies. Usage: Map it
              # to the RCS browser or webview choice, or a Telegram Mini App for webview. Open
              # the page in a browser or inside the chat; where a channel opens a browser only,
              # a good candidate to remove.
              open_: nil,
              # Aliases: Postback data, Callback data. Group: Buttons and suggested replies.
              # Usage: Send it back when a reply button is tapped (RCS up to 2,048 characters;
              # Telegram 1–64 bytes). Tell the replies apart; where a channel sends back the
              # label only, a good candidate to remove.
              payload: nil,
              # Aliases: Number. Group: Buttons and suggested replies. Usage: Map it to the
              # number a call button dials (WhatsApp 20 characters). Start a phone call;
              # required for call.
              phone: nil,
              # Aliases: Webview mode. Group: Buttons and suggested replies. Usage: Map it to
              # the RCS webview mode. Size the in-chat page; drop it on every other channel.
              size: nil,
              # Aliases: none. Group: Buttons and suggested replies. Usage: Map it to the
              # address a url button opens (WhatsApp up to 2,000 characters with 1 variable at
              # the end; Viber 1,000). Open the page; required for url.
              url: nil
            )
            end

            sig do
              override.returns(
                {
                  label: String,
                  type:
                    Sentdm::StlDocument::Carousel::Card::Button::Type::OrSymbol,
                  code: String,
                  event: Sentdm::StlDocument::Carousel::Card::Button::Event,
                  flow_id: String,
                  location:
                    Sentdm::StlDocument::Carousel::Card::Button::Location,
                  open_:
                    Sentdm::StlDocument::Carousel::Card::Button::Open::OrSymbol,
                  payload: String,
                  phone: String,
                  size:
                    Sentdm::StlDocument::Carousel::Card::Button::Size::OrSymbol,
                  url: T.anything
                }
              )
            end
            def to_hash
            end

            # Aliases: Quick reply, Suggested reply, Callback (reply); URL button, Open URL,
            # Mini App, Web app (url); Phone number, Dial (call); Copy code, Copy-text, Coupon
            # code (copyCode); Share location, Request location (shareLocation); View location
            # (viewLocation); Create calendar event (calendar); WhatsApp Flow (flow). Group:
            # Buttons and suggested replies. Usage: Read it to pick the channel's button kind.
            # Do the right thing on tap; drop the button where a channel lacks the kind.
            module Type
              extend Sentdm::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Sentdm::StlDocument::Carousel::Card::Button::Type
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              REPLY =
                T.let(
                  :reply,
                  Sentdm::StlDocument::Carousel::Card::Button::Type::TaggedSymbol
                )
              URL =
                T.let(
                  :url,
                  Sentdm::StlDocument::Carousel::Card::Button::Type::TaggedSymbol
                )
              CALL =
                T.let(
                  :call,
                  Sentdm::StlDocument::Carousel::Card::Button::Type::TaggedSymbol
                )
              COPY_CODE =
                T.let(
                  :copyCode,
                  Sentdm::StlDocument::Carousel::Card::Button::Type::TaggedSymbol
                )
              SHARE_LOCATION =
                T.let(
                  :shareLocation,
                  Sentdm::StlDocument::Carousel::Card::Button::Type::TaggedSymbol
                )
              VIEW_LOCATION =
                T.let(
                  :viewLocation,
                  Sentdm::StlDocument::Carousel::Card::Button::Type::TaggedSymbol
                )
              CALENDAR =
                T.let(
                  :calendar,
                  Sentdm::StlDocument::Carousel::Card::Button::Type::TaggedSymbol
                )
              FLOW =
                T.let(
                  :flow,
                  Sentdm::StlDocument::Carousel::Card::Button::Type::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Sentdm::StlDocument::Carousel::Card::Button::Type::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end

            class Event < Sentdm::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Sentdm::StlDocument::Carousel::Card::Button::Event,
                    Sentdm::Internal::AnyHash
                  )
                end

              # Aliases: none. Group: Buttons and suggested replies. Usage: Map it to the
              # event's end time. Place the event in the calendar; never remove it.
              sig { returns(Time) }
              attr_accessor :end_

              # Aliases: none. Group: Buttons and suggested replies. Usage: Map it to the
              # event's start time. Place the event in the calendar; never remove it.
              sig { returns(Time) }
              attr_accessor :start

              # Aliases: Event title. Group: Buttons and suggested replies. Usage: Map it to the
              # event title (RCS up to 100 characters). Name the event; never remove it.
              sig { returns(String) }
              attr_accessor :title

              # Aliases: Event description. Group: Buttons and suggested replies. Usage: Map it
              # to the event description (RCS up to 500 characters). Describe the event; a good
              # candidate to remove when space is short.
              sig { returns(T.nilable(String)) }
              attr_reader :body

              sig { params(body: String).void }
              attr_writer :body

              # Aliases: Calendar event. Group: Buttons and suggested replies. Usage: Map it to
              # the event an RCS create-calendar-event action adds. Save the event to the
              # recipient's calendar; required for calendar.
              sig do
                params(
                  end_: Time,
                  start: Time,
                  title: String,
                  body: String
                ).returns(T.attached_class)
              end
              def self.new(
                # Aliases: none. Group: Buttons and suggested replies. Usage: Map it to the
                # event's end time. Place the event in the calendar; never remove it.
                end_:,
                # Aliases: none. Group: Buttons and suggested replies. Usage: Map it to the
                # event's start time. Place the event in the calendar; never remove it.
                start:,
                # Aliases: Event title. Group: Buttons and suggested replies. Usage: Map it to the
                # event title (RCS up to 100 characters). Name the event; never remove it.
                title:,
                # Aliases: Event description. Group: Buttons and suggested replies. Usage: Map it
                # to the event description (RCS up to 500 characters). Describe the event; a good
                # candidate to remove when space is short.
                body: nil
              )
              end

              sig do
                override.returns(
                  { end_: Time, start: Time, title: String, body: String }
                )
              end
              def to_hash
              end
            end

            class Location < Sentdm::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Sentdm::StlDocument::Carousel::Card::Button::Location,
                    Sentdm::Internal::AnyHash
                  )
                end

              # Aliases: none. Group: Location and contact. Usage: Map it to the location's
              # latitude. Place the pin; never remove it. May be a variable ({{name}}) filled
              # with a number per send.
              sig do
                returns(
                  Sentdm::StlDocument::Carousel::Card::Button::Location::Latitude::Variants
                )
              end
              attr_accessor :latitude

              # Aliases: none. Group: Location and contact. Usage: Map it to the location's
              # longitude. Place the pin; never remove it. May be a variable ({{name}}) filled
              # with a number per send.
              sig do
                returns(
                  Sentdm::StlDocument::Carousel::Card::Button::Location::Longitude::Variants
                )
              end
              attr_accessor :longitude

              # Aliases: Venue address. Group: Location and contact. Usage: Map it to the
              # place's address (a Telegram venue's address). Describe where the place is; drop
              # it where a channel shows the pin only.
              sig { returns(T.nilable(String)) }
              attr_reader :address

              sig { params(address: String).void }
              attr_writer :address

              # Aliases: Place name, Venue title. Group: Location and contact. Usage: Map it to
              # the place's name (a Telegram venue's title). Name the place; drop it where a
              # channel shows the pin only.
              sig { returns(T.nilable(String)) }
              attr_reader :name

              sig { params(name: String).void }
              attr_writer :name

              sig do
                params(
                  latitude:
                    Sentdm::StlDocument::Carousel::Card::Button::Location::Latitude::Variants,
                  longitude:
                    Sentdm::StlDocument::Carousel::Card::Button::Location::Longitude::Variants,
                  address: String,
                  name: String
                ).returns(T.attached_class)
              end
              def self.new(
                # Aliases: none. Group: Location and contact. Usage: Map it to the location's
                # latitude. Place the pin; never remove it. May be a variable ({{name}}) filled
                # with a number per send.
                latitude:,
                # Aliases: none. Group: Location and contact. Usage: Map it to the location's
                # longitude. Place the pin; never remove it. May be a variable ({{name}}) filled
                # with a number per send.
                longitude:,
                # Aliases: Venue address. Group: Location and contact. Usage: Map it to the
                # place's address (a Telegram venue's address). Describe where the place is; drop
                # it where a channel shows the pin only.
                address: nil,
                # Aliases: Place name, Venue title. Group: Location and contact. Usage: Map it to
                # the place's name (a Telegram venue's title). Name the place; drop it where a
                # channel shows the pin only.
                name: nil
              )
              end

              sig do
                override.returns(
                  {
                    latitude:
                      Sentdm::StlDocument::Carousel::Card::Button::Location::Latitude::Variants,
                    longitude:
                      Sentdm::StlDocument::Carousel::Card::Button::Location::Longitude::Variants,
                    address: String,
                    name: String
                  }
                )
              end
              def to_hash
              end

              # Aliases: none. Group: Location and contact. Usage: Map it to the location's
              # latitude. Place the pin; never remove it. May be a variable ({{name}}) filled
              # with a number per send.
              module Latitude
                extend Sentdm::Internal::Type::Union

                Variants = T.type_alias { T.any(Float, String) }

                sig do
                  override.returns(
                    T::Array[
                      Sentdm::StlDocument::Carousel::Card::Button::Location::Latitude::Variants
                    ]
                  )
                end
                def self.variants
                end
              end

              # Aliases: none. Group: Location and contact. Usage: Map it to the location's
              # longitude. Place the pin; never remove it. May be a variable ({{name}}) filled
              # with a number per send.
              module Longitude
                extend Sentdm::Internal::Type::Union

                Variants = T.type_alias { T.any(Float, String) }

                sig do
                  override.returns(
                    T::Array[
                      Sentdm::StlDocument::Carousel::Card::Button::Location::Longitude::Variants
                    ]
                  )
                end
                def self.variants
                end
              end
            end

            # Aliases: Webview (webview). Group: Buttons and suggested replies. Usage: Map it
            # to the RCS browser or webview choice, or a Telegram Mini App for webview. Open
            # the page in a browser or inside the chat; where a channel opens a browser only,
            # a good candidate to remove.
            module Open
              extend Sentdm::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Sentdm::StlDocument::Carousel::Card::Button::Open
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              BROWSER =
                T.let(
                  :browser,
                  Sentdm::StlDocument::Carousel::Card::Button::Open::TaggedSymbol
                )
              WEBVIEW =
                T.let(
                  :webview,
                  Sentdm::StlDocument::Carousel::Card::Button::Open::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Sentdm::StlDocument::Carousel::Card::Button::Open::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end

            # Aliases: Webview mode. Group: Buttons and suggested replies. Usage: Map it to
            # the RCS webview mode. Size the in-chat page; drop it on every other channel.
            module Size
              extend Sentdm::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Sentdm::StlDocument::Carousel::Card::Button::Size
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              FULL =
                T.let(
                  :full,
                  Sentdm::StlDocument::Carousel::Card::Button::Size::TaggedSymbol
                )
              HALF =
                T.let(
                  :half,
                  Sentdm::StlDocument::Carousel::Card::Button::Size::TaggedSymbol
                )
              TALL =
                T.let(
                  :tall,
                  Sentdm::StlDocument::Carousel::Card::Button::Size::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Sentdm::StlDocument::Carousel::Card::Button::Size::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          class Media < Sentdm::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Sentdm::StlDocument::Carousel::Card::Media,
                  Sentdm::Internal::AnyHash
                )
              end

            # Aliases: Picture, Photos (image); File (document); GIF (animation); Voice note
            # (voice). Group: Media attachments. Usage: Read it to pick the channel's media
            # kind. Show the file the right way; where a channel lacks the kind, fall back
            # (voice and videoNote to audio and video, livePhoto to image, animation to video)
            # or drop the item.
            sig do
              returns(
                Sentdm::StlDocument::Carousel::Card::Media::Type::OrSymbol
              )
            end
            attr_accessor :type

            # Aliases: Media URL. Group: Media attachments. Usage: Read it to fetch or upload
            # the file for the channel. Point to the file; never remove it. May be a variable
            # alone ({{name}}) or contain variables, filled per send, so an approved template
            # can send a different file each time.
            sig do
              returns(Sentdm::StlDocument::Carousel::Card::Media::URL::Variants)
            end
            attr_accessor :url

            # Aliases: Thumbnail. Group: Media attachments. Usage: Map it to the RCS thumbnail
            # or the Viber video thumbnail. Show a preview while the file loads; drop it where
            # a channel makes its own.
            sig { returns(T.nilable(String)) }
            attr_reader :thumbnail

            sig { params(thumbnail: String).void }
            attr_writer :thumbnail

            sig do
              params(
                type:
                  Sentdm::StlDocument::Carousel::Card::Media::Type::OrSymbol,
                url: Sentdm::StlDocument::Carousel::Card::Media::URL::Variants,
                thumbnail: String
              ).returns(T.attached_class)
            end
            def self.new(
              # Aliases: Picture, Photos (image); File (document); GIF (animation); Voice note
              # (voice). Group: Media attachments. Usage: Read it to pick the channel's media
              # kind. Show the file the right way; where a channel lacks the kind, fall back
              # (voice and videoNote to audio and video, livePhoto to image, animation to video)
              # or drop the item.
              type:,
              # Aliases: Media URL. Group: Media attachments. Usage: Read it to fetch or upload
              # the file for the channel. Point to the file; never remove it. May be a variable
              # alone ({{name}}) or contain variables, filled per send, so an approved template
              # can send a different file each time.
              url:,
              # Aliases: Thumbnail. Group: Media attachments. Usage: Map it to the RCS thumbnail
              # or the Viber video thumbnail. Show a preview while the file loads; drop it where
              # a channel makes its own.
              thumbnail: nil
            )
            end

            sig do
              override.returns(
                {
                  type:
                    Sentdm::StlDocument::Carousel::Card::Media::Type::OrSymbol,
                  url:
                    Sentdm::StlDocument::Carousel::Card::Media::URL::Variants,
                  thumbnail: String
                }
              )
            end
            def to_hash
            end

            # Aliases: Picture, Photos (image); File (document); GIF (animation); Voice note
            # (voice). Group: Media attachments. Usage: Read it to pick the channel's media
            # kind. Show the file the right way; where a channel lacks the kind, fall back
            # (voice and videoNote to audio and video, livePhoto to image, animation to video)
            # or drop the item.
            module Type
              extend Sentdm::Internal::Type::Enum

              TaggedSymbol =
                T.type_alias do
                  T.all(
                    Symbol,
                    Sentdm::StlDocument::Carousel::Card::Media::Type
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              IMAGE =
                T.let(
                  :image,
                  Sentdm::StlDocument::Carousel::Card::Media::Type::TaggedSymbol
                )
              VIDEO =
                T.let(
                  :video,
                  Sentdm::StlDocument::Carousel::Card::Media::Type::TaggedSymbol
                )
              AUDIO =
                T.let(
                  :audio,
                  Sentdm::StlDocument::Carousel::Card::Media::Type::TaggedSymbol
                )
              DOCUMENT =
                T.let(
                  :document,
                  Sentdm::StlDocument::Carousel::Card::Media::Type::TaggedSymbol
                )
              ANIMATION =
                T.let(
                  :animation,
                  Sentdm::StlDocument::Carousel::Card::Media::Type::TaggedSymbol
                )
              STICKER =
                T.let(
                  :sticker,
                  Sentdm::StlDocument::Carousel::Card::Media::Type::TaggedSymbol
                )
              VOICE =
                T.let(
                  :voice,
                  Sentdm::StlDocument::Carousel::Card::Media::Type::TaggedSymbol
                )
              VIDEO_NOTE =
                T.let(
                  :videoNote,
                  Sentdm::StlDocument::Carousel::Card::Media::Type::TaggedSymbol
                )
              LIVE_PHOTO =
                T.let(
                  :livePhoto,
                  Sentdm::StlDocument::Carousel::Card::Media::Type::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Sentdm::StlDocument::Carousel::Card::Media::Type::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end

            # Aliases: Media URL. Group: Media attachments. Usage: Read it to fetch or upload
            # the file for the channel. Point to the file; never remove it. May be a variable
            # alone ({{name}}) or contain variables, filled per send, so an approved template
            # can send a different file each time.
            module URL
              extend Sentdm::Internal::Type::Union

              Variants = T.type_alias { T.any(T.anything, String) }

              sig do
                override.returns(
                  T::Array[
                    Sentdm::StlDocument::Carousel::Card::Media::URL::Variants
                  ]
                )
              end
              def self.variants
              end
            end
          end
        end

        # Aliases: Card width. Group: Carousel. Usage: Map it to the RCS carousel card
        # width (small 180 DP, medium 296 DP). Size the cards; drop it on every other
        # channel.
        module Width
          extend Sentdm::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias { T.all(Symbol, Sentdm::StlDocument::Carousel::Width) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          SMALL =
            T.let(:small, Sentdm::StlDocument::Carousel::Width::TaggedSymbol)
          MEDIUM =
            T.let(:medium, Sentdm::StlDocument::Carousel::Width::TaggedSymbol)

          sig do
            override.returns(
              T::Array[Sentdm::StlDocument::Carousel::Width::TaggedSymbol]
            )
          end
          def self.values
          end
        end
      end

      class Contact < Sentdm::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(Sentdm::StlDocument::Contact, Sentdm::Internal::AnyHash)
          end

        # Aliases: none. Group: Location and contact. Usage: Map it to the contact card's
        # name. Name the contact; never remove it.
        sig { returns(String) }
        attr_accessor :name

        # Aliases: none. Group: Location and contact. Usage: Map it to the contact card's
        # phone number. Let the recipient save or call the number; keep it where the
        # channel's card takes one.
        sig { returns(T.nilable(String)) }
        attr_reader :phone

        sig { params(phone: String).void }
        attr_writer :phone

        sig { params(name: String, phone: String).returns(T.attached_class) }
        def self.new(
          # Aliases: none. Group: Location and contact. Usage: Map it to the contact card's
          # name. Name the contact; never remove it.
          name:,
          # Aliases: none. Group: Location and contact. Usage: Map it to the contact card's
          # phone number. Let the recipient save or call the number; keep it where the
          # channel's card takes one.
          phone: nil
        )
        end

        sig { override.returns({ name: String, phone: String }) }
        def to_hash
        end
      end

      # Aliases: Formatting; Markdown (markdown). Group: Text formatting. Usage: Read it
      # to turn STL marks in the text into the channel's markup. Where a channel has no
      # formatting, strip the marks and keep the words; a good candidate to simplify to
      # plain.
      module Format
        extend Sentdm::Internal::Type::Enum

        TaggedSymbol =
          T.type_alias { T.all(Symbol, Sentdm::StlDocument::Format) }
        OrSymbol = T.type_alias { T.any(Symbol, String) }

        PLAIN = T.let(:plain, Sentdm::StlDocument::Format::TaggedSymbol)
        MARKDOWN = T.let(:markdown, Sentdm::StlDocument::Format::TaggedSymbol)

        sig do
          override.returns(T::Array[Sentdm::StlDocument::Format::TaggedSymbol])
        end
        def self.values
        end
      end

      class Link < Sentdm::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(Sentdm::StlDocument::Link, Sentdm::Internal::AnyHash)
          end

        # Aliases: none. Group: Other message types. Usage: Map it to the previewed page's
        # address. Open the page; never remove it.
        sig { returns(String) }
        attr_accessor :url

        # Aliases: Link preview, Rich link, URL message. Group: Other message types.
        # Usage: Map it to an RCS link preview, an Apple rich link or a Viber URL message.
        # Show a web page as a tappable preview; elsewhere a good candidate to simplify
        # into the URL in the body.
        sig { params(url: String).returns(T.attached_class) }
        def self.new(
          # Aliases: none. Group: Other message types. Usage: Map it to the previewed page's
          # address. Open the page; never remove it.
          url:
        )
        end

        sig { override.returns({ url: String }) }
        def to_hash
        end
      end

      class Location < Sentdm::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(Sentdm::StlDocument::Location, Sentdm::Internal::AnyHash)
          end

        # Aliases: none. Group: Location and contact. Usage: Map it to the location's
        # latitude. Place the pin; never remove it. May be a variable ({{name}}) filled
        # with a number per send.
        sig { returns(Sentdm::StlDocument::Location::Latitude::Variants) }
        attr_accessor :latitude

        # Aliases: none. Group: Location and contact. Usage: Map it to the location's
        # longitude. Place the pin; never remove it. May be a variable ({{name}}) filled
        # with a number per send.
        sig { returns(Sentdm::StlDocument::Location::Longitude::Variants) }
        attr_accessor :longitude

        # Aliases: Venue address. Group: Location and contact. Usage: Map it to the
        # place's address (a Telegram venue's address). Describe where the place is; drop
        # it where a channel shows the pin only.
        sig { returns(T.nilable(String)) }
        attr_reader :address

        sig { params(address: String).void }
        attr_writer :address

        # Aliases: Place name, Venue title. Group: Location and contact. Usage: Map it to
        # the place's name (a Telegram venue's title). Name the place; drop it where a
        # channel shows the pin only.
        sig { returns(T.nilable(String)) }
        attr_reader :name

        sig { params(name: String).void }
        attr_writer :name

        sig do
          params(
            latitude: Sentdm::StlDocument::Location::Latitude::Variants,
            longitude: Sentdm::StlDocument::Location::Longitude::Variants,
            address: String,
            name: String
          ).returns(T.attached_class)
        end
        def self.new(
          # Aliases: none. Group: Location and contact. Usage: Map it to the location's
          # latitude. Place the pin; never remove it. May be a variable ({{name}}) filled
          # with a number per send.
          latitude:,
          # Aliases: none. Group: Location and contact. Usage: Map it to the location's
          # longitude. Place the pin; never remove it. May be a variable ({{name}}) filled
          # with a number per send.
          longitude:,
          # Aliases: Venue address. Group: Location and contact. Usage: Map it to the
          # place's address (a Telegram venue's address). Describe where the place is; drop
          # it where a channel shows the pin only.
          address: nil,
          # Aliases: Place name, Venue title. Group: Location and contact. Usage: Map it to
          # the place's name (a Telegram venue's title). Name the place; drop it where a
          # channel shows the pin only.
          name: nil
        )
        end

        sig do
          override.returns(
            {
              latitude: Sentdm::StlDocument::Location::Latitude::Variants,
              longitude: Sentdm::StlDocument::Location::Longitude::Variants,
              address: String,
              name: String
            }
          )
        end
        def to_hash
        end

        # Aliases: none. Group: Location and contact. Usage: Map it to the location's
        # latitude. Place the pin; never remove it. May be a variable ({{name}}) filled
        # with a number per send.
        module Latitude
          extend Sentdm::Internal::Type::Union

          Variants = T.type_alias { T.any(Float, String) }

          sig do
            override.returns(
              T::Array[Sentdm::StlDocument::Location::Latitude::Variants]
            )
          end
          def self.variants
          end
        end

        # Aliases: none. Group: Location and contact. Usage: Map it to the location's
        # longitude. Place the pin; never remove it. May be a variable ({{name}}) filled
        # with a number per send.
        module Longitude
          extend Sentdm::Internal::Type::Union

          Variants = T.type_alias { T.any(Float, String) }

          sig do
            override.returns(
              T::Array[Sentdm::StlDocument::Location::Longitude::Variants]
            )
          end
          def self.variants
          end
        end
      end

      class Media < Sentdm::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(Sentdm::StlDocument::Media, Sentdm::Internal::AnyHash)
          end

        # Aliases: Picture, Photos (image); File (document); GIF (animation); Voice note
        # (voice). Group: Media attachments. Usage: Read it to pick the channel's media
        # kind. Show the file the right way; where a channel lacks the kind, fall back
        # (voice and videoNote to audio and video, livePhoto to image, animation to video)
        # or drop the item.
        sig { returns(Sentdm::StlDocument::Media::Type::OrSymbol) }
        attr_accessor :type

        # Aliases: Media URL. Group: Media attachments. Usage: Read it to fetch or upload
        # the file for the channel. Point to the file; never remove it. May be a variable
        # alone ({{name}}) or contain variables, filled per send, so an approved template
        # can send a different file each time.
        sig { returns(Sentdm::StlDocument::Media::URL::Variants) }
        attr_accessor :url

        # Aliases: Thumbnail. Group: Media attachments. Usage: Map it to the RCS thumbnail
        # or the Viber video thumbnail. Show a preview while the file loads; drop it where
        # a channel makes its own.
        sig { returns(T.nilable(String)) }
        attr_reader :thumbnail

        sig { params(thumbnail: String).void }
        attr_writer :thumbnail

        sig do
          params(
            type: Sentdm::StlDocument::Media::Type::OrSymbol,
            url: Sentdm::StlDocument::Media::URL::Variants,
            thumbnail: String
          ).returns(T.attached_class)
        end
        def self.new(
          # Aliases: Picture, Photos (image); File (document); GIF (animation); Voice note
          # (voice). Group: Media attachments. Usage: Read it to pick the channel's media
          # kind. Show the file the right way; where a channel lacks the kind, fall back
          # (voice and videoNote to audio and video, livePhoto to image, animation to video)
          # or drop the item.
          type:,
          # Aliases: Media URL. Group: Media attachments. Usage: Read it to fetch or upload
          # the file for the channel. Point to the file; never remove it. May be a variable
          # alone ({{name}}) or contain variables, filled per send, so an approved template
          # can send a different file each time.
          url:,
          # Aliases: Thumbnail. Group: Media attachments. Usage: Map it to the RCS thumbnail
          # or the Viber video thumbnail. Show a preview while the file loads; drop it where
          # a channel makes its own.
          thumbnail: nil
        )
        end

        sig do
          override.returns(
            {
              type: Sentdm::StlDocument::Media::Type::OrSymbol,
              url: Sentdm::StlDocument::Media::URL::Variants,
              thumbnail: String
            }
          )
        end
        def to_hash
        end

        # Aliases: Picture, Photos (image); File (document); GIF (animation); Voice note
        # (voice). Group: Media attachments. Usage: Read it to pick the channel's media
        # kind. Show the file the right way; where a channel lacks the kind, fall back
        # (voice and videoNote to audio and video, livePhoto to image, animation to video)
        # or drop the item.
        module Type
          extend Sentdm::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias { T.all(Symbol, Sentdm::StlDocument::Media::Type) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          IMAGE = T.let(:image, Sentdm::StlDocument::Media::Type::TaggedSymbol)
          VIDEO = T.let(:video, Sentdm::StlDocument::Media::Type::TaggedSymbol)
          AUDIO = T.let(:audio, Sentdm::StlDocument::Media::Type::TaggedSymbol)
          DOCUMENT =
            T.let(:document, Sentdm::StlDocument::Media::Type::TaggedSymbol)
          ANIMATION =
            T.let(:animation, Sentdm::StlDocument::Media::Type::TaggedSymbol)
          STICKER =
            T.let(:sticker, Sentdm::StlDocument::Media::Type::TaggedSymbol)
          VOICE = T.let(:voice, Sentdm::StlDocument::Media::Type::TaggedSymbol)
          VIDEO_NOTE =
            T.let(:videoNote, Sentdm::StlDocument::Media::Type::TaggedSymbol)
          LIVE_PHOTO =
            T.let(:livePhoto, Sentdm::StlDocument::Media::Type::TaggedSymbol)

          sig do
            override.returns(
              T::Array[Sentdm::StlDocument::Media::Type::TaggedSymbol]
            )
          end
          def self.values
          end
        end

        # Aliases: Media URL. Group: Media attachments. Usage: Read it to fetch or upload
        # the file for the channel. Point to the file; never remove it. May be a variable
        # alone ({{name}}) or contain variables, filled per send, so an approved template
        # can send a different file each time.
        module URL
          extend Sentdm::Internal::Type::Union

          Variants = T.type_alias { T.any(T.anything, String) }

          sig do
            override.returns(
              T::Array[Sentdm::StlDocument::Media::URL::Variants]
            )
          end
          def self.variants
          end
        end
      end

      class Offer < Sentdm::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(Sentdm::StlDocument::Offer, Sentdm::Internal::AnyHash)
          end

        # Aliases: Countdown timer. Group: Commerce and offers. Usage: Map it to the
        # offer's countdown timer (WhatsApp's has_expiration). Show the time left; false
        # shows no expiry, and an offer without a countdown may leave out expiry.
        sig { returns(T.nilable(T::Boolean)) }
        attr_reader :countdown

        sig { params(countdown: T::Boolean).void }
        attr_writer :countdown

        # Aliases: Expiry date. Group: Commerce and offers. Usage: Map it to the offer's
        # expiry date. Say when the offer ends. May be a variable ({{name}}) filled with
        # an ISO 8601 date-time per send. Required unless countdown is false.
        sig { returns(T.nilable(Sentdm::StlDocument::Offer::Expiry::Variants)) }
        attr_reader :expiry

        sig do
          params(expiry: Sentdm::StlDocument::Offer::Expiry::Variants).void
        end
        attr_writer :expiry

        # Aliases: Limited-time offer. Group: Commerce and offers. Usage: Map it to the
        # WhatsApp limited-time offer's expiry date and countdown timer; elsewhere write
        # the expiry as a date in the body. Show how long an offer lasts; elsewhere a good
        # candidate to simplify into a date in the body.
        sig do
          params(
            countdown: T::Boolean,
            expiry: Sentdm::StlDocument::Offer::Expiry::Variants
          ).returns(T.attached_class)
        end
        def self.new(
          # Aliases: Countdown timer. Group: Commerce and offers. Usage: Map it to the
          # offer's countdown timer (WhatsApp's has_expiration). Show the time left; false
          # shows no expiry, and an offer without a countdown may leave out expiry.
          countdown: nil,
          # Aliases: Expiry date. Group: Commerce and offers. Usage: Map it to the offer's
          # expiry date. Say when the offer ends. May be a variable ({{name}}) filled with
          # an ISO 8601 date-time per send. Required unless countdown is false.
          expiry: nil
        )
        end

        sig do
          override.returns(
            {
              countdown: T::Boolean,
              expiry: Sentdm::StlDocument::Offer::Expiry::Variants
            }
          )
        end
        def to_hash
        end

        # Aliases: Expiry date. Group: Commerce and offers. Usage: Map it to the offer's
        # expiry date. Say when the offer ends. May be a variable ({{name}}) filled with
        # an ISO 8601 date-time per send. Required unless countdown is false.
        module Expiry
          extend Sentdm::Internal::Type::Union

          Variants = T.type_alias { T.any(T.anything, String) }

          sig do
            override.returns(
              T::Array[Sentdm::StlDocument::Offer::Expiry::Variants]
            )
          end
          def self.variants
          end
        end
      end

      class Template < Sentdm::Internal::Type::BaseModel
        OrHash =
          T.type_alias do
            T.any(Sentdm::StlDocument::Template, Sentdm::Internal::AnyHash)
          end

        # Aliases: Template category. Group: Approved templates and free-form messages.
        # Usage: Map it to the template category for review, and check category-only
        # features against it (a carousel is marketing only; a location header is utility
        # and marketing only). Drop it on free-form channels.
        sig do
          returns(T.nilable(Sentdm::StlDocument::Template::Category::OrSymbol))
        end
        attr_reader :category

        sig do
          params(
            category: Sentdm::StlDocument::Template::Category::OrSymbol
          ).void
        end
        attr_writer :category

        # Aliases: Template name. Group: Approved templates and free-form messages. Usage:
        # Map it to the template name when submitting for approval. Not used on free-form
        # channels; drop it there.
        sig { returns(T.nilable(String)) }
        attr_reader :name

        sig { params(name: String).void }
        attr_writer :name

        # Aliases: Variables. Group: Approved templates and free-form messages. Usage:
        # Read it to find each {{name}} in the text and its example value; send the
        # examples for template review and fill the real values at send time. Keep it on
        # every channel that sends personalized text.
        sig do
          returns(
            T.nilable(T::Hash[Symbol, Sentdm::StlDocument::Template::Variable])
          )
        end
        attr_reader :variables

        sig do
          params(
            variables:
              T::Hash[Symbol, Sentdm::StlDocument::Template::Variable::OrHash]
          ).void
        end
        attr_writer :variables

        # Aliases: Message template, Templates. Group: Approved templates and free-form
        # messages. Usage: Map it to the channel's template object where one exists
        # (WhatsApp; Viber in Russia, Ukraine and Belarus) to submit for approval;
        # free-form channels read only its variables. Leave it out for a free-form
        # message.
        sig do
          params(
            category: Sentdm::StlDocument::Template::Category::OrSymbol,
            name: String,
            variables:
              T::Hash[Symbol, Sentdm::StlDocument::Template::Variable::OrHash]
          ).returns(T.attached_class)
        end
        def self.new(
          # Aliases: Template category. Group: Approved templates and free-form messages.
          # Usage: Map it to the template category for review, and check category-only
          # features against it (a carousel is marketing only; a location header is utility
          # and marketing only). Drop it on free-form channels.
          category: nil,
          # Aliases: Template name. Group: Approved templates and free-form messages. Usage:
          # Map it to the template name when submitting for approval. Not used on free-form
          # channels; drop it there.
          name: nil,
          # Aliases: Variables. Group: Approved templates and free-form messages. Usage:
          # Read it to find each {{name}} in the text and its example value; send the
          # examples for template review and fill the real values at send time. Keep it on
          # every channel that sends personalized text.
          variables: nil
        )
        end

        sig do
          override.returns(
            {
              category: Sentdm::StlDocument::Template::Category::OrSymbol,
              name: String,
              variables:
                T::Hash[Symbol, Sentdm::StlDocument::Template::Variable]
            }
          )
        end
        def to_hash
        end

        # Aliases: Template category. Group: Approved templates and free-form messages.
        # Usage: Map it to the template category for review, and check category-only
        # features against it (a carousel is marketing only; a location header is utility
        # and marketing only). Drop it on free-form channels.
        module Category
          extend Sentdm::Internal::Type::Enum

          TaggedSymbol =
            T.type_alias do
              T.all(Symbol, Sentdm::StlDocument::Template::Category)
            end
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          MARKETING =
            T.let(
              :marketing,
              Sentdm::StlDocument::Template::Category::TaggedSymbol
            )
          UTILITY =
            T.let(
              :utility,
              Sentdm::StlDocument::Template::Category::TaggedSymbol
            )
          AUTHENTICATION =
            T.let(
              :authentication,
              Sentdm::StlDocument::Template::Category::TaggedSymbol
            )

          sig do
            override.returns(
              T::Array[Sentdm::StlDocument::Template::Category::TaggedSymbol]
            )
          end
          def self.values
          end
        end

        class Variable < Sentdm::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Sentdm::StlDocument::Template::Variable,
                Sentdm::Internal::AnyHash
              )
            end

          # Aliases: Sample value. Group: Approved templates and free-form messages. Usage:
          # Send it as the variable's sample for template review, and show it in previews.
          # Not needed on free-form channels.
          sig { returns(String) }
          attr_accessor :example

          # Aliases: Fallback value, Saved value. Group: Approved templates and free-form
          # messages. Usage: Fill the variable with it when a send gives no value, so the
          # variable is optional; a send that gives one overrides it. Leave it out to make
          # every send give a value.
          sig { returns(T.nilable(String)) }
          attr_reader :default

          sig { params(default: String).void }
          attr_writer :default

          # Aliases: Format, Validation, Regex. Group: Approved templates and free-form
          # messages. Usage: Refuse a send whose value for the variable does not match this
          # regular expression, which is not anchored: write ^ and $ to match the whole
          # value. The example and the default must match it. Only for a variable standing
          # for text; a file's address, a coordinate or a date-time has its own format.
          sig { returns(T.nilable(String)) }
          attr_reader :pattern

          sig { params(pattern: String).void }
          attr_writer :pattern

          sig do
            params(example: String, default: String, pattern: String).returns(
              T.attached_class
            )
          end
          def self.new(
            # Aliases: Sample value. Group: Approved templates and free-form messages. Usage:
            # Send it as the variable's sample for template review, and show it in previews.
            # Not needed on free-form channels.
            example:,
            # Aliases: Fallback value, Saved value. Group: Approved templates and free-form
            # messages. Usage: Fill the variable with it when a send gives no value, so the
            # variable is optional; a send that gives one overrides it. Leave it out to make
            # every send give a value.
            default: nil,
            # Aliases: Format, Validation, Regex. Group: Approved templates and free-form
            # messages. Usage: Refuse a send whose value for the variable does not match this
            # regular expression, which is not anchored: write ^ and $ to match the whole
            # value. The example and the default must match it. Only for a variable standing
            # for text; a file's address, a coordinate or a date-time has its own format.
            pattern: nil
          )
          end

          sig do
            override.returns(
              { example: String, default: String, pattern: String }
            )
          end
          def to_hash
          end
        end
      end
    end
  end
end
