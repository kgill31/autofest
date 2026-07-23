import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/vehicle_model.dart';

class VehicleService{
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  CollectionReference get _vehiclesCollection => _firestore.collection('vehicles');

  Future<void> addVehicle(VehicleModel vehicle) async {
    await _vehiclesCollection
        .doc(vehicle.vehicleId)
        .set(vehicle.toMap());
  }

  Stream<List<VehicleModel>> getAllVehicles() {    // Stream of all vehicles .It establishes a live pipeline.
    return _vehiclesCollection                 //speaks directly to Firestore.It asks for the "vehicles" collection.
        .orderBy('createdAt', descending: true) // sorts them by the creation date
        .snapshots()           // turns it into a live stream. Every time the database changes, this emits a QuerySnapshot
        .map((snapshot){   // maps the QuerySnapshot to a list of VehicleModel objects.
          return snapshot.docs.map((doc){  //snapshot.docs is a physical List of all the document blocks currently in Firestore. In Dart, calling .map() on a List means: "Loop through every item (doc) in this list, change it into something else, and give me a new list."
            return VehicleModel.fromMap(  //feed both into your custom VehicleModel.fromMap() constructor to build a clean, typed Dart object.
                doc.data() as Map<String, dynamic>, // doc.data() gives us the raw database fields,
                doc.id);  // doc.id grabs the actual document ID string from Firestore.
          }).toList();
    });
  }

  Future<VehicleModel?> getVehicleById(String vehicleId) async{
    final document = await _vehiclesCollection.doc(vehicleId).get();
    if (!document.exists || document.data() == null) {
      return null;
    }
    return VehicleModel.fromMap(
      document.data() as Map<String, dynamic>,
      document.id,
    );
  }

  Future<void> updateVehicle(VehicleModel vehicle) async {
    await _vehiclesCollection
        .doc(vehicle.vehicleId)
        .update(vehicle.toMap());
  }

  Future<void> deleteVehicle(String vehicleId) async {
    await _vehiclesCollection
        .doc(vehicleId)
        .delete();
  }

}