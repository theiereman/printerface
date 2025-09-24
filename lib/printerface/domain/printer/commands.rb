module Printerface
  module Domain
    module Printer
      class Command
        attr_reader :type

        COMMAND_TYPES = [
          :start_print,
          :pause_print,
          :resume_print,
          :stop_print,
          :status_request
        ]

        def initialize(type)
          raise ArgumentError unless COMMAND_TYPES.include?(type)
          @type = type
        end
      end
    end
  end
end