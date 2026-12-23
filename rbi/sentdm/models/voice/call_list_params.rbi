# typed: strong

module Sentdm
  module Models
    module Voice
      class CallListParams < Sentdm::Internal::Type::BaseModel
        extend Sentdm::Internal::Type::RequestParameters::Converter
        include Sentdm::Internal::Type::RequestParameters

        OrHash = T.type_alias { T.any(Sentdm::Voice::CallListParams, Sentdm::Internal::AnyHash) }

        # Optional filter on the voice agent that answered the call, such as
        # agent_9f2ab000-0000-4000-8000-000000000001
        sig { returns(T.nilable(String)) }
        attr_accessor :agent_id

        # Optional direction filter: outbound for calls placed from your app, inbound for
        # calls to one of your numbers
        sig { returns(T.nilable(Sentdm::Voice::CallListParams::Direction::OrSymbol)) }
        attr_reader :direction

        sig { params(direction: Sentdm::Voice::CallListParams::Direction::OrSymbol).void }
        attr_writer :direction

        # Only calls started at or after this time (ISO 8601)
        sig { returns(T.nilable(Time)) }
        attr_accessor :from

        # Optional mode filter: inapp for calls routed by your number's callback URL,
        # agent for calls one of your voice agents answered
        sig { returns(T.nilable(Sentdm::Voice::CallListParams::Mode::OrSymbol)) }
        attr_reader :mode

        sig { params(mode: Sentdm::Voice::CallListParams::Mode::OrSymbol).void }
        attr_writer :mode

        # Optional filter on the number that owns the call, one of your voice-enabled
        # numbers in E.164 format
        sig { returns(T.nilable(String)) }
        attr_accessor :number

        # Page number (1-indexed)
        sig { returns(T.nilable(Integer)) }
        attr_reader :page

        sig { params(page: Integer).void }
        attr_writer :page

        # Number of items per page
        sig { returns(T.nilable(Integer)) }
        attr_reader :page_size

        sig { params(page_size: Integer).void }
        attr_writer :page_size

        # Optional status filter: initiated, ringing, answered, completed, failed,
        # no_answer or rejected
        sig { returns(T.nilable(Sentdm::Voice::CallListParams::Status::OrSymbol)) }
        attr_reader :status

        sig { params(status: Sentdm::Voice::CallListParams::Status::OrSymbol).void }
        attr_writer :status

        # Only calls started at or before this time (ISO 8601)
        sig { returns(T.nilable(Time)) }
        attr_accessor :to

        sig { returns(T.nilable(String)) }
        attr_reader :x_profile_id

        sig { params(x_profile_id: String).void }
        attr_writer :x_profile_id

        sig do
          params(
            agent_id: T.nilable(String),
            direction: Sentdm::Voice::CallListParams::Direction::OrSymbol,
            from: T.nilable(Time),
            mode: Sentdm::Voice::CallListParams::Mode::OrSymbol,
            number: T.nilable(String),
            page: Integer,
            page_size: Integer,
            status: Sentdm::Voice::CallListParams::Status::OrSymbol,
            to: T.nilable(Time),
            x_profile_id: String,
            request_options: Sentdm::RequestOptions::OrHash
          )
            .returns(T.attached_class)
        end
        def self.new(
          # Optional filter on the voice agent that answered the call, such as
        # agent_9f2ab000-0000-4000-8000-000000000001
        agent_id: nil,
          # Optional direction filter: outbound for calls placed from your app, inbound for
        # calls to one of your numbers
        direction: nil,
          # Only calls started at or after this time (ISO 8601)
        from: nil,
          # Optional mode filter: inapp for calls routed by your number's callback URL,
        # agent for calls one of your voice agents answered
        mode: nil,
          # Optional filter on the number that owns the call, one of your voice-enabled
        # numbers in E.164 format
        number: nil,
          # Page number (1-indexed)
        page: nil,
          # Number of items per page
        page_size: nil,
          # Optional status filter: initiated, ringing, answered, completed, failed,
        # no_answer or rejected
        status: nil,
          # Only calls started at or before this time (ISO 8601)
        to: nil,
          x_profile_id: nil,
          request_options: {}
        ); end

        sig do
          override
            .returns(
              {
                agent_id: T.nilable(String),
                direction: Sentdm::Voice::CallListParams::Direction::OrSymbol,
                from: T.nilable(Time),
                mode: Sentdm::Voice::CallListParams::Mode::OrSymbol,
                number: T.nilable(String),
                page: Integer,
                page_size: Integer,
                status: Sentdm::Voice::CallListParams::Status::OrSymbol,
                to: T.nilable(Time),
                x_profile_id: String,
                request_options: Sentdm::RequestOptions
              }
            )
        end
        def to_hash; end

        # Optional direction filter: outbound for calls placed from your app, inbound for
        # calls to one of your numbers
        module Direction
          extend Sentdm::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, Sentdm::Voice::CallListParams::Direction) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          OUTBOUND = T.let(:outbound, Sentdm::Voice::CallListParams::Direction::TaggedSymbol)
          INBOUND = T.let(:inbound, Sentdm::Voice::CallListParams::Direction::TaggedSymbol)

          sig { override.returns(T::Array[Sentdm::Voice::CallListParams::Direction::TaggedSymbol]) }
          def self.values; end
        end

        # Optional mode filter: inapp for calls routed by your number's callback URL,
        # agent for calls one of your voice agents answered
        module Mode
          extend Sentdm::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, Sentdm::Voice::CallListParams::Mode) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          INAPP = T.let(:inapp, Sentdm::Voice::CallListParams::Mode::TaggedSymbol)
          AGENT = T.let(:agent, Sentdm::Voice::CallListParams::Mode::TaggedSymbol)

          sig { override.returns(T::Array[Sentdm::Voice::CallListParams::Mode::TaggedSymbol]) }
          def self.values; end
        end

        # Optional status filter: initiated, ringing, answered, completed, failed,
        # no_answer or rejected
        module Status
          extend Sentdm::Internal::Type::Enum

          TaggedSymbol = T.type_alias { T.all(Symbol, Sentdm::Voice::CallListParams::Status) }
          OrSymbol = T.type_alias { T.any(Symbol, String) }

          INITIATED = T.let(:INITIATED, Sentdm::Voice::CallListParams::Status::TaggedSymbol)
          RINGING = T.let(:RINGING, Sentdm::Voice::CallListParams::Status::TaggedSymbol)
          ANSWERED = T.let(:ANSWERED, Sentdm::Voice::CallListParams::Status::TaggedSymbol)
          COMPLETED = T.let(:COMPLETED, Sentdm::Voice::CallListParams::Status::TaggedSymbol)
          FAILED = T.let(:FAILED, Sentdm::Voice::CallListParams::Status::TaggedSymbol)
          NO_ANSWER = T.let(:NO_ANSWER, Sentdm::Voice::CallListParams::Status::TaggedSymbol)
          REJECTED = T.let(:REJECTED, Sentdm::Voice::CallListParams::Status::TaggedSymbol)

          sig { override.returns(T::Array[Sentdm::Voice::CallListParams::Status::TaggedSymbol]) }
          def self.values; end
        end
      end
    end
  end
end
