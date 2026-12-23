# typed: strong

module Sentdm
  module Models
    module Voice
      class CallRecordings < Sentdm::Internal::Type::BaseModel
        OrHash = T.type_alias { T.any(Sentdm::Voice::CallRecordings, Sentdm::Internal::AnyHash) }

        # Every recording of the call, oldest first. Empty until the first
        # call.recording_ready webhook has been sent, and for a call that was never
        # recorded
        sig { returns(T.nilable(T::Array[Sentdm::Voice::CallRecording])) }
        attr_reader :recordings

        sig { params(recordings: T::Array[Sentdm::Voice::CallRecording::OrHash]).void }
        attr_writer :recordings

        # The recordings of a call, each as a short-lived download link
        sig { params(recordings: T::Array[Sentdm::Voice::CallRecording::OrHash]).returns(T.attached_class) }
        def self.new(
          # Every recording of the call, oldest first. Empty until the first
        # call.recording_ready webhook has been sent, and for a call that was never
        # recorded
        recordings: nil
        ); end

        sig { override.returns({recordings: T::Array[Sentdm::Voice::CallRecording]}) }
        def to_hash; end
      end
    end
  end
end
