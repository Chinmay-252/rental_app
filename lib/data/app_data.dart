import '../models/property_model.dart';

class AppData {
  static List<PropertyModel> properties = [];

  static List<PropertyModel> savedProperties = [];

  static List<Function()> listeners = [];

  static void addListener(Function() listener) {
    listeners.add(listener);
  }

  static void removeListener(Function() listener) {
    listeners.remove(listener);
  }

  static void notify() {
    for (var listener in listeners) {
      listener();
    }
  }


  static void addProperty(PropertyModel property) {

    properties.insert(0, property);

    notify();
  }


  static void updateProperty(PropertyModel updated) {

    final index = properties.indexWhere(
      (p)=>p.id == updated.id
    );

    if(index != -1){

      properties[index] = updated;

    }

    notify();
  }


  static void deleteProperty(String id){

    properties.removeWhere(
      (p)=>p.id == id
    );

    savedProperties.removeWhere(
      (p)=>p.id == id
    );

    notify();
  }

}