import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../utils/location_services.dart';

class GoogleMapView extends StatefulWidget {
  const GoogleMapView({super.key});

  @override
  State<GoogleMapView> createState() => _GoogleMapViewState();
}

class _GoogleMapViewState extends State<GoogleMapView> {
  late CameraPosition initialCameraPosition;
  late LocationService locationService;
  late GoogleMapController googleMapController;

  Set<Marker> markers = {};

  @override
  void initState() {
    initialCameraPosition = const CameraPosition(target: LatLng(0, 0));
    locationService = LocationService();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GoogleMap(
        markers: markers,
        onMapCreated: (controller) {
          googleMapController = controller;
          updateCurrentLocation();
        },
        initialCameraPosition: initialCameraPosition,
        //  zoomControlsEnabled: false,
      ),
    );
  }

  void updateCurrentLocation() async {
    try {
      var locationData = await locationService.getLocation();
      var currentLatLong = LatLng(
        locationData.latitude!,
        locationData.longitude!,
      );
      CameraPosition currentCameraPosition = CameraPosition(
        target: currentLatLong,
        zoom: 15,
      );

      googleMapController.animateCamera(
        CameraUpdate.newCameraPosition(currentCameraPosition),
      );
      Marker myLocationMarker = Marker(markerId: MarkerId('0'),position: currentLatLong);
      markers.add(myLocationMarker);
      setState(() {

      });
    } on LocationServiceException catch (e) {
      // TODO
    } on LocationPermissionException catch (e) {
      ///todo
    } catch (e) {
      ///todo
    }
  }
}
