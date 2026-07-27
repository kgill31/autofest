import 'dart:async';

import 'package:flutter/material.dart';

import '../models/vehicle_model.dart';
import '../services/vehicle_service.dart';

class VehicleProvider extends ChangeNotifier {
  final VehicleService _vehicleService = VehicleService();

  List<VehicleModel> _vehicles = [];

  bool _isLoading = false;
  String? _errorMessage;

  StreamSubscription<List<VehicleModel>>? _vehicleSubscription;

  List<VehicleModel> get vehicles => _vehicles;

  bool get isLoading => _isLoading;

  String? get errorMessage => _errorMessage;

  void startListening() {
    _vehicleSubscription?.cancel();

    _vehicleSubscription =
        _vehicleService.getAllVehicles().listen((vehicleList) {
          _vehicles = vehicleList;
          notifyListeners();
        });
  }

  Future<void> addVehicle(VehicleModel vehicle) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await _vehicleService.addVehicle(vehicle);
    } catch (e) {
      _errorMessage = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> updateVehicle(VehicleModel vehicle) async {
    await _vehicleService.updateVehicle(vehicle);
  }

  Future<void> deleteVehicle(String vehicleId) async {
    await _vehicleService.deleteVehicle(vehicleId);
  }

  @override
  void dispose() {
    _vehicleSubscription?.cancel();
    super.dispose();
  }
}
// Future<void> getAllVehicles()async{
// _isLoading = true;
// _errorMessage = null;
// notifyListeners();
//
// try{
//   _vehicleService.getAllVehicles().listen((vehicleList){
//     _vehicles = vehicleList;
//     notifyListeners();
//   });
// }catch(e){
//   _errorMessage = e.toString();
//   }
// _isLoading =false;
// notifyListeners();
// }
//
// Future<void> addVehicle(VehicleModel vehicle) async {
//   _isLoading = true;
//   _errorMessage = null;
//   notifyListeners();
//
//   try{
//     await ;_vehicleService.addVehicle(vehicle)
//   }catch(e){
//     _errorMessage = e.toString();
//   }
//   _isLoading = false;
//   notifyListeners();
//   }