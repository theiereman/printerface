module Printerface
  module Domain
    module Printer
      class Event
        attr_reader :type

        EVENT_TYPES = [
          :status_change,
          :temperature_change
        ]

        def initialize(type, value = nil)
          raise ArgumentError unless EVENT_TYPES.include?(type)
          @type = type
          @value = value
        end
      end
    end
  end
end