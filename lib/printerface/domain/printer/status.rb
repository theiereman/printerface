module Printerface
  module Domain
    module Printer
      class Status
        attr_reader :state

        STATUS_TYPES = [
          :idle,
          :printing,
          :paused,
          :error
        ]

        def initialize(state)
          raise ArgumentError unless STATUS_TYPES.include?(state)
          @state = state
        end
      end
    end
  end