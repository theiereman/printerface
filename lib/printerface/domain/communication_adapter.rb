module Printerface
  module Domain
    class CommunicationAdapter
      def connect; raise NotImplementedError; end
      def disconnect; raise NotImplementedError; end
      def connected?; raise NotImplementedError; end
      def send_command(command, payload = {}); raise NotImplementedError; end
      def subscribe(event, &block); raise NotImplementedError; end
    end
  end
end