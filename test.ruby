require_relative 'lib/printerface/domain/printer'


printer = Printerface::Domain::Printer.new(name: "MyPrinter", communication_adapter: Printerface::Interface::MqttAdapter.new)