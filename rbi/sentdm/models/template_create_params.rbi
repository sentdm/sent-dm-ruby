# typed: strong

module Sentdm
  module Models
    class TemplateCreateParams < Sentdm::Internal::Type::BaseModel
      extend Sentdm::Internal::Type::RequestParameters::Converter
      include Sentdm::Internal::Type::RequestParameters

      OrHash =
        T.type_alias do
          T.any(Sentdm::TemplateCreateParams, Sentdm::Internal::AnyHash)
        end

      # Create this template automatically on every sender profile of the organization,
      # now and in future (default: false). Accepted only from an organization that has
      # been enabled for it, and only at creation — it cannot be changed afterwards.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :auto_create_for_sp

      sig { params(auto_create_for_sp: T::Boolean).void }
      attr_writer :auto_create_for_sp

      # Template category: MARKETING, UTILITY, AUTHENTICATION (optional, auto-detected
      # if not provided) When nonblank, use MARKETING, UTILITY or AUTHENTICATION.
      sig { returns(T.nilable(String)) }
      attr_accessor :category

      # STL documents of channels that send content of their own instead of definition,
      # by channel name (for example sms). Only with an STL definition; a null value
      # gives that channel nothing of its own.
      sig { returns(T.nilable(T::Hash[Symbol, T.nilable(T.anything)])) }
      attr_accessor :channel_definitions

      # Reserved after trimming, ignoring case: from-org-template,
      # from-inherited-template, from-agent and from-mcp.
      sig { returns(T.nilable(String)) }
      attr_accessor :creation_source

      # A legacy definition, or an STL document (an object with `stlVersion`, see
      # stl.schema.json). Legacy definitions are deprecated and stop being accepted on 1
      # March 2027; write templates as STL (an object with `stlVersion`).
      sig do
        returns(
          T.nilable(
            T.any(
              Sentdm::TemplateDefinition,
              Sentdm::TemplateCreateParams::Definition::StlMessage
            )
          )
        )
      end
      attr_reader :definition

      sig do
        params(
          definition:
            T.any(
              Sentdm::TemplateDefinition::OrHash,
              Sentdm::TemplateCreateParams::Definition::StlMessage::OrHash
            )
        ).void
      end
      attr_writer :definition

      # Template language code (e.g., en_US) (optional, auto-detected if not provided)
      sig { returns(T.nilable(String)) }
      attr_accessor :language

      # Template display name (optional). When omitted or blank, a name is generated
      # from the template's content. It can be changed afterwards with PUT
      # /v3/templates/{id}. Up to 255 characters after trimming.
      sig { returns(T.nilable(String)) }
      attr_accessor :name

      # Set to true to simulate this change. Validation can read live data. Rate limits
      # and replay handling still apply.
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :sandbox

      sig { params(sandbox: T::Boolean).void }
      attr_writer :sandbox

      # Whether to submit the template for review after creation (default: false)
      sig { returns(T.nilable(T::Boolean)) }
      attr_reader :submit_for_review

      sig { params(submit_for_review: T::Boolean).void }
      attr_writer :submit_for_review

      sig { returns(T.nilable(String)) }
      attr_reader :idempotency_key

      sig { params(idempotency_key: String).void }
      attr_writer :idempotency_key

      sig { returns(T.nilable(String)) }
      attr_reader :x_profile_id

      sig { params(x_profile_id: String).void }
      attr_writer :x_profile_id

      sig do
        params(
          auto_create_for_sp: T::Boolean,
          category: T.nilable(String),
          channel_definitions:
            T.nilable(T::Hash[Symbol, T.nilable(T.anything)]),
          creation_source: T.nilable(String),
          definition:
            T.any(
              Sentdm::TemplateDefinition::OrHash,
              Sentdm::TemplateCreateParams::Definition::StlMessage::OrHash
            ),
          language: T.nilable(String),
          name: T.nilable(String),
          sandbox: T::Boolean,
          submit_for_review: T::Boolean,
          idempotency_key: String,
          x_profile_id: String,
          request_options: Sentdm::RequestOptions::OrHash
        ).returns(T.attached_class)
      end
      def self.new(
        # Create this template automatically on every sender profile of the organization,
        # now and in future (default: false). Accepted only from an organization that has
        # been enabled for it, and only at creation — it cannot be changed afterwards.
        auto_create_for_sp: nil,
        # Template category: MARKETING, UTILITY, AUTHENTICATION (optional, auto-detected
        # if not provided) When nonblank, use MARKETING, UTILITY or AUTHENTICATION.
        category: nil,
        # STL documents of channels that send content of their own instead of definition,
        # by channel name (for example sms). Only with an STL definition; a null value
        # gives that channel nothing of its own.
        channel_definitions: nil,
        # Reserved after trimming, ignoring case: from-org-template,
        # from-inherited-template, from-agent and from-mcp.
        creation_source: nil,
        # A legacy definition, or an STL document (an object with `stlVersion`, see
        # stl.schema.json). Legacy definitions are deprecated and stop being accepted on 1
        # March 2027; write templates as STL (an object with `stlVersion`).
        definition: nil,
        # Template language code (e.g., en_US) (optional, auto-detected if not provided)
        language: nil,
        # Template display name (optional). When omitted or blank, a name is generated
        # from the template's content. It can be changed afterwards with PUT
        # /v3/templates/{id}. Up to 255 characters after trimming.
        name: nil,
        # Set to true to simulate this change. Validation can read live data. Rate limits
        # and replay handling still apply.
        sandbox: nil,
        # Whether to submit the template for review after creation (default: false)
        submit_for_review: nil,
        idempotency_key: nil,
        x_profile_id: nil,
        request_options: {}
      )
      end

      sig do
        override.returns(
          {
            auto_create_for_sp: T::Boolean,
            category: T.nilable(String),
            channel_definitions:
              T.nilable(T::Hash[Symbol, T.nilable(T.anything)]),
            creation_source: T.nilable(String),
            definition:
              T.any(
                Sentdm::TemplateDefinition,
                Sentdm::TemplateCreateParams::Definition::StlMessage
              ),
            language: T.nilable(String),
            name: T.nilable(String),
            sandbox: T::Boolean,
            submit_for_review: T::Boolean,
            idempotency_key: String,
            x_profile_id: String,
            request_options: Sentdm::RequestOptions
          }
        )
      end
      def to_hash
      end

      # A legacy definition, or an STL document (an object with `stlVersion`, see
      # stl.schema.json). Legacy definitions are deprecated and stop being accepted on 1
      # March 2027; write templates as STL (an object with `stlVersion`).
      module Definition
        extend Sentdm::Internal::Type::Union

        Variants =
          T.type_alias do
            T.any(
              Sentdm::TemplateDefinition,
              Sentdm::TemplateCreateParams::Definition::StlMessage
            )
          end

        class StlMessage < Sentdm::Internal::Type::BaseModel
          OrHash =
            T.type_alias do
              T.any(
                Sentdm::TemplateCreateParams::Definition::StlMessage,
                Sentdm::Internal::AnyHash
              )
            end

          # Aliases: Body, SMS body, Text, Caption, Content, Description, Prompt, Paragraph.
          # Group: Text and length limits. Usage: Map it to the channel's main text field
          # (body, text, caption, card description or list prompt). Show the main message
          # text; every channel supports it, so never remove it.
          sig { returns(String) }
          attr_accessor :body

          # Aliases: none. Group: none (document). Usage: Read it first to choose the
          # parsing rules for the rest of the message. Never remove it.
          sig do
            returns(
              Sentdm::TemplateCreateParams::Definition::StlMessage::StlVersion::OrSymbol
            )
          end
          attr_accessor :stl_version

          # Aliases: Authentication template. Group: Payments and authentication. Usage: Map
          # it to the WhatsApp authentication template or an RCS one-time code read by the
          # SMS Retriever API. Give the recipient a one-time code; where a channel has no
          # code feature, a good candidate to fall back to a code in the body.
          sig do
            returns(
              T.nilable(
                Sentdm::TemplateCreateParams::Definition::StlMessage::Auth
              )
            )
          end
          attr_reader :auth

          sig do
            params(
              auth:
                Sentdm::TemplateCreateParams::Definition::StlMessage::Auth::OrHash
            ).void
          end
          attr_writer :auth

          # Aliases: Buttons, Suggestions, Suggested actions, Keyboards, CTA. Group: Buttons
          # and suggested replies. Usage: Map each item to the channel's buttons,
          # suggestions, keyboard or quick replies. Let the recipient reply or act in one
          # tap; past a channel's limit, drop the last items first. Where a channel lacks a
          # type, put its link, number or code in the body, or drop it.
          sig do
            returns(
              T.nilable(
                T::Array[
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Button
                ]
              )
            )
          end
          attr_reader :buttons

          sig do
            params(
              buttons:
                T::Array[
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Button::OrHash
                ]
            ).void
          end
          attr_writer :buttons

          sig do
            returns(
              T.nilable(
                Sentdm::TemplateCreateParams::Definition::StlMessage::Card
              )
            )
          end
          attr_reader :card

          sig do
            params(
              card:
                Sentdm::TemplateCreateParams::Definition::StlMessage::Card::OrHash
            ).void
          end
          attr_writer :card

          # Aliases: Carousel, Media card carousel, Rich media, Slideshow. Group: Carousel.
          # Usage: Map it to the WhatsApp media card carousel, the RCS carousel, the Viber
          # carousel or a Telegram media group or slideshow. Show several cards to swipe
          # through; where a channel has no carousel, a good candidate to cut to its first
          # card or to turn into a list.
          sig do
            returns(
              T.nilable(
                Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel
              )
            )
          end
          attr_reader :carousel

          sig do
            params(
              carousel:
                Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::OrHash
            ).void
          end
          attr_writer :carousel

          sig do
            returns(
              T.nilable(
                Sentdm::TemplateCreateParams::Definition::StlMessage::Contact
              )
            )
          end
          attr_reader :contact

          sig do
            params(
              contact:
                Sentdm::TemplateCreateParams::Definition::StlMessage::Contact::OrHash
            ).void
          end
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
          sig do
            returns(
              T.nilable(
                Sentdm::TemplateCreateParams::Definition::StlMessage::Format::OrSymbol
              )
            )
          end
          attr_reader :format_

          sig do
            params(
              format_:
                Sentdm::TemplateCreateParams::Definition::StlMessage::Format::OrSymbol
            ).void
          end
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
          sig do
            returns(
              T.nilable(
                Sentdm::TemplateCreateParams::Definition::StlMessage::Link
              )
            )
          end
          attr_reader :link

          sig do
            params(
              link:
                Sentdm::TemplateCreateParams::Definition::StlMessage::Link::OrHash
            ).void
          end
          attr_writer :link

          # Aliases: List message, List picker. Group: Lists and pickers. Usage: Map it to
          # the Viber list message or the Apple list picker; the body is the list's prompt.
          # Let the recipient pick from a menu; elsewhere a good candidate to simplify into
          # reply buttons or numbered lines in the body.
          sig do
            returns(
              T.nilable(
                Sentdm::TemplateCreateParams::Definition::StlMessage::List
              )
            )
          end
          attr_reader :list

          sig do
            params(
              list:
                Sentdm::TemplateCreateParams::Definition::StlMessage::List::OrHash
            ).void
          end
          attr_writer :list

          sig do
            returns(
              T.nilable(
                Sentdm::TemplateCreateParams::Definition::StlMessage::Location
              )
            )
          end
          attr_reader :location

          sig do
            params(
              location:
                Sentdm::TemplateCreateParams::Definition::StlMessage::Location::OrHash
            ).void
          end
          attr_writer :location

          # Aliases: Media, Attachments, Header media, Media group. Group: Media
          # attachments. Usage: Map each item to the channel's media field (header media,
          # attachment, picture, file, or a Telegram media group). Show files with the
          # message; where a channel takes fewer items, send the rest as messages of their
          # own or drop them.
          sig do
            returns(
              T.nilable(
                T::Array[
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Media
                ]
              )
            )
          end
          attr_reader :media

          sig do
            params(
              media:
                T::Array[
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Media::OrHash
                ]
            ).void
          end
          attr_writer :media

          # Aliases: Limited-time offer. Group: Commerce and offers. Usage: Map it to the
          # WhatsApp limited-time offer's expiry date and countdown timer; elsewhere write
          # the expiry as a date in the body. Show how long an offer lasts; elsewhere a good
          # candidate to simplify into a date in the body.
          sig do
            returns(
              T.nilable(
                Sentdm::TemplateCreateParams::Definition::StlMessage::Offer
              )
            )
          end
          attr_reader :offer

          sig do
            params(
              offer:
                Sentdm::TemplateCreateParams::Definition::StlMessage::Offer::OrHash
            ).void
          end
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
          sig do
            returns(
              T.nilable(
                Sentdm::TemplateCreateParams::Definition::StlMessage::Template
              )
            )
          end
          attr_reader :template

          sig do
            params(
              template:
                Sentdm::TemplateCreateParams::Definition::StlMessage::Template::OrHash
            ).void
          end
          attr_writer :template

          # One message written in STL. Shared properties work on every channel that has the
          # feature; x\_<channel> blocks hold features only one channel has. Channel limits
          # live in the descriptions, not in the shared properties, because they differ per
          # channel. Extension blocks do encode their channel's limits.
          sig do
            params(
              body: String,
              stl_version:
                Sentdm::TemplateCreateParams::Definition::StlMessage::StlVersion::OrSymbol,
              auth:
                Sentdm::TemplateCreateParams::Definition::StlMessage::Auth::OrHash,
              buttons:
                T::Array[
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Button::OrHash
                ],
              card:
                Sentdm::TemplateCreateParams::Definition::StlMessage::Card::OrHash,
              carousel:
                Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::OrHash,
              contact:
                Sentdm::TemplateCreateParams::Definition::StlMessage::Contact::OrHash,
              footer: String,
              format_:
                Sentdm::TemplateCreateParams::Definition::StlMessage::Format::OrSymbol,
              header: String,
              link:
                Sentdm::TemplateCreateParams::Definition::StlMessage::Link::OrHash,
              list:
                Sentdm::TemplateCreateParams::Definition::StlMessage::List::OrHash,
              location:
                Sentdm::TemplateCreateParams::Definition::StlMessage::Location::OrHash,
              media:
                T::Array[
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Media::OrHash
                ],
              offer:
                Sentdm::TemplateCreateParams::Definition::StlMessage::Offer::OrHash,
              subject: String,
              template:
                Sentdm::TemplateCreateParams::Definition::StlMessage::Template::OrHash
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
                stl_version:
                  Sentdm::TemplateCreateParams::Definition::StlMessage::StlVersion::OrSymbol,
                auth:
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Auth,
                buttons:
                  T::Array[
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Button
                  ],
                card:
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Card,
                carousel:
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel,
                contact:
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Contact,
                footer: String,
                format_:
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Format::OrSymbol,
                header: String,
                link:
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Link,
                list:
                  Sentdm::TemplateCreateParams::Definition::StlMessage::List,
                location:
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Location,
                media:
                  T::Array[
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Media
                  ],
                offer:
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Offer,
                subject: String,
                template:
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Template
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
              T.type_alias do
                T.all(
                  Symbol,
                  Sentdm::TemplateCreateParams::Definition::StlMessage::StlVersion
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            STL_VERSION_1_0 =
              T.let(
                :"1.0",
                Sentdm::TemplateCreateParams::Definition::StlMessage::StlVersion::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Sentdm::TemplateCreateParams::Definition::StlMessage::StlVersion::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          class Auth < Sentdm::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Auth,
                  Sentdm::Internal::AnyHash
                )
              end

            # Aliases: OTP code. Group: Payments and authentication. Usage: Map it to the
            # one-time code (on WhatsApp, the only variable). Give the recipient the code;
            # never remove it.
            sig { returns(String) }
            attr_accessor :code

            # Aliases: OTP (otp). Group: Payments and authentication. Usage: Read it to choose
            # the kind of authentication; STL 1.0 has one-time codes only. Never remove it.
            sig do
              returns(
                Sentdm::TemplateCreateParams::Definition::StlMessage::Auth::Method::OrSymbol
              )
            end
            attr_accessor :method_

            # Aliases: Supported apps, Autofill apps. Group: Payments and authentication.
            # Usage: Map it to WhatsApp's supported apps for a one-tap button. Needed for
            # one-tap; other channels ignore it today.
            sig do
              returns(
                T.nilable(
                  T::Array[
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Auth::App
                  ]
                )
              )
            end
            attr_reader :apps

            sig do
              params(
                apps:
                  T::Array[
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Auth::App::OrHash
                  ]
              ).void
            end
            attr_writer :apps

            # Aliases: OTP button; Copy code (copyCode); One-tap (oneTap). Group: Payments and
            # authentication. Usage: Map it to the WhatsApp authentication button type. Let
            # the recipient copy or autofill the code in one tap; drop it on channels without
            # code buttons.
            sig do
              returns(
                T.nilable(
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Auth::Delivery::OrSymbol
                )
              )
            end
            attr_reader :delivery

            sig do
              params(
                delivery:
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Auth::Delivery::OrSymbol
              ).void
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
                method_:
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Auth::Method::OrSymbol,
                apps:
                  T::Array[
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Auth::App::OrHash
                  ],
                delivery:
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Auth::Delivery::OrSymbol,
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
                  method_:
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Auth::Method::OrSymbol,
                  apps:
                    T::Array[
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Auth::App
                    ],
                  delivery:
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Auth::Delivery::OrSymbol,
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
                T.type_alias do
                  T.all(
                    Symbol,
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Auth::Method
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              OTP =
                T.let(
                  :otp,
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Auth::Method::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Auth::Method::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end

            class App < Sentdm::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Auth::App,
                    Sentdm::Internal::AnyHash
                  )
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
                override.returns(
                  { package_name: String, signature_hash: String }
                )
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
                T.type_alias do
                  T.all(
                    Symbol,
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Auth::Delivery
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              COPY_CODE =
                T.let(
                  :copyCode,
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Auth::Delivery::TaggedSymbol
                )
              ONE_TAP =
                T.let(
                  :oneTap,
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Auth::Delivery::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Auth::Delivery::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          class Button < Sentdm::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Button,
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
                Sentdm::TemplateCreateParams::Definition::StlMessage::Button::Type::OrSymbol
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
                T.nilable(
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Button::Event
                )
              )
            end
            attr_reader :event

            sig do
              params(
                event:
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Button::Event::OrHash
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
                T.nilable(
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Button::Location
                )
              )
            end
            attr_reader :location

            sig do
              params(
                location:
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Button::Location::OrHash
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
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Button::Open::OrSymbol
                )
              )
            end
            attr_reader :open_

            sig do
              params(
                open_:
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Button::Open::OrSymbol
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
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Button::Size::OrSymbol
                )
              )
            end
            attr_reader :size

            sig do
              params(
                size:
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Button::Size::OrSymbol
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
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Button::Type::OrSymbol,
                code: String,
                event:
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Button::Event::OrHash,
                flow_id: String,
                location:
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Button::Location::OrHash,
                open_:
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Button::Open::OrSymbol,
                payload: String,
                phone: String,
                size:
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Button::Size::OrSymbol,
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
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Button::Type::OrSymbol,
                  code: String,
                  event:
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Button::Event,
                  flow_id: String,
                  location:
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Button::Location,
                  open_:
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Button::Open::OrSymbol,
                  payload: String,
                  phone: String,
                  size:
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Button::Size::OrSymbol,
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
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Button::Type
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              REPLY =
                T.let(
                  :reply,
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Button::Type::TaggedSymbol
                )
              URL =
                T.let(
                  :url,
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Button::Type::TaggedSymbol
                )
              CALL =
                T.let(
                  :call,
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Button::Type::TaggedSymbol
                )
              COPY_CODE =
                T.let(
                  :copyCode,
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Button::Type::TaggedSymbol
                )
              SHARE_LOCATION =
                T.let(
                  :shareLocation,
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Button::Type::TaggedSymbol
                )
              VIEW_LOCATION =
                T.let(
                  :viewLocation,
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Button::Type::TaggedSymbol
                )
              CALENDAR =
                T.let(
                  :calendar,
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Button::Type::TaggedSymbol
                )
              FLOW =
                T.let(
                  :flow,
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Button::Type::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Button::Type::TaggedSymbol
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
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Button::Event,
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
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Button::Location,
                    Sentdm::Internal::AnyHash
                  )
                end

              # Aliases: none. Group: Location and contact. Usage: Map it to the location's
              # latitude. Place the pin; never remove it. May be a variable ({{name}}) filled
              # with a number per send.
              sig do
                returns(
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Button::Location::Latitude::Variants
                )
              end
              attr_accessor :latitude

              # Aliases: none. Group: Location and contact. Usage: Map it to the location's
              # longitude. Place the pin; never remove it. May be a variable ({{name}}) filled
              # with a number per send.
              sig do
                returns(
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Button::Location::Longitude::Variants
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
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Button::Location::Latitude::Variants,
                  longitude:
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Button::Location::Longitude::Variants,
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
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Button::Location::Latitude::Variants,
                    longitude:
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Button::Location::Longitude::Variants,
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
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Button::Location::Latitude::Variants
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
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Button::Location::Longitude::Variants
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
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Button::Open
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              BROWSER =
                T.let(
                  :browser,
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Button::Open::TaggedSymbol
                )
              WEBVIEW =
                T.let(
                  :webview,
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Button::Open::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Button::Open::TaggedSymbol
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
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Button::Size
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              FULL =
                T.let(
                  :full,
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Button::Size::TaggedSymbol
                )
              HALF =
                T.let(
                  :half,
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Button::Size::TaggedSymbol
                )
              TALL =
                T.let(
                  :tall,
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Button::Size::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Button::Size::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          class Card < Sentdm::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Card,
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
                T.nilable(
                  T::Array[
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button
                  ]
                )
              )
            end
            attr_reader :buttons

            sig do
              params(
                buttons:
                  T::Array[
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button::OrHash
                  ]
              ).void
            end
            attr_writer :buttons

            # Aliases: Card layout. Group: Rich card. Usage: Map it to the RCS standalone
            # card's orientation and media height. Arrange the card; drop it on every other
            # channel.
            sig do
              returns(
                T.nilable(
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Layout
                )
              )
            end
            attr_reader :layout

            sig do
              params(
                layout:
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Layout::OrHash
              ).void
            end
            attr_writer :layout

            sig do
              returns(
                T.nilable(
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Media
                )
              )
            end
            attr_reader :media

            sig do
              params(
                media:
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Media::OrHash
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
                  T::Array[
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button::OrHash
                  ],
                layout:
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Layout::OrHash,
                media:
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Media::OrHash,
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
                  buttons:
                    T::Array[
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button
                    ],
                  layout:
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Layout,
                  media:
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Media,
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
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button,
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
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button::Type::OrSymbol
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
                  T.nilable(
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button::Event
                  )
                )
              end
              attr_reader :event

              sig do
                params(
                  event:
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button::Event::OrHash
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
                  T.nilable(
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button::Location
                  )
                )
              end
              attr_reader :location

              sig do
                params(
                  location:
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button::Location::OrHash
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
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button::Open::OrSymbol
                  )
                )
              end
              attr_reader :open_

              sig do
                params(
                  open_:
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button::Open::OrSymbol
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
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button::Size::OrSymbol
                  )
                )
              end
              attr_reader :size

              sig do
                params(
                  size:
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button::Size::OrSymbol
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
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button::Type::OrSymbol,
                  code: String,
                  event:
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button::Event::OrHash,
                  flow_id: String,
                  location:
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button::Location::OrHash,
                  open_:
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button::Open::OrSymbol,
                  payload: String,
                  phone: String,
                  size:
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button::Size::OrSymbol,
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
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button::Type::OrSymbol,
                    code: String,
                    event:
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button::Event,
                    flow_id: String,
                    location:
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button::Location,
                    open_:
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button::Open::OrSymbol,
                    payload: String,
                    phone: String,
                    size:
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button::Size::OrSymbol,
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
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button::Type
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                REPLY =
                  T.let(
                    :reply,
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button::Type::TaggedSymbol
                  )
                URL =
                  T.let(
                    :url,
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button::Type::TaggedSymbol
                  )
                CALL =
                  T.let(
                    :call,
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button::Type::TaggedSymbol
                  )
                COPY_CODE =
                  T.let(
                    :copyCode,
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button::Type::TaggedSymbol
                  )
                SHARE_LOCATION =
                  T.let(
                    :shareLocation,
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button::Type::TaggedSymbol
                  )
                VIEW_LOCATION =
                  T.let(
                    :viewLocation,
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button::Type::TaggedSymbol
                  )
                CALENDAR =
                  T.let(
                    :calendar,
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button::Type::TaggedSymbol
                  )
                FLOW =
                  T.let(
                    :flow,
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button::Type::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button::Type::TaggedSymbol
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
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button::Event,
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
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button::Location,
                      Sentdm::Internal::AnyHash
                    )
                  end

                # Aliases: none. Group: Location and contact. Usage: Map it to the location's
                # latitude. Place the pin; never remove it. May be a variable ({{name}}) filled
                # with a number per send.
                sig do
                  returns(
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button::Location::Latitude::Variants
                  )
                end
                attr_accessor :latitude

                # Aliases: none. Group: Location and contact. Usage: Map it to the location's
                # longitude. Place the pin; never remove it. May be a variable ({{name}}) filled
                # with a number per send.
                sig do
                  returns(
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button::Location::Longitude::Variants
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
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button::Location::Latitude::Variants,
                    longitude:
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button::Location::Longitude::Variants,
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
                        Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button::Location::Latitude::Variants,
                      longitude:
                        Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button::Location::Longitude::Variants,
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
                        Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button::Location::Latitude::Variants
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
                        Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button::Location::Longitude::Variants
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
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button::Open
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                BROWSER =
                  T.let(
                    :browser,
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button::Open::TaggedSymbol
                  )
                WEBVIEW =
                  T.let(
                    :webview,
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button::Open::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button::Open::TaggedSymbol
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
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button::Size
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                FULL =
                  T.let(
                    :full,
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button::Size::TaggedSymbol
                  )
                HALF =
                  T.let(
                    :half,
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button::Size::TaggedSymbol
                  )
                TALL =
                  T.let(
                    :tall,
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button::Size::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Button::Size::TaggedSymbol
                    ]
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
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Layout,
                    Sentdm::Internal::AnyHash
                  )
                end

              # Aliases: Media height. Group: Rich card. Usage: Map it to the RCS media height
              # (short 112, medium 168, tall 264 DP). Size the card's media; drop it elsewhere.
              sig do
                returns(
                  T.nilable(
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Layout::MediaHeight::OrSymbol
                  )
                )
              end
              attr_reader :media_height

              sig do
                params(
                  media_height:
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Layout::MediaHeight::OrSymbol
                ).void
              end
              attr_writer :media_height

              # Aliases: Card orientation. Group: Rich card. Usage: Map it to the RCS card
              # orientation. Put the media above or beside the text; drop it elsewhere.
              sig do
                returns(
                  T.nilable(
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Layout::Orientation::OrSymbol
                  )
                )
              end
              attr_reader :orientation

              sig do
                params(
                  orientation:
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Layout::Orientation::OrSymbol
                ).void
              end
              attr_writer :orientation

              # Aliases: Card layout. Group: Rich card. Usage: Map it to the RCS standalone
              # card's orientation and media height. Arrange the card; drop it on every other
              # channel.
              sig do
                params(
                  media_height:
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Layout::MediaHeight::OrSymbol,
                  orientation:
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Layout::Orientation::OrSymbol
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
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Layout::MediaHeight::OrSymbol,
                    orientation:
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Layout::Orientation::OrSymbol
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
                    T.all(
                      Symbol,
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Layout::MediaHeight
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                SHORT =
                  T.let(
                    :short,
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Layout::MediaHeight::TaggedSymbol
                  )
                MEDIUM =
                  T.let(
                    :medium,
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Layout::MediaHeight::TaggedSymbol
                  )
                TALL =
                  T.let(
                    :tall,
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Layout::MediaHeight::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Layout::MediaHeight::TaggedSymbol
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
                    T.all(
                      Symbol,
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Layout::Orientation
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                VERTICAL =
                  T.let(
                    :vertical,
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Layout::Orientation::TaggedSymbol
                  )
                HORIZONTAL =
                  T.let(
                    :horizontal,
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Layout::Orientation::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Layout::Orientation::TaggedSymbol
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
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Media,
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
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Media::Type::OrSymbol
                )
              end
              attr_accessor :type

              # Aliases: Media URL. Group: Media attachments. Usage: Read it to fetch or upload
              # the file for the channel. Point to the file; never remove it. May be a variable
              # alone ({{name}}) or contain variables, filled per send, so an approved template
              # can send a different file each time.
              sig do
                returns(
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Media::URL::Variants
                )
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
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Media::Type::OrSymbol,
                  url:
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Media::URL::Variants,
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
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Media::Type::OrSymbol,
                    url:
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Media::URL::Variants,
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
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Media::Type
                    )
                  end
                OrSymbol = T.type_alias { T.any(Symbol, String) }

                IMAGE =
                  T.let(
                    :image,
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Media::Type::TaggedSymbol
                  )
                VIDEO =
                  T.let(
                    :video,
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Media::Type::TaggedSymbol
                  )
                AUDIO =
                  T.let(
                    :audio,
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Media::Type::TaggedSymbol
                  )
                DOCUMENT =
                  T.let(
                    :document,
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Media::Type::TaggedSymbol
                  )
                ANIMATION =
                  T.let(
                    :animation,
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Media::Type::TaggedSymbol
                  )
                STICKER =
                  T.let(
                    :sticker,
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Media::Type::TaggedSymbol
                  )
                VOICE =
                  T.let(
                    :voice,
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Media::Type::TaggedSymbol
                  )
                VIDEO_NOTE =
                  T.let(
                    :videoNote,
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Media::Type::TaggedSymbol
                  )
                LIVE_PHOTO =
                  T.let(
                    :livePhoto,
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Media::Type::TaggedSymbol
                  )

                sig do
                  override.returns(
                    T::Array[
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Media::Type::TaggedSymbol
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
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Card::Media::URL::Variants
                    ]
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
                T.any(
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel,
                  Sentdm::Internal::AnyHash
                )
              end

            # Aliases: Cards. Group: Carousel. Usage: Map each item to one carousel card, in
            # order. Show one swipeable card per item; past a channel's count (Viber 2–5),
            # drop the last cards.
            sig do
              returns(
                T::Array[
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card
                ]
              )
            end
            attr_accessor :cards

            # Aliases: Card width. Group: Carousel. Usage: Map it to the RCS carousel card
            # width (small 180 DP, medium 296 DP). Size the cards; drop it on every other
            # channel.
            sig do
              returns(
                T.nilable(
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Width::OrSymbol
                )
              )
            end
            attr_reader :width

            sig do
              params(
                width:
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Width::OrSymbol
              ).void
            end
            attr_writer :width

            # Aliases: Carousel, Media card carousel, Rich media, Slideshow. Group: Carousel.
            # Usage: Map it to the WhatsApp media card carousel, the RCS carousel, the Viber
            # carousel or a Telegram media group or slideshow. Show several cards to swipe
            # through; where a channel has no carousel, a good candidate to cut to its first
            # card or to turn into a list.
            sig do
              params(
                cards:
                  T::Array[
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::OrHash
                  ],
                width:
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Width::OrSymbol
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
                  cards:
                    T::Array[
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card
                    ],
                  width:
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Width::OrSymbol
                }
              )
            end
            def to_hash
            end

            class Card < Sentdm::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card,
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
                  T.nilable(
                    T::Array[
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button
                    ]
                  )
                )
              end
              attr_reader :buttons

              sig do
                params(
                  buttons:
                    T::Array[
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::OrHash
                    ]
                ).void
              end
              attr_writer :buttons

              sig do
                returns(
                  T.nilable(
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Media
                  )
                )
              end
              attr_reader :media

              sig do
                params(
                  media:
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Media::OrHash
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
                    T::Array[
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::OrHash
                    ],
                  media:
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Media::OrHash,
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
                    buttons:
                      T::Array[
                        Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button
                      ],
                    media:
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Media,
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
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button,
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
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Type::OrSymbol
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
                    T.nilable(
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Event
                    )
                  )
                end
                attr_reader :event

                sig do
                  params(
                    event:
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Event::OrHash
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
                    T.nilable(
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Location
                    )
                  )
                end
                attr_reader :location

                sig do
                  params(
                    location:
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Location::OrHash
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
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Open::OrSymbol
                    )
                  )
                end
                attr_reader :open_

                sig do
                  params(
                    open_:
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Open::OrSymbol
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
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Size::OrSymbol
                    )
                  )
                end
                attr_reader :size

                sig do
                  params(
                    size:
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Size::OrSymbol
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
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Type::OrSymbol,
                    code: String,
                    event:
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Event::OrHash,
                    flow_id: String,
                    location:
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Location::OrHash,
                    open_:
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Open::OrSymbol,
                    payload: String,
                    phone: String,
                    size:
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Size::OrSymbol,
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
                        Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Type::OrSymbol,
                      code: String,
                      event:
                        Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Event,
                      flow_id: String,
                      location:
                        Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Location,
                      open_:
                        Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Open::OrSymbol,
                      payload: String,
                      phone: String,
                      size:
                        Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Size::OrSymbol,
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
                        Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Type
                      )
                    end
                  OrSymbol = T.type_alias { T.any(Symbol, String) }

                  REPLY =
                    T.let(
                      :reply,
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Type::TaggedSymbol
                    )
                  URL =
                    T.let(
                      :url,
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Type::TaggedSymbol
                    )
                  CALL =
                    T.let(
                      :call,
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Type::TaggedSymbol
                    )
                  COPY_CODE =
                    T.let(
                      :copyCode,
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Type::TaggedSymbol
                    )
                  SHARE_LOCATION =
                    T.let(
                      :shareLocation,
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Type::TaggedSymbol
                    )
                  VIEW_LOCATION =
                    T.let(
                      :viewLocation,
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Type::TaggedSymbol
                    )
                  CALENDAR =
                    T.let(
                      :calendar,
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Type::TaggedSymbol
                    )
                  FLOW =
                    T.let(
                      :flow,
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Type::TaggedSymbol
                    )

                  sig do
                    override.returns(
                      T::Array[
                        Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Type::TaggedSymbol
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
                        Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Event,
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
                        Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Location,
                        Sentdm::Internal::AnyHash
                      )
                    end

                  # Aliases: none. Group: Location and contact. Usage: Map it to the location's
                  # latitude. Place the pin; never remove it. May be a variable ({{name}}) filled
                  # with a number per send.
                  sig do
                    returns(
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Location::Latitude::Variants
                    )
                  end
                  attr_accessor :latitude

                  # Aliases: none. Group: Location and contact. Usage: Map it to the location's
                  # longitude. Place the pin; never remove it. May be a variable ({{name}}) filled
                  # with a number per send.
                  sig do
                    returns(
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Location::Longitude::Variants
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
                        Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Location::Latitude::Variants,
                      longitude:
                        Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Location::Longitude::Variants,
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
                          Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Location::Latitude::Variants,
                        longitude:
                          Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Location::Longitude::Variants,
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
                          Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Location::Latitude::Variants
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
                          Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Location::Longitude::Variants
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
                        Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Open
                      )
                    end
                  OrSymbol = T.type_alias { T.any(Symbol, String) }

                  BROWSER =
                    T.let(
                      :browser,
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Open::TaggedSymbol
                    )
                  WEBVIEW =
                    T.let(
                      :webview,
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Open::TaggedSymbol
                    )

                  sig do
                    override.returns(
                      T::Array[
                        Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Open::TaggedSymbol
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
                        Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Size
                      )
                    end
                  OrSymbol = T.type_alias { T.any(Symbol, String) }

                  FULL =
                    T.let(
                      :full,
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Size::TaggedSymbol
                    )
                  HALF =
                    T.let(
                      :half,
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Size::TaggedSymbol
                    )
                  TALL =
                    T.let(
                      :tall,
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Size::TaggedSymbol
                    )

                  sig do
                    override.returns(
                      T::Array[
                        Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Button::Size::TaggedSymbol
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
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Media,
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
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Media::Type::OrSymbol
                  )
                end
                attr_accessor :type

                # Aliases: Media URL. Group: Media attachments. Usage: Read it to fetch or upload
                # the file for the channel. Point to the file; never remove it. May be a variable
                # alone ({{name}}) or contain variables, filled per send, so an approved template
                # can send a different file each time.
                sig do
                  returns(
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Media::URL::Variants
                  )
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
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Media::Type::OrSymbol,
                    url:
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Media::URL::Variants,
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
                        Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Media::Type::OrSymbol,
                      url:
                        Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Media::URL::Variants,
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
                        Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Media::Type
                      )
                    end
                  OrSymbol = T.type_alias { T.any(Symbol, String) }

                  IMAGE =
                    T.let(
                      :image,
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Media::Type::TaggedSymbol
                    )
                  VIDEO =
                    T.let(
                      :video,
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Media::Type::TaggedSymbol
                    )
                  AUDIO =
                    T.let(
                      :audio,
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Media::Type::TaggedSymbol
                    )
                  DOCUMENT =
                    T.let(
                      :document,
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Media::Type::TaggedSymbol
                    )
                  ANIMATION =
                    T.let(
                      :animation,
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Media::Type::TaggedSymbol
                    )
                  STICKER =
                    T.let(
                      :sticker,
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Media::Type::TaggedSymbol
                    )
                  VOICE =
                    T.let(
                      :voice,
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Media::Type::TaggedSymbol
                    )
                  VIDEO_NOTE =
                    T.let(
                      :videoNote,
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Media::Type::TaggedSymbol
                    )
                  LIVE_PHOTO =
                    T.let(
                      :livePhoto,
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Media::Type::TaggedSymbol
                    )

                  sig do
                    override.returns(
                      T::Array[
                        Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Media::Type::TaggedSymbol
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
                        Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Card::Media::URL::Variants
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
                T.type_alias do
                  T.all(
                    Symbol,
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Width
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              SMALL =
                T.let(
                  :small,
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Width::TaggedSymbol
                )
              MEDIUM =
                T.let(
                  :medium,
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Width::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Carousel::Width::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end
          end

          class Contact < Sentdm::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Contact,
                  Sentdm::Internal::AnyHash
                )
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

            sig do
              params(name: String, phone: String).returns(T.attached_class)
            end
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
              T.type_alias do
                T.all(
                  Symbol,
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Format
                )
              end
            OrSymbol = T.type_alias { T.any(Symbol, String) }

            PLAIN =
              T.let(
                :plain,
                Sentdm::TemplateCreateParams::Definition::StlMessage::Format::TaggedSymbol
              )
            MARKDOWN =
              T.let(
                :markdown,
                Sentdm::TemplateCreateParams::Definition::StlMessage::Format::TaggedSymbol
              )

            sig do
              override.returns(
                T::Array[
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Format::TaggedSymbol
                ]
              )
            end
            def self.values
            end
          end

          class Link < Sentdm::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Link,
                  Sentdm::Internal::AnyHash
                )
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

          class List < Sentdm::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Sentdm::TemplateCreateParams::Definition::StlMessage::List,
                  Sentdm::Internal::AnyHash
                )
              end

            # Aliases: Sections. Group: Lists and pickers. Usage: Map each item to an Apple
            # list picker section; Viber takes one section. Group the options; merge them into
            # one section where a channel has no sections.
            sig do
              returns(
                T::Array[
                  Sentdm::TemplateCreateParams::Definition::StlMessage::List::Section
                ]
              )
            end
            attr_accessor :sections

            # Aliases: List message, List picker. Group: Lists and pickers. Usage: Map it to
            # the Viber list message or the Apple list picker; the body is the list's prompt.
            # Let the recipient pick from a menu; elsewhere a good candidate to simplify into
            # reply buttons or numbered lines in the body.
            sig do
              params(
                sections:
                  T::Array[
                    Sentdm::TemplateCreateParams::Definition::StlMessage::List::Section::OrHash
                  ]
              ).returns(T.attached_class)
            end
            def self.new(
              # Aliases: Sections. Group: Lists and pickers. Usage: Map each item to an Apple
              # list picker section; Viber takes one section. Group the options; merge them into
              # one section where a channel has no sections.
              sections:
            )
            end

            sig do
              override.returns(
                {
                  sections:
                    T::Array[
                      Sentdm::TemplateCreateParams::Definition::StlMessage::List::Section
                    ]
                }
              )
            end
            def to_hash
            end

            class Section < Sentdm::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Sentdm::TemplateCreateParams::Definition::StlMessage::List::Section,
                    Sentdm::Internal::AnyHash
                  )
                end

              # Aliases: Selectable replies, Items. Group: Lists and pickers. Usage: Map each
              # item to one list option. Show the options to pick from; past a channel's count
              # (Viber 2–5), drop the last items.
              sig do
                returns(
                  T::Array[
                    Sentdm::TemplateCreateParams::Definition::StlMessage::List::Section::Item
                  ]
                )
              end
              attr_accessor :items

              # Aliases: Multi-select. Group: Lists and pickers. Usage: Map it to the Apple
              # per-section multi-select flag. Let the recipient pick more than one option;
              # where a channel allows one pick only, a good candidate to remove.
              sig { returns(T.nilable(T::Boolean)) }
              attr_reader :multiple

              sig { params(multiple: T::Boolean).void }
              attr_writer :multiple

              # Aliases: Section title. Group: Lists and pickers. Usage: Map it to the Apple
              # list picker section title. Name a group of options; drop it where a channel has
              # no sections.
              sig { returns(T.nilable(String)) }
              attr_reader :title

              sig { params(title: String).void }
              attr_writer :title

              sig do
                params(
                  items:
                    T::Array[
                      Sentdm::TemplateCreateParams::Definition::StlMessage::List::Section::Item::OrHash
                    ],
                  multiple: T::Boolean,
                  title: String
                ).returns(T.attached_class)
              end
              def self.new(
                # Aliases: Selectable replies, Items. Group: Lists and pickers. Usage: Map each
                # item to one list option. Show the options to pick from; past a channel's count
                # (Viber 2–5), drop the last items.
                items:,
                # Aliases: Multi-select. Group: Lists and pickers. Usage: Map it to the Apple
                # per-section multi-select flag. Let the recipient pick more than one option;
                # where a channel allows one pick only, a good candidate to remove.
                multiple: nil,
                # Aliases: Section title. Group: Lists and pickers. Usage: Map it to the Apple
                # list picker section title. Name a group of options; drop it where a channel has
                # no sections.
                title: nil
              )
              end

              sig do
                override.returns(
                  {
                    items:
                      T::Array[
                        Sentdm::TemplateCreateParams::Definition::StlMessage::List::Section::Item
                      ],
                    multiple: T::Boolean,
                    title: String
                  }
                )
              end
              def to_hash
              end

              class Item < Sentdm::Internal::Type::BaseModel
                OrHash =
                  T.type_alias do
                    T.any(
                      Sentdm::TemplateCreateParams::Definition::StlMessage::List::Section::Item,
                      Sentdm::Internal::AnyHash
                    )
                  end

                # Aliases: none. Group: Lists and pickers. Usage: Send it back as the answer when
                # the option is picked. Keep it on every channel that has lists.
                sig { returns(String) }
                attr_accessor :id

                # Aliases: Item title. Group: Lists and pickers. Usage: Map it to the option's
                # text. Name the option; never remove it.
                sig { returns(String) }
                attr_accessor :title

                # Aliases: Item image. Group: Lists and pickers. Usage: Map it to the Apple list
                # picker item image (60×60 pt, 180 px @3x). Show a picture beside the option; drop
                # it on Viber.
                sig { returns(T.nilable(String)) }
                attr_reader :image

                sig { params(image: String).void }
                attr_writer :image

                # Aliases: Item subtitle. Group: Lists and pickers. Usage: Map it to the WhatsApp
                # list row description (72 characters) or the Apple list picker item subtitle. Add
                # a second line to the option; drop it on Viber.
                sig { returns(T.nilable(String)) }
                attr_reader :subtitle

                sig { params(subtitle: String).void }
                attr_writer :subtitle

                sig do
                  params(
                    id: String,
                    title: String,
                    image: String,
                    subtitle: String
                  ).returns(T.attached_class)
                end
                def self.new(
                  # Aliases: none. Group: Lists and pickers. Usage: Send it back as the answer when
                  # the option is picked. Keep it on every channel that has lists.
                  id:,
                  # Aliases: Item title. Group: Lists and pickers. Usage: Map it to the option's
                  # text. Name the option; never remove it.
                  title:,
                  # Aliases: Item image. Group: Lists and pickers. Usage: Map it to the Apple list
                  # picker item image (60×60 pt, 180 px @3x). Show a picture beside the option; drop
                  # it on Viber.
                  image: nil,
                  # Aliases: Item subtitle. Group: Lists and pickers. Usage: Map it to the WhatsApp
                  # list row description (72 characters) or the Apple list picker item subtitle. Add
                  # a second line to the option; drop it on Viber.
                  subtitle: nil
                )
                end

                sig do
                  override.returns(
                    {
                      id: String,
                      title: String,
                      image: String,
                      subtitle: String
                    }
                  )
                end
                def to_hash
                end
              end
            end
          end

          class Location < Sentdm::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Location,
                  Sentdm::Internal::AnyHash
                )
              end

            # Aliases: none. Group: Location and contact. Usage: Map it to the location's
            # latitude. Place the pin; never remove it. May be a variable ({{name}}) filled
            # with a number per send.
            sig do
              returns(
                Sentdm::TemplateCreateParams::Definition::StlMessage::Location::Latitude::Variants
              )
            end
            attr_accessor :latitude

            # Aliases: none. Group: Location and contact. Usage: Map it to the location's
            # longitude. Place the pin; never remove it. May be a variable ({{name}}) filled
            # with a number per send.
            sig do
              returns(
                Sentdm::TemplateCreateParams::Definition::StlMessage::Location::Longitude::Variants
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
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Location::Latitude::Variants,
                longitude:
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Location::Longitude::Variants,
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
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Location::Latitude::Variants,
                  longitude:
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Location::Longitude::Variants,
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
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Location::Latitude::Variants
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
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Location::Longitude::Variants
                  ]
                )
              end
              def self.variants
              end
            end
          end

          class Media < Sentdm::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Media,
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
                Sentdm::TemplateCreateParams::Definition::StlMessage::Media::Type::OrSymbol
              )
            end
            attr_accessor :type

            # Aliases: Media URL. Group: Media attachments. Usage: Read it to fetch or upload
            # the file for the channel. Point to the file; never remove it. May be a variable
            # alone ({{name}}) or contain variables, filled per send, so an approved template
            # can send a different file each time.
            sig do
              returns(
                Sentdm::TemplateCreateParams::Definition::StlMessage::Media::URL::Variants
              )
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
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Media::Type::OrSymbol,
                url:
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Media::URL::Variants,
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
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Media::Type::OrSymbol,
                  url:
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Media::URL::Variants,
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
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Media::Type
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              IMAGE =
                T.let(
                  :image,
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Media::Type::TaggedSymbol
                )
              VIDEO =
                T.let(
                  :video,
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Media::Type::TaggedSymbol
                )
              AUDIO =
                T.let(
                  :audio,
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Media::Type::TaggedSymbol
                )
              DOCUMENT =
                T.let(
                  :document,
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Media::Type::TaggedSymbol
                )
              ANIMATION =
                T.let(
                  :animation,
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Media::Type::TaggedSymbol
                )
              STICKER =
                T.let(
                  :sticker,
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Media::Type::TaggedSymbol
                )
              VOICE =
                T.let(
                  :voice,
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Media::Type::TaggedSymbol
                )
              VIDEO_NOTE =
                T.let(
                  :videoNote,
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Media::Type::TaggedSymbol
                )
              LIVE_PHOTO =
                T.let(
                  :livePhoto,
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Media::Type::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Media::Type::TaggedSymbol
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
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Media::URL::Variants
                  ]
                )
              end
              def self.variants
              end
            end
          end

          class Offer < Sentdm::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Offer,
                  Sentdm::Internal::AnyHash
                )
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
            sig do
              returns(
                T.nilable(
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Offer::Expiry::Variants
                )
              )
            end
            attr_reader :expiry

            sig do
              params(
                expiry:
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Offer::Expiry::Variants
              ).void
            end
            attr_writer :expiry

            # Aliases: Limited-time offer. Group: Commerce and offers. Usage: Map it to the
            # WhatsApp limited-time offer's expiry date and countdown timer; elsewhere write
            # the expiry as a date in the body. Show how long an offer lasts; elsewhere a good
            # candidate to simplify into a date in the body.
            sig do
              params(
                countdown: T::Boolean,
                expiry:
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Offer::Expiry::Variants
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
                  expiry:
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Offer::Expiry::Variants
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
                  T::Array[
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Offer::Expiry::Variants
                  ]
                )
              end
              def self.variants
              end
            end
          end

          class Template < Sentdm::Internal::Type::BaseModel
            OrHash =
              T.type_alias do
                T.any(
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Template,
                  Sentdm::Internal::AnyHash
                )
              end

            # Aliases: Template category. Group: Approved templates and free-form messages.
            # Usage: Map it to the template category for review, and check category-only
            # features against it (a carousel is marketing only; a location header is utility
            # and marketing only). Drop it on free-form channels.
            sig do
              returns(
                T.nilable(
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Template::Category::OrSymbol
                )
              )
            end
            attr_reader :category

            sig do
              params(
                category:
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Template::Category::OrSymbol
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
                T.nilable(
                  T::Hash[
                    Symbol,
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Template::Variable
                  ]
                )
              )
            end
            attr_reader :variables

            sig do
              params(
                variables:
                  T::Hash[
                    Symbol,
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Template::Variable::OrHash
                  ]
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
                category:
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Template::Category::OrSymbol,
                name: String,
                variables:
                  T::Hash[
                    Symbol,
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Template::Variable::OrHash
                  ]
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
                  category:
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Template::Category::OrSymbol,
                  name: String,
                  variables:
                    T::Hash[
                      Symbol,
                      Sentdm::TemplateCreateParams::Definition::StlMessage::Template::Variable
                    ]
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
                  T.all(
                    Symbol,
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Template::Category
                  )
                end
              OrSymbol = T.type_alias { T.any(Symbol, String) }

              MARKETING =
                T.let(
                  :marketing,
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Template::Category::TaggedSymbol
                )
              UTILITY =
                T.let(
                  :utility,
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Template::Category::TaggedSymbol
                )
              AUTHENTICATION =
                T.let(
                  :authentication,
                  Sentdm::TemplateCreateParams::Definition::StlMessage::Template::Category::TaggedSymbol
                )

              sig do
                override.returns(
                  T::Array[
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Template::Category::TaggedSymbol
                  ]
                )
              end
              def self.values
              end
            end

            class Variable < Sentdm::Internal::Type::BaseModel
              OrHash =
                T.type_alias do
                  T.any(
                    Sentdm::TemplateCreateParams::Definition::StlMessage::Template::Variable,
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
                params(
                  example: String,
                  default: String,
                  pattern: String
                ).returns(T.attached_class)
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

        sig do
          override.returns(
            T::Array[Sentdm::TemplateCreateParams::Definition::Variants]
          )
        end
        def self.variants
        end
      end
    end
  end
end
