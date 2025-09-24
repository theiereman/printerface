module Printerface
  module Domain
    class Printer
      attr_reader :name, :communication_adapter, :status, :temperature

      def initialize(name:, communication_adapter:)
        @name = name
        @communication_adapter = communication_adapter
        @status = Core::Status.new(state: :offline)
        @temperature = 0
        @jobs = []

        @on_status_change = []
        @on_progress = []
        @on_error = []

        setup_subscriptions
      end

      def connect
        communication_adapter.connect
        request_status
      end

      def disconnect
        communication_adapter.disconnect
      end

      def pause
        communication_adapter.send_command(:pause_print)
      end

      def resume
        communication_adapter.send_command(:resume_print)
      end

      def stop
        communication_adapter.send_command(:stop_print)
      end

      def request_status
        communication_adapter.send_command(:status_request)
      end

      def on_status_change(&block); @on_status_change << block; end
      def on_progress(&block); @on_progress << block; end
      def on_error(&block); @on_error << block; end

      private

      def setup_subscriptions
        # implement in child classes
      end
    end
  end
end