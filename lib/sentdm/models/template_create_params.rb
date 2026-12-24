# frozen_string_literal: true

module Sentdm
  module Models
    # @see Sentdm::Resources::Templates#create
    class TemplateCreateParams < Sentdm::Internal::Type::BaseModel
      extend Sentdm::Internal::Type::RequestParameters::Converter
      include Sentdm::Internal::Type::RequestParameters

      # @!attribute auto_create_for_sp
      #   Create this template automatically on every sender profile of the organization,
      #   now and in future (default: false). Accepted only from an organization that has
      #   been enabled for it, and only at creation — it cannot be changed afterwards.
      #
      #   @return [Boolean, nil]
      optional :auto_create_for_sp, Sentdm::Internal::Type::Boolean

      # @!attribute category
      #   Template category: MARKETING, UTILITY, AUTHENTICATION (optional, auto-detected
      #   if not provided) When nonblank, use MARKETING, UTILITY or AUTHENTICATION.
      #
      #   @return [String, nil]
      optional :category, String, nil?: true

      # @!attribute channel_definitions
      #   STL documents of channels that send content of their own instead of definition,
      #   by channel name (for example sms). Only with an STL definition; a null value
      #   gives that channel nothing of its own.
      #
      #   @return [Hash{Symbol=>Object, nil}, nil]
      optional :channel_definitions,
               Sentdm::Internal::Type::HashOf[Sentdm::Internal::Type::Unknown, nil?: true],
               nil?: true

      # @!attribute creation_source
      #   Reserved after trimming, ignoring case: from-org-template,
      #   from-inherited-template, from-agent and from-mcp.
      #
      #   @return [String, nil]
      optional :creation_source, String, nil?: true

      # @!attribute definition
      #   A legacy definition, or an STL document (an object with `stlVersion`, see
      #   stl.schema.json). Legacy definitions are deprecated and stop being accepted on 1
      #   March 2027; write templates as STL (an object with `stlVersion`).
      #
      #   @return [Sentdm::Models::TemplateDefinition, Sentdm::Models::TemplateCreateParams::Definition::StlMessage, nil]
      optional :definition, union: -> { Sentdm::TemplateCreateParams::Definition }

      # @!attribute language
      #   Template language code (e.g., en_US) (optional, auto-detected if not provided)
      #
      #   @return [String, nil]
      optional :language, String, nil?: true

      # @!attribute name
      #   Template display name (optional). When omitted or blank, a name is generated
      #   from the template's content. It can be changed afterwards with PUT
      #   /v3/templates/{id}. Up to 255 characters after trimming.
      #
      #   @return [String, nil]
      optional :name, String, nil?: true

      # @!attribute sandbox
      #   Set to true to simulate this change. Validation can read live data. Rate limits
      #   and replay handling still apply.
      #
      #   @return [Boolean, nil]
      optional :sandbox, Sentdm::Internal::Type::Boolean

      # @!attribute submit_for_review
      #   Whether to submit the template for review after creation (default: false)
      #
      #   @return [Boolean, nil]
      optional :submit_for_review, Sentdm::Internal::Type::Boolean

      # @!attribute idempotency_key
      #
      #   @return [String, nil]
      optional :idempotency_key, String

      # @!attribute x_profile_id
      #
      #   @return [String, nil]
      optional :x_profile_id, String

      # @!method initialize(auto_create_for_sp: nil, category: nil, channel_definitions: nil, creation_source: nil, definition: nil, language: nil, name: nil, sandbox: nil, submit_for_review: nil, idempotency_key: nil, x_profile_id: nil, request_options: {})
      #   Some parameter documentations has been truncated, see
      #   {Sentdm::Models::TemplateCreateParams} for more details.
      #
      #   @param auto_create_for_sp [Boolean] Create this template automatically on every sender profile of the organization,
      #
      #   @param category [String, nil] Template category: MARKETING, UTILITY, AUTHENTICATION (optional, auto-detected i
      #
      #   @param channel_definitions [Hash{Symbol=>Object, nil}, nil] STL documents of channels that send content of their own instead of definition,
      #
      #   @param creation_source [String, nil] Reserved after trimming, ignoring case: from-org-template, from-inherited-templa
      #
      #   @param definition [Sentdm::Models::TemplateDefinition, Sentdm::Models::TemplateCreateParams::Definition::StlMessage] A legacy definition, or an STL document (an object with `stlVersion`, see stl.sc
      #
      #   @param language [String, nil] Template language code (e.g., en_US) (optional, auto-detected if not provided)
      #
      #   @param name [String, nil] Template display name (optional). When omitted or blank, a name is generated fro
      #
      #   @param sandbox [Boolean] Set to true to simulate this change. Validation can read live data. Rate limits
      #
      #   @param submit_for_review [Boolean] Whether to submit the template for review after creation (default: false)
      #
      #   @param idempotency_key [String]
      #
      #   @param x_profile_id [String]
      #
      #   @param request_options [Sentdm::RequestOptions, Hash{Symbol=>Object}]

      # A legacy definition, or an STL document (an object with `stlVersion`, see
      # stl.schema.json). Legacy definitions are deprecated and stop being accepted on 1
      # March 2027; write templates as STL (an object with `stlVersion`).
      module Definition
        extend Sentdm::Internal::Type::Union

        # Complete definition of a message template including header, body, footer, and buttons (the legacy definition).
        # Legacy definitions are deprecated and stop being accepted on 1 March 2027; write templates as STL (an object with `stlVersion`).
        variant -> { Sentdm::TemplateDefinition }

        # One message written in STL. Shared properties work on every channel that has the feature; x_<channel> blocks hold features only one channel has. Channel limits live in the descriptions, not in the shared properties, because they differ per channel. Extension blocks do encode their channel's limits.
        variant -> { Sentdm::TemplateCreateParams::Definition::StlMessage }

        class StlMessage < Sentdm::Internal::Type::BaseModel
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
          #   @return [Symbol, Sentdm::Models::TemplateCreateParams::Definition::StlMessage::StlVersion]
          required :stl_version,
                   enum: -> { Sentdm::TemplateCreateParams::Definition::StlMessage::StlVersion },
                   api_name: :stlVersion

          # @!attribute auth
          #   Aliases: Authentication template. Group: Payments and authentication. Usage: Map
          #   it to the WhatsApp authentication template or an RCS one-time code read by the
          #   SMS Retriever API. Give the recipient a one-time code; where a channel has no
          #   code feature, a good candidate to fall back to a code in the body.
          #
          #   @return [Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Auth, nil]
          optional :auth, -> { Sentdm::TemplateCreateParams::Definition::StlMessage::Auth }

          # @!attribute buttons
          #   Aliases: Buttons, Suggestions, Suggested actions, Keyboards, CTA. Group: Buttons
          #   and suggested replies. Usage: Map each item to the channel's buttons,
          #   suggestions, keyboard or quick replies. Let the recipient reply or act in one
          #   tap; past a channel's limit, drop the last items first. Where a channel lacks a
          #   type, put its link, number or code in the body, or drop it.
          #
          #   @return [Array<Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Button>, nil]
          optional :buttons,
                   -> { Sentdm::Internal::Type::ArrayOf[Sentdm::TemplateCreateParams::Definition::StlMessage::Button] }

          # @!attribute card
          #
          #   @return [Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Card, nil]
          optional :card, -> { Sentdm::TemplateCreateParams::Definition::StlMessage::Card }

          # @!attribute carousel
          #   Aliases: Carousel, Media card carousel, Rich media, Slideshow. Group: Carousel.
          #   Usage: Map it to the WhatsApp media card carousel, the RCS carousel, the Viber
          #   carousel or a Telegram media group or slideshow. Show several cards to swipe
          #   through; where a channel has no carousel, a good candidate to cut to its first
          #   card or to turn into a list.
          #
          #   @return [Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Carousel, nil]
          optional :carousel, -> { Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel }

          # @!attribute contact
          #
          #   @return [Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Contact, nil]
          optional :contact, -> { Sentdm::TemplateCreateParams::Definition::StlMessage::Contact }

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
          #   @return [Symbol, Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Format, nil]
          optional :format_,
                   enum: -> { Sentdm::TemplateCreateParams::Definition::StlMessage::Format },
                   api_name: :format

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
          #   @return [Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Link, nil]
          optional :link, -> { Sentdm::TemplateCreateParams::Definition::StlMessage::Link }

          # @!attribute list
          #   Aliases: List message, List picker. Group: Lists and pickers. Usage: Map it to
          #   the Viber list message or the Apple list picker; the body is the list's prompt.
          #   Let the recipient pick from a menu; elsewhere a good candidate to simplify into
          #   reply buttons or numbered lines in the body.
          #
          #   @return [Sentdm::Models::TemplateCreateParams::Definition::StlMessage::List, nil]
          optional :list, -> { Sentdm::TemplateCreateParams::Definition::StlMessage::List }

          # @!attribute location
          #
          #   @return [Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Location, nil]
          optional :location, -> { Sentdm::TemplateCreateParams::Definition::StlMessage::Location }

          # @!attribute media
          #   Aliases: Media, Attachments, Header media, Media group. Group: Media
          #   attachments. Usage: Map each item to the channel's media field (header media,
          #   attachment, picture, file, or a Telegram media group). Show files with the
          #   message; where a channel takes fewer items, send the rest as messages of their
          #   own or drop them.
          #
          #   @return [Array<Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Media>, nil]
          optional :media,
                   -> { Sentdm::Internal::Type::ArrayOf[Sentdm::TemplateCreateParams::Definition::StlMessage::Media] }

          # @!attribute offer
          #   Aliases: Limited-time offer. Group: Commerce and offers. Usage: Map it to the
          #   WhatsApp limited-time offer's expiry date and countdown timer; elsewhere write
          #   the expiry as a date in the body. Show how long an offer lasts; elsewhere a good
          #   candidate to simplify into a date in the body.
          #
          #   @return [Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Offer, nil]
          optional :offer, -> { Sentdm::TemplateCreateParams::Definition::StlMessage::Offer }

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
          #   @return [Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Template, nil]
          optional :template, -> { Sentdm::TemplateCreateParams::Definition::StlMessage::Template }

          # @!method initialize(body:, stl_version:, auth: nil, buttons: nil, card: nil, carousel: nil, contact: nil, footer: nil, format_: nil, header: nil, link: nil, list: nil, location: nil, media: nil, offer: nil, subject: nil, template: nil)
          #   Some parameter documentations has been truncated, see
          #   {Sentdm::Models::TemplateCreateParams::Definition::StlMessage} for more details.
          #
          #   One message written in STL. Shared properties work on every channel that has the
          #   feature; x\_<channel> blocks hold features only one channel has. Channel limits
          #   live in the descriptions, not in the shared properties, because they differ per
          #   channel. Extension blocks do encode their channel's limits.
          #
          #   @param body [String] Aliases: Body, SMS body, Text, Caption, Content, Description, Prompt, Paragraph.
          #
          #   @param stl_version [Symbol, Sentdm::Models::TemplateCreateParams::Definition::StlMessage::StlVersion] Aliases: none. Group: none (document). Usage: Read it first to choose the parsin
          #
          #   @param auth [Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Auth] Aliases: Authentication template. Group: Payments and authentication. Usage: Map
          #
          #   @param buttons [Array<Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Button>] Aliases: Buttons, Suggestions, Suggested actions, Keyboards, CTA. Group: Buttons
          #
          #   @param card [Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Card]
          #
          #   @param carousel [Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Carousel] Aliases: Carousel, Media card carousel, Rich media, Slideshow. Group: Carousel.
          #
          #   @param contact [Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Contact]
          #
          #   @param footer [String] Aliases: Footer. Group: Footer. Usage: Map it to the WhatsApp footer. Show a sho
          #
          #   @param format_ [Symbol, Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Format] Aliases: Formatting; Markdown (markdown). Group: Text formatting. Usage: Read it
          #
          #   @param header [String] Aliases: Header, Bubble title. Group: Header. Usage: Map it to the WhatsApp text
          #
          #   @param link [Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Link] Aliases: Link preview, Rich link, URL message. Group: Other message types. Usage
          #
          #   @param list [Sentdm::Models::TemplateCreateParams::Definition::StlMessage::List] Aliases: List message, List picker. Group: Lists and pickers. Usage: Map it to t
          #
          #   @param location [Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Location]
          #
          #   @param media [Array<Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Media>] Aliases: Media, Attachments, Header media, Media group. Group: Media attachments
          #
          #   @param offer [Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Offer] Aliases: Limited-time offer. Group: Commerce and offers. Usage: Map it to the Wh
          #
          #   @param subject [String] Aliases: Subject, MMS subject. Group: Header. Usage: Map it to the MMS subject l
          #
          #   @param template [Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Template] Aliases: Message template, Templates. Group: Approved templates and free-form me

          # Aliases: none. Group: none (document). Usage: Read it first to choose the
          # parsing rules for the rest of the message. Never remove it.
          #
          # @see Sentdm::Models::TemplateCreateParams::Definition::StlMessage#stl_version
          module StlVersion
            extend Sentdm::Internal::Type::Enum

            STL_VERSION_1_0 = :"1.0"

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see Sentdm::Models::TemplateCreateParams::Definition::StlMessage#auth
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
            #   @return [Symbol, Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Auth::Method]
            required :method_,
                     enum: -> { Sentdm::TemplateCreateParams::Definition::StlMessage::Auth::Method },
                     api_name: :method

            # @!attribute apps
            #   Aliases: Supported apps, Autofill apps. Group: Payments and authentication.
            #   Usage: Map it to WhatsApp's supported apps for a one-tap button. Needed for
            #   one-tap; other channels ignore it today.
            #
            #   @return [Array<Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Auth::App>, nil]
            optional :apps,
                     -> { Sentdm::Internal::Type::ArrayOf[Sentdm::TemplateCreateParams::Definition::StlMessage::Auth::App] }

            # @!attribute delivery
            #   Aliases: OTP button; Copy code (copyCode); One-tap (oneTap). Group: Payments and
            #   authentication. Usage: Map it to the WhatsApp authentication button type. Let
            #   the recipient copy or autofill the code in one tap; drop it on channels without
            #   code buttons.
            #
            #   @return [Symbol, Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Auth::Delivery, nil]
            optional :delivery, enum: -> { Sentdm::TemplateCreateParams::Definition::StlMessage::Auth::Delivery }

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
            #   {Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Auth} for more
            #   details.
            #
            #   Aliases: Authentication template. Group: Payments and authentication. Usage: Map
            #   it to the WhatsApp authentication template or an RCS one-time code read by the
            #   SMS Retriever API. Give the recipient a one-time code; where a channel has no
            #   code feature, a good candidate to fall back to a code in the body.
            #
            #   @param code [String] Aliases: OTP code. Group: Payments and authentication. Usage: Map it to the one-
            #
            #   @param method_ [Symbol, Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Auth::Method] Aliases: OTP (otp). Group: Payments and authentication. Usage: Read it to choose
            #
            #   @param apps [Array<Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Auth::App>] Aliases: Supported apps, Autofill apps. Group: Payments and authentication. Usag
            #
            #   @param delivery [Symbol, Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Auth::Delivery] Aliases: OTP button; Copy code (copyCode); One-tap (oneTap). Group: Payments and
            #
            #   @param expiry_minutes [Integer] Aliases: Code expiration, Expiry note. Group: Payments and authentication. Usage
            #
            #   @param label [String] Aliases: Button label. Group: Payments and authentication. Usage: Map it to the
            #
            #   @param security_note [Boolean] Aliases: Security recommendation. Group: Payments and authentication. Usage: Map

            # Aliases: OTP (otp). Group: Payments and authentication. Usage: Read it to choose
            # the kind of authentication; STL 1.0 has one-time codes only. Never remove it.
            #
            # @see Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Auth#method_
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
              #   {Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Auth::App} for
              #   more details.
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
            # @see Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Auth#delivery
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
            #   @return [Symbol, Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Button::Type]
            required :type, enum: -> { Sentdm::TemplateCreateParams::Definition::StlMessage::Button::Type }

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
            #   @return [Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Button::Event, nil]
            optional :event, -> { Sentdm::TemplateCreateParams::Definition::StlMessage::Button::Event }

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
            #   @return [Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Button::Location, nil]
            optional :location, -> { Sentdm::TemplateCreateParams::Definition::StlMessage::Button::Location }

            # @!attribute open_
            #   Aliases: Webview (webview). Group: Buttons and suggested replies. Usage: Map it
            #   to the RCS browser or webview choice, or a Telegram Mini App for webview. Open
            #   the page in a browser or inside the chat; where a channel opens a browser only,
            #   a good candidate to remove.
            #
            #   @return [Symbol, Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Button::Open, nil]
            optional :open_,
                     enum: -> { Sentdm::TemplateCreateParams::Definition::StlMessage::Button::Open },
                     api_name: :open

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
            #   @return [Symbol, Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Button::Size, nil]
            optional :size, enum: -> { Sentdm::TemplateCreateParams::Definition::StlMessage::Button::Size }

            # @!attribute url
            #   Aliases: none. Group: Buttons and suggested replies. Usage: Map it to the
            #   address a url button opens (WhatsApp up to 2,000 characters with 1 variable at
            #   the end; Viber 1,000). Open the page; required for url.
            #
            #   @return [Object, nil]
            optional :url, Sentdm::Internal::Type::Unknown

            # @!method initialize(label:, type:, code: nil, event: nil, flow_id: nil, location: nil, open_: nil, payload: nil, phone: nil, size: nil, url: nil)
            #   Some parameter documentations has been truncated, see
            #   {Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Button} for more
            #   details.
            #
            #   @param label [String] Aliases: Button label. Group: Buttons and suggested replies. Usage: Map it to th
            #
            #   @param type [Symbol, Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Button::Type] Aliases: Quick reply, Suggested reply, Callback (reply); URL button, Open URL, M
            #
            #   @param code [String] Aliases: Code. Group: Buttons and suggested replies. Usage: Map it to the code a
            #
            #   @param event [Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Button::Event] Aliases: Calendar event. Group: Buttons and suggested replies. Usage: Map it to
            #
            #   @param flow_id [String] Aliases: Flow ID. Group: Buttons and suggested replies. Usage: Map it to the flo
            #
            #   @param location [Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Button::Location]
            #
            #   @param open_ [Symbol, Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Button::Open] Aliases: Webview (webview). Group: Buttons and suggested replies. Usage: Map it
            #
            #   @param payload [String] Aliases: Postback data, Callback data. Group: Buttons and suggested replies. Usa
            #
            #   @param phone [String] Aliases: Number. Group: Buttons and suggested replies. Usage: Map it to the numb
            #
            #   @param size [Symbol, Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Button::Size] Aliases: Webview mode. Group: Buttons and suggested replies. Usage: Map it to th
            #
            #   @param url [Object] Aliases: none. Group: Buttons and suggested replies. Usage: Map it to the addres

            # Aliases: Quick reply, Suggested reply, Callback (reply); URL button, Open URL,
            # Mini App, Web app (url); Phone number, Dial (call); Copy code, Copy-text, Coupon
            # code (copyCode); Share location, Request location (shareLocation); View location
            # (viewLocation); Create calendar event (calendar); WhatsApp Flow (flow). Group:
            # Buttons and suggested replies. Usage: Read it to pick the channel's button kind.
            # Do the right thing on tap; drop the button where a channel lacks the kind.
            #
            # @see Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Button#type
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

            # @see Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Button#event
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
              #   {Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Button::Event}
              #   for more details.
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

            # @see Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Button#location
            class Location < Sentdm::Internal::Type::BaseModel
              # @!attribute latitude
              #   Aliases: none. Group: Location and contact. Usage: Map it to the location's
              #   latitude. Place the pin; never remove it. May be a variable ({{name}}) filled
              #   with a number per send.
              #
              #   @return [Float, String]
              required :latitude,
                       union: -> { Sentdm::TemplateCreateParams::Definition::StlMessage::Button::Location::Latitude }

              # @!attribute longitude
              #   Aliases: none. Group: Location and contact. Usage: Map it to the location's
              #   longitude. Place the pin; never remove it. May be a variable ({{name}}) filled
              #   with a number per send.
              #
              #   @return [Float, String]
              required :longitude,
                       union: -> { Sentdm::TemplateCreateParams::Definition::StlMessage::Button::Location::Longitude }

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
              #   {Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Button::Location}
              #   for more details.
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
              # @see Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Button::Location#latitude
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
              # @see Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Button::Location#longitude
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
            # @see Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Button#open_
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
            # @see Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Button#size
            module Size
              extend Sentdm::Internal::Type::Enum

              FULL = :full
              HALF = :half
              TALL = :tall

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # @see Sentdm::Models::TemplateCreateParams::Definition::StlMessage#card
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
            #   @return [Array<Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Card::Button>, nil]
            optional :buttons,
                     -> { Sentdm::Internal::Type::ArrayOf[Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button] }

            # @!attribute layout
            #   Aliases: Card layout. Group: Rich card. Usage: Map it to the RCS standalone
            #   card's orientation and media height. Arrange the card; drop it on every other
            #   channel.
            #
            #   @return [Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Card::Layout, nil]
            optional :layout, -> { Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Layout }

            # @!attribute media
            #
            #   @return [Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Card::Media, nil]
            optional :media, -> { Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Media }

            # @!attribute title
            #   Aliases: Title, Card title. Group: Rich card. Usage: Map it to the card title
            #   (RCS 200 characters; Viber 38). Name the card; a good candidate to fold into the
            #   card text where a channel has no card title (WhatsApp).
            #
            #   @return [String, nil]
            optional :title, String

            # @!method initialize(body: nil, buttons: nil, layout: nil, media: nil, title: nil)
            #   Some parameter documentations has been truncated, see
            #   {Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Card} for more
            #   details.
            #
            #   @param body [String] Aliases: Card body. Group: Rich card. Usage: Map it to the card text (RCS descri
            #
            #   @param buttons [Array<Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Card::Button>] Aliases: Card buttons, Card suggestions. Group: Rich card. Usage: Map each item
            #
            #   @param layout [Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Card::Layout] Aliases: Card layout. Group: Rich card. Usage: Map it to the RCS standalone card
            #
            #   @param media [Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Card::Media]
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
              #   @return [Symbol, Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Card::Button::Type]
              required :type, enum: -> { Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button::Type }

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
              #   @return [Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Card::Button::Event, nil]
              optional :event, -> { Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button::Event }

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
              #   @return [Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Card::Button::Location, nil]
              optional :location, -> { Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button::Location }

              # @!attribute open_
              #   Aliases: Webview (webview). Group: Buttons and suggested replies. Usage: Map it
              #   to the RCS browser or webview choice, or a Telegram Mini App for webview. Open
              #   the page in a browser or inside the chat; where a channel opens a browser only,
              #   a good candidate to remove.
              #
              #   @return [Symbol, Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Card::Button::Open, nil]
              optional :open_,
                       enum: -> { Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button::Open },
                       api_name: :open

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
              #   @return [Symbol, Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Card::Button::Size, nil]
              optional :size, enum: -> { Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button::Size }

              # @!attribute url
              #   Aliases: none. Group: Buttons and suggested replies. Usage: Map it to the
              #   address a url button opens (WhatsApp up to 2,000 characters with 1 variable at
              #   the end; Viber 1,000). Open the page; required for url.
              #
              #   @return [Object, nil]
              optional :url, Sentdm::Internal::Type::Unknown

              # @!method initialize(label:, type:, code: nil, event: nil, flow_id: nil, location: nil, open_: nil, payload: nil, phone: nil, size: nil, url: nil)
              #   Some parameter documentations has been truncated, see
              #   {Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Card::Button} for
              #   more details.
              #
              #   @param label [String] Aliases: Button label. Group: Buttons and suggested replies. Usage: Map it to th
              #
              #   @param type [Symbol, Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Card::Button::Type] Aliases: Quick reply, Suggested reply, Callback (reply); URL button, Open URL, M
              #
              #   @param code [String] Aliases: Code. Group: Buttons and suggested replies. Usage: Map it to the code a
              #
              #   @param event [Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Card::Button::Event] Aliases: Calendar event. Group: Buttons and suggested replies. Usage: Map it to
              #
              #   @param flow_id [String] Aliases: Flow ID. Group: Buttons and suggested replies. Usage: Map it to the flo
              #
              #   @param location [Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Card::Button::Location]
              #
              #   @param open_ [Symbol, Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Card::Button::Open] Aliases: Webview (webview). Group: Buttons and suggested replies. Usage: Map it
              #
              #   @param payload [String] Aliases: Postback data, Callback data. Group: Buttons and suggested replies. Usa
              #
              #   @param phone [String] Aliases: Number. Group: Buttons and suggested replies. Usage: Map it to the numb
              #
              #   @param size [Symbol, Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Card::Button::Size] Aliases: Webview mode. Group: Buttons and suggested replies. Usage: Map it to th
              #
              #   @param url [Object] Aliases: none. Group: Buttons and suggested replies. Usage: Map it to the addres

              # Aliases: Quick reply, Suggested reply, Callback (reply); URL button, Open URL,
              # Mini App, Web app (url); Phone number, Dial (call); Copy code, Copy-text, Coupon
              # code (copyCode); Share location, Request location (shareLocation); View location
              # (viewLocation); Create calendar event (calendar); WhatsApp Flow (flow). Group:
              # Buttons and suggested replies. Usage: Read it to pick the channel's button kind.
              # Do the right thing on tap; drop the button where a channel lacks the kind.
              #
              # @see Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Card::Button#type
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

              # @see Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Card::Button#event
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
                #   {Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Card::Button::Event}
                #   for more details.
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

              # @see Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Card::Button#location
              class Location < Sentdm::Internal::Type::BaseModel
                # @!attribute latitude
                #   Aliases: none. Group: Location and contact. Usage: Map it to the location's
                #   latitude. Place the pin; never remove it. May be a variable ({{name}}) filled
                #   with a number per send.
                #
                #   @return [Float, String]
                required :latitude,
                         union: -> { Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button::Location::Latitude }

                # @!attribute longitude
                #   Aliases: none. Group: Location and contact. Usage: Map it to the location's
                #   longitude. Place the pin; never remove it. May be a variable ({{name}}) filled
                #   with a number per send.
                #
                #   @return [Float, String]
                required :longitude,
                         union: -> { Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button::Location::Longitude }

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
                #   {Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Card::Button::Location}
                #   for more details.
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
                # @see Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Card::Button::Location#latitude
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
                # @see Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Card::Button::Location#longitude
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
              # @see Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Card::Button#open_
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
              # @see Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Card::Button#size
              module Size
                extend Sentdm::Internal::Type::Enum

                FULL = :full
                HALF = :half
                TALL = :tall

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            # @see Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Card#layout
            class Layout < Sentdm::Internal::Type::BaseModel
              # @!attribute media_height
              #   Aliases: Media height. Group: Rich card. Usage: Map it to the RCS media height
              #   (short 112, medium 168, tall 264 DP). Size the card's media; drop it elsewhere.
              #
              #   @return [Symbol, Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Card::Layout::MediaHeight, nil]
              optional :media_height,
                       enum: -> {
                         Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Layout::MediaHeight
                       },
                       api_name: :mediaHeight

              # @!attribute orientation
              #   Aliases: Card orientation. Group: Rich card. Usage: Map it to the RCS card
              #   orientation. Put the media above or beside the text; drop it elsewhere.
              #
              #   @return [Symbol, Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Card::Layout::Orientation, nil]
              optional :orientation,
                       enum: -> { Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Layout::Orientation }

              # @!method initialize(media_height: nil, orientation: nil)
              #   Some parameter documentations has been truncated, see
              #   {Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Card::Layout} for
              #   more details.
              #
              #   Aliases: Card layout. Group: Rich card. Usage: Map it to the RCS standalone
              #   card's orientation and media height. Arrange the card; drop it on every other
              #   channel.
              #
              #   @param media_height [Symbol, Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Card::Layout::MediaHeight] Aliases: Media height. Group: Rich card. Usage: Map it to the RCS media height (
              #
              #   @param orientation [Symbol, Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Card::Layout::Orientation] Aliases: Card orientation. Group: Rich card. Usage: Map it to the RCS card orien

              # Aliases: Media height. Group: Rich card. Usage: Map it to the RCS media height
              # (short 112, medium 168, tall 264 DP). Size the card's media; drop it elsewhere.
              #
              # @see Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Card::Layout#media_height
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
              # @see Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Card::Layout#orientation
              module Orientation
                extend Sentdm::Internal::Type::Enum

                VERTICAL = :vertical
                HORIZONTAL = :horizontal

                # @!method self.values
                #   @return [Array<Symbol>]
              end
            end

            # @see Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Card#media
            class Media < Sentdm::Internal::Type::BaseModel
              # @!attribute type
              #   Aliases: Picture, Photos (image); File (document); GIF (animation); Voice note
              #   (voice). Group: Media attachments. Usage: Read it to pick the channel's media
              #   kind. Show the file the right way; where a channel lacks the kind, fall back
              #   (voice and videoNote to audio and video, livePhoto to image, animation to video)
              #   or drop the item.
              #
              #   @return [Symbol, Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Card::Media::Type]
              required :type, enum: -> { Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Media::Type }

              # @!attribute url
              #   Aliases: Media URL. Group: Media attachments. Usage: Read it to fetch or upload
              #   the file for the channel. Point to the file; never remove it. May be a variable
              #   alone ({{name}}) or contain variables, filled per send, so an approved template
              #   can send a different file each time.
              #
              #   @return [Object, String]
              required :url, union: -> { Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Media::URL }

              # @!attribute thumbnail
              #   Aliases: Thumbnail. Group: Media attachments. Usage: Map it to the RCS thumbnail
              #   or the Viber video thumbnail. Show a preview while the file loads; drop it where
              #   a channel makes its own.
              #
              #   @return [String, nil]
              optional :thumbnail, String

              # @!method initialize(type:, url:, thumbnail: nil)
              #   Some parameter documentations has been truncated, see
              #   {Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Card::Media} for
              #   more details.
              #
              #   @param type [Symbol, Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Card::Media::Type] Aliases: Picture, Photos (image); File (document); GIF (animation); Voice note (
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
              # @see Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Card::Media#type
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
              # @see Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Card::Media#url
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

          # @see Sentdm::Models::TemplateCreateParams::Definition::StlMessage#carousel
          class Carousel < Sentdm::Internal::Type::BaseModel
            # @!attribute cards
            #   Aliases: Cards. Group: Carousel. Usage: Map each item to one carousel card, in
            #   order. Show one swipeable card per item; past a channel's count (Viber 2–5),
            #   drop the last cards.
            #
            #   @return [Array<Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Carousel::Card>]
            required :cards,
                     -> { Sentdm::Internal::Type::ArrayOf[Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card] }

            # @!attribute width
            #   Aliases: Card width. Group: Carousel. Usage: Map it to the RCS carousel card
            #   width (small 180 DP, medium 296 DP). Size the cards; drop it on every other
            #   channel.
            #
            #   @return [Symbol, Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Carousel::Width, nil]
            optional :width, enum: -> { Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Width }

            # @!method initialize(cards:, width: nil)
            #   Some parameter documentations has been truncated, see
            #   {Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Carousel} for
            #   more details.
            #
            #   Aliases: Carousel, Media card carousel, Rich media, Slideshow. Group: Carousel.
            #   Usage: Map it to the WhatsApp media card carousel, the RCS carousel, the Viber
            #   carousel or a Telegram media group or slideshow. Show several cards to swipe
            #   through; where a channel has no carousel, a good candidate to cut to its first
            #   card or to turn into a list.
            #
            #   @param cards [Array<Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Carousel::Card>] Aliases: Cards. Group: Carousel. Usage: Map each item to one carousel card, in o
            #
            #   @param width [Symbol, Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Carousel::Width] Aliases: Card width. Group: Carousel. Usage: Map it to the RCS carousel card wid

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
              #   @return [Array<Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button>, nil]
              optional :buttons,
                       -> { Sentdm::Internal::Type::ArrayOf[Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button] }

              # @!attribute media
              #
              #   @return [Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Media, nil]
              optional :media, -> { Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Media }

              # @!attribute title
              #   Aliases: Title, Card title. Group: Rich card. Usage: Map it to the card title
              #   (RCS 200 characters; Viber 38). Name the card; a good candidate to fold into the
              #   card text where a channel has no card title (WhatsApp).
              #
              #   @return [String, nil]
              optional :title, String

              # @!method initialize(body: nil, buttons: nil, media: nil, title: nil)
              #   Some parameter documentations has been truncated, see
              #   {Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Carousel::Card}
              #   for more details.
              #
              #   @param body [String] Aliases: Card body. Group: Rich card. Usage: Map it to the card text (RCS descri
              #
              #   @param buttons [Array<Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button>] Aliases: Card buttons, Card suggestions. Group: Rich card. Usage: Map each item
              #
              #   @param media [Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Media]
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
                #   @return [Symbol, Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Type]
                required :type,
                         enum: -> { Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Type }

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
                #   @return [Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Event, nil]
                optional :event,
                         -> { Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Event }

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
                #   @return [Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Location, nil]
                optional :location,
                         -> { Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Location }

                # @!attribute open_
                #   Aliases: Webview (webview). Group: Buttons and suggested replies. Usage: Map it
                #   to the RCS browser or webview choice, or a Telegram Mini App for webview. Open
                #   the page in a browser or inside the chat; where a channel opens a browser only,
                #   a good candidate to remove.
                #
                #   @return [Symbol, Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Open, nil]
                optional :open_,
                         enum: -> {
                           Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Open
                         },
                         api_name: :open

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
                #   @return [Symbol, Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Size, nil]
                optional :size,
                         enum: -> { Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Size }

                # @!attribute url
                #   Aliases: none. Group: Buttons and suggested replies. Usage: Map it to the
                #   address a url button opens (WhatsApp up to 2,000 characters with 1 variable at
                #   the end; Viber 1,000). Open the page; required for url.
                #
                #   @return [Object, nil]
                optional :url, Sentdm::Internal::Type::Unknown

                # @!method initialize(label:, type:, code: nil, event: nil, flow_id: nil, location: nil, open_: nil, payload: nil, phone: nil, size: nil, url: nil)
                #   Some parameter documentations has been truncated, see
                #   {Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button}
                #   for more details.
                #
                #   @param label [String] Aliases: Button label. Group: Buttons and suggested replies. Usage: Map it to th
                #
                #   @param type [Symbol, Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Type] Aliases: Quick reply, Suggested reply, Callback (reply); URL button, Open URL, M
                #
                #   @param code [String] Aliases: Code. Group: Buttons and suggested replies. Usage: Map it to the code a
                #
                #   @param event [Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Event] Aliases: Calendar event. Group: Buttons and suggested replies. Usage: Map it to
                #
                #   @param flow_id [String] Aliases: Flow ID. Group: Buttons and suggested replies. Usage: Map it to the flo
                #
                #   @param location [Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Location]
                #
                #   @param open_ [Symbol, Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Open] Aliases: Webview (webview). Group: Buttons and suggested replies. Usage: Map it
                #
                #   @param payload [String] Aliases: Postback data, Callback data. Group: Buttons and suggested replies. Usa
                #
                #   @param phone [String] Aliases: Number. Group: Buttons and suggested replies. Usage: Map it to the numb
                #
                #   @param size [Symbol, Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Size] Aliases: Webview mode. Group: Buttons and suggested replies. Usage: Map it to th
                #
                #   @param url [Object] Aliases: none. Group: Buttons and suggested replies. Usage: Map it to the addres

                # Aliases: Quick reply, Suggested reply, Callback (reply); URL button, Open URL,
                # Mini App, Web app (url); Phone number, Dial (call); Copy code, Copy-text, Coupon
                # code (copyCode); Share location, Request location (shareLocation); View location
                # (viewLocation); Create calendar event (calendar); WhatsApp Flow (flow). Group:
                # Buttons and suggested replies. Usage: Read it to pick the channel's button kind.
                # Do the right thing on tap; drop the button where a channel lacks the kind.
                #
                # @see Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button#type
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

                # @see Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button#event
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
                  #   {Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Event}
                  #   for more details.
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

                # @see Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button#location
                class Location < Sentdm::Internal::Type::BaseModel
                  # @!attribute latitude
                  #   Aliases: none. Group: Location and contact. Usage: Map it to the location's
                  #   latitude. Place the pin; never remove it. May be a variable ({{name}}) filled
                  #   with a number per send.
                  #
                  #   @return [Float, String]
                  required :latitude,
                           union: -> { Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Location::Latitude }

                  # @!attribute longitude
                  #   Aliases: none. Group: Location and contact. Usage: Map it to the location's
                  #   longitude. Place the pin; never remove it. May be a variable ({{name}}) filled
                  #   with a number per send.
                  #
                  #   @return [Float, String]
                  required :longitude,
                           union: -> { Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Location::Longitude }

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
                  #   {Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Location}
                  #   for more details.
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
                  # @see Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Location#latitude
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
                  # @see Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Location#longitude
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
                # @see Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button#open_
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
                # @see Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button#size
                module Size
                  extend Sentdm::Internal::Type::Enum

                  FULL = :full
                  HALF = :half
                  TALL = :tall

                  # @!method self.values
                  #   @return [Array<Symbol>]
                end
              end

              # @see Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Carousel::Card#media
              class Media < Sentdm::Internal::Type::BaseModel
                # @!attribute type
                #   Aliases: Picture, Photos (image); File (document); GIF (animation); Voice note
                #   (voice). Group: Media attachments. Usage: Read it to pick the channel's media
                #   kind. Show the file the right way; where a channel lacks the kind, fall back
                #   (voice and videoNote to audio and video, livePhoto to image, animation to video)
                #   or drop the item.
                #
                #   @return [Symbol, Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Media::Type]
                required :type,
                         enum: -> { Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Media::Type }

                # @!attribute url
                #   Aliases: Media URL. Group: Media attachments. Usage: Read it to fetch or upload
                #   the file for the channel. Point to the file; never remove it. May be a variable
                #   alone ({{name}}) or contain variables, filled per send, so an approved template
                #   can send a different file each time.
                #
                #   @return [Object, String]
                required :url,
                         union: -> { Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Media::URL }

                # @!attribute thumbnail
                #   Aliases: Thumbnail. Group: Media attachments. Usage: Map it to the RCS thumbnail
                #   or the Viber video thumbnail. Show a preview while the file loads; drop it where
                #   a channel makes its own.
                #
                #   @return [String, nil]
                optional :thumbnail, String

                # @!method initialize(type:, url:, thumbnail: nil)
                #   Some parameter documentations has been truncated, see
                #   {Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Media}
                #   for more details.
                #
                #   @param type [Symbol, Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Media::Type] Aliases: Picture, Photos (image); File (document); GIF (animation); Voice note (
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
                # @see Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Media#type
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
                # @see Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Media#url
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
            # @see Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Carousel#width
            module Width
              extend Sentdm::Internal::Type::Enum

              SMALL = :small
              MEDIUM = :medium

              # @!method self.values
              #   @return [Array<Symbol>]
            end
          end

          # @see Sentdm::Models::TemplateCreateParams::Definition::StlMessage#contact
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
            #   {Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Contact} for more
            #   details.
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
          # @see Sentdm::Models::TemplateCreateParams::Definition::StlMessage#format_
          module Format
            extend Sentdm::Internal::Type::Enum

            PLAIN = :plain
            MARKDOWN = :markdown

            # @!method self.values
            #   @return [Array<Symbol>]
          end

          # @see Sentdm::Models::TemplateCreateParams::Definition::StlMessage#link
          class Link < Sentdm::Internal::Type::BaseModel
            # @!attribute url
            #   Aliases: none. Group: Other message types. Usage: Map it to the previewed page's
            #   address. Open the page; never remove it.
            #
            #   @return [String]
            required :url, String

            # @!method initialize(url:)
            #   Some parameter documentations has been truncated, see
            #   {Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Link} for more
            #   details.
            #
            #   Aliases: Link preview, Rich link, URL message. Group: Other message types.
            #   Usage: Map it to an RCS link preview, an Apple rich link or a Viber URL message.
            #   Show a web page as a tappable preview; elsewhere a good candidate to simplify
            #   into the URL in the body.
            #
            #   @param url [String] Aliases: none. Group: Other message types. Usage: Map it to the previewed page's
          end

          # @see Sentdm::Models::TemplateCreateParams::Definition::StlMessage#list
          class List < Sentdm::Internal::Type::BaseModel
            # @!attribute sections
            #   Aliases: Sections. Group: Lists and pickers. Usage: Map each item to an Apple
            #   list picker section; Viber takes one section. Group the options; merge them into
            #   one section where a channel has no sections.
            #
            #   @return [Array<Sentdm::Models::TemplateCreateParams::Definition::StlMessage::List::Section>]
            required :sections,
                     -> { Sentdm::Internal::Type::ArrayOf[Sentdm::TemplateCreateParams::Definition::StlMessage::List::Section] }

            # @!method initialize(sections:)
            #   Some parameter documentations has been truncated, see
            #   {Sentdm::Models::TemplateCreateParams::Definition::StlMessage::List} for more
            #   details.
            #
            #   Aliases: List message, List picker. Group: Lists and pickers. Usage: Map it to
            #   the Viber list message or the Apple list picker; the body is the list's prompt.
            #   Let the recipient pick from a menu; elsewhere a good candidate to simplify into
            #   reply buttons or numbered lines in the body.
            #
            #   @param sections [Array<Sentdm::Models::TemplateCreateParams::Definition::StlMessage::List::Section>] Aliases: Sections. Group: Lists and pickers. Usage: Map each item to an Apple li

            class Section < Sentdm::Internal::Type::BaseModel
              # @!attribute items
              #   Aliases: Selectable replies, Items. Group: Lists and pickers. Usage: Map each
              #   item to one list option. Show the options to pick from; past a channel's count
              #   (Viber 2–5), drop the last items.
              #
              #   @return [Array<Sentdm::Models::TemplateCreateParams::Definition::StlMessage::List::Section::Item>]
              required :items,
                       -> { Sentdm::Internal::Type::ArrayOf[Sentdm::TemplateCreateParams::Definition::StlMessage::List::Section::Item] }

              # @!attribute multiple
              #   Aliases: Multi-select. Group: Lists and pickers. Usage: Map it to the Apple
              #   per-section multi-select flag. Let the recipient pick more than one option;
              #   where a channel allows one pick only, a good candidate to remove.
              #
              #   @return [Boolean, nil]
              optional :multiple, Sentdm::Internal::Type::Boolean

              # @!attribute title
              #   Aliases: Section title. Group: Lists and pickers. Usage: Map it to the Apple
              #   list picker section title. Name a group of options; drop it where a channel has
              #   no sections.
              #
              #   @return [String, nil]
              optional :title, String

              # @!method initialize(items:, multiple: nil, title: nil)
              #   Some parameter documentations has been truncated, see
              #   {Sentdm::Models::TemplateCreateParams::Definition::StlMessage::List::Section}
              #   for more details.
              #
              #   @param items [Array<Sentdm::Models::TemplateCreateParams::Definition::StlMessage::List::Section::Item>] Aliases: Selectable replies, Items. Group: Lists and pickers. Usage: Map each it
              #
              #   @param multiple [Boolean] Aliases: Multi-select. Group: Lists and pickers. Usage: Map it to the Apple per-
              #
              #   @param title [String] Aliases: Section title. Group: Lists and pickers. Usage: Map it to the Apple lis

              class Item < Sentdm::Internal::Type::BaseModel
                # @!attribute id
                #   Aliases: none. Group: Lists and pickers. Usage: Send it back as the answer when
                #   the option is picked. Keep it on every channel that has lists.
                #
                #   @return [String]
                required :id, String

                # @!attribute title
                #   Aliases: Item title. Group: Lists and pickers. Usage: Map it to the option's
                #   text. Name the option; never remove it.
                #
                #   @return [String]
                required :title, String

                # @!attribute image
                #   Aliases: Item image. Group: Lists and pickers. Usage: Map it to the Apple list
                #   picker item image (60×60 pt, 180 px @3x). Show a picture beside the option; drop
                #   it on Viber.
                #
                #   @return [String, nil]
                optional :image, String

                # @!attribute subtitle
                #   Aliases: Item subtitle. Group: Lists and pickers. Usage: Map it to the WhatsApp
                #   list row description (72 characters) or the Apple list picker item subtitle. Add
                #   a second line to the option; drop it on Viber.
                #
                #   @return [String, nil]
                optional :subtitle, String

                # @!method initialize(id:, title:, image: nil, subtitle: nil)
                #   Some parameter documentations has been truncated, see
                #   {Sentdm::Models::TemplateCreateParams::Definition::StlMessage::List::Section::Item}
                #   for more details.
                #
                #   @param id [String] Aliases: none. Group: Lists and pickers. Usage: Send it back as the answer when
                #
                #   @param title [String] Aliases: Item title. Group: Lists and pickers. Usage: Map it to the option's tex
                #
                #   @param image [String] Aliases: Item image. Group: Lists and pickers. Usage: Map it to the Apple list p
                #
                #   @param subtitle [String] Aliases: Item subtitle. Group: Lists and pickers. Usage: Map it to the WhatsApp
              end
            end
          end

          # @see Sentdm::Models::TemplateCreateParams::Definition::StlMessage#location
          class Location < Sentdm::Internal::Type::BaseModel
            # @!attribute latitude
            #   Aliases: none. Group: Location and contact. Usage: Map it to the location's
            #   latitude. Place the pin; never remove it. May be a variable ({{name}}) filled
            #   with a number per send.
            #
            #   @return [Float, String]
            required :latitude, union: -> { Sentdm::TemplateCreateParams::Definition::StlMessage::Location::Latitude }

            # @!attribute longitude
            #   Aliases: none. Group: Location and contact. Usage: Map it to the location's
            #   longitude. Place the pin; never remove it. May be a variable ({{name}}) filled
            #   with a number per send.
            #
            #   @return [Float, String]
            required :longitude,
                     union: -> { Sentdm::TemplateCreateParams::Definition::StlMessage::Location::Longitude }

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
            #   {Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Location} for
            #   more details.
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
            # @see Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Location#latitude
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
            # @see Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Location#longitude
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
            #   @return [Symbol, Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Media::Type]
            required :type, enum: -> { Sentdm::TemplateCreateParams::Definition::StlMessage::Media::Type }

            # @!attribute url
            #   Aliases: Media URL. Group: Media attachments. Usage: Read it to fetch or upload
            #   the file for the channel. Point to the file; never remove it. May be a variable
            #   alone ({{name}}) or contain variables, filled per send, so an approved template
            #   can send a different file each time.
            #
            #   @return [Object, String]
            required :url, union: -> { Sentdm::TemplateCreateParams::Definition::StlMessage::Media::URL }

            # @!attribute thumbnail
            #   Aliases: Thumbnail. Group: Media attachments. Usage: Map it to the RCS thumbnail
            #   or the Viber video thumbnail. Show a preview while the file loads; drop it where
            #   a channel makes its own.
            #
            #   @return [String, nil]
            optional :thumbnail, String

            # @!method initialize(type:, url:, thumbnail: nil)
            #   Some parameter documentations has been truncated, see
            #   {Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Media} for more
            #   details.
            #
            #   @param type [Symbol, Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Media::Type] Aliases: Picture, Photos (image); File (document); GIF (animation); Voice note (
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
            # @see Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Media#type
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
            # @see Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Media#url
            module URL
              extend Sentdm::Internal::Type::Union

              variant Sentdm::Internal::Type::Unknown

              # A variable standing for a whole value, filled per send: the same names as template.variables.
              variant String

              # @!method self.variants
              #   @return [Array(Object, String)]
            end
          end

          # @see Sentdm::Models::TemplateCreateParams::Definition::StlMessage#offer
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
            optional :expiry, union: -> { Sentdm::TemplateCreateParams::Definition::StlMessage::Offer::Expiry }

            # @!method initialize(countdown: nil, expiry: nil)
            #   Some parameter documentations has been truncated, see
            #   {Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Offer} for more
            #   details.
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
            # @see Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Offer#expiry
            module Expiry
              extend Sentdm::Internal::Type::Union

              variant Sentdm::Internal::Type::Unknown

              # A variable standing for a whole value, filled per send: the same names as template.variables.
              variant String

              # @!method self.variants
              #   @return [Array(Object, String)]
            end
          end

          # @see Sentdm::Models::TemplateCreateParams::Definition::StlMessage#template
          class Template < Sentdm::Internal::Type::BaseModel
            # @!attribute category
            #   Aliases: Template category. Group: Approved templates and free-form messages.
            #   Usage: Map it to the template category for review, and check category-only
            #   features against it (a carousel is marketing only; a location header is utility
            #   and marketing only). Drop it on free-form channels.
            #
            #   @return [Symbol, Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Template::Category, nil]
            optional :category, enum: -> { Sentdm::TemplateCreateParams::Definition::StlMessage::Template::Category }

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
            #   @return [Hash{Symbol=>Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Template::Variable}, nil]
            optional :variables,
                     -> { Sentdm::Internal::Type::HashOf[Sentdm::TemplateCreateParams::Definition::StlMessage::Template::Variable] }

            # @!method initialize(category: nil, name: nil, variables: nil)
            #   Some parameter documentations has been truncated, see
            #   {Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Template} for
            #   more details.
            #
            #   Aliases: Message template, Templates. Group: Approved templates and free-form
            #   messages. Usage: Map it to the channel's template object where one exists
            #   (WhatsApp; Viber in Russia, Ukraine and Belarus) to submit for approval;
            #   free-form channels read only its variables. Leave it out for a free-form
            #   message.
            #
            #   @param category [Symbol, Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Template::Category] Aliases: Template category. Group: Approved templates and free-form messages. Us
            #
            #   @param name [String] Aliases: Template name. Group: Approved templates and free-form messages. Usage:
            #
            #   @param variables [Hash{Symbol=>Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Template::Variable}] Aliases: Variables. Group: Approved templates and free-form messages. Usage: Rea

            # Aliases: Template category. Group: Approved templates and free-form messages.
            # Usage: Map it to the template category for review, and check category-only
            # features against it (a carousel is marketing only; a location header is utility
            # and marketing only). Drop it on free-form channels.
            #
            # @see Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Template#category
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
              #   {Sentdm::Models::TemplateCreateParams::Definition::StlMessage::Template::Variable}
              #   for more details.
              #
              #   @param example [String] Aliases: Sample value. Group: Approved templates and free-form messages. Usage:
              #
              #   @param default [String] Aliases: Fallback value, Saved value. Group: Approved templates and free-form me
              #
              #   @param pattern [String] Aliases: Format, Validation, Regex. Group: Approved templates and free-form mess
            end
          end
        end

        # @!method self.variants
        #   @return [Array(Sentdm::Models::TemplateDefinition, Sentdm::Models::TemplateCreateParams::Definition::StlMessage)]
      end
    end
  end
end
