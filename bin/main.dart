import 'package:dart_application_7/device.dart';
import 'package:dart_application_7/smart_lamp.dart';
import 'package:dart_application_7/smart_speaker.dart';
import 'package:dart_application_7/smart_thermostat.dart';
import 'package:dart_application_7/adjustable.dart';
import 'package:dart_application_7/battery_powered.dart';

void main() {
  List<Device> devices = [
    SmartLamp("Living Room Lamp"),
    SmartSpeaker("JBL Speaker"),
    SmartThermostat("Hall Thermostat"),
  ];
for (Device device in devices) {
  device.showInfo();
  device.turnOn();

  if (device is Adjustable) {
    (device as Adjustable).increase();
  }

  if (device is BatteryPowered) {
    (device as BatteryPowered).showBattery();
  }

  print("");
}

print("All devices processed.");
}