import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final MapController mapController = MapController();
  final TextEditingController searchController = TextEditingController();

  final String apiKey =
      "eyJvcmciOiI1YjNjZTM1OTc4NTExMTAwMDFjZjYyNDgiLCJpZCI6ImU4YzMxMDljN2M3YjRiNzhhOTQ2N2ZlNjU1NjU4ODgxIiwiaCI6Im11cm11cjY0In0=";

  LatLng userLocation = LatLng(12.9716, 77.5946);
  LatLng? destination;

  String destinationName = "";
  List<LatLng> routePoints = [];

  @override
  void initState() {
    super.initState();
    getCurrentLocation();
  }

  Future<void> getCurrentLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();

    if (!serviceEnabled) {
      return;
    }

    LocationPermission permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();

      if (permission == LocationPermission.denied) {
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return;
    }

    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    setState(() {
      userLocation = LatLng(
        position.latitude,
        position.longitude,
      );
    });

    mapController.move(userLocation, 15);
  }

  Future<void> searchPlace() async {
    final query = searchController.text.trim();

    if (query.isEmpty) return;

    final url = Uri.parse(
      "https://nominatim.openstreetmap.org/search?q=$query&format=json&limit=1",
    );

    final response = await http.get(
      url,
      headers: {
        "User-Agent": "ai_tourism_guide_app",
      },
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      if (data.isNotEmpty) {
        final lat = double.parse(data[0]["lat"]);
        final lon = double.parse(data[0]["lon"]);

        setState(() {
          destination = LatLng(lat, lon);
          destinationName = data[0]["display_name"] ?? query;
          routePoints.clear();
        });

        mapController.move(destination!, 15);

        await getRoute();
      }
    }
  }

  Future<void> getRoute() async {
    if (destination == null) return;

    final response = await http.get(
      Uri.parse(
        "https://api.openrouteservice.org/v2/directions/driving-car"
        "?api_key=$apiKey"
        "&start=${userLocation.longitude},${userLocation.latitude}"
        "&end=${destination!.longitude},${destination!.latitude}",
      ),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      final coordinates =
          data["features"][0]["geometry"]["coordinates"];

      final points = coordinates
          .map<LatLng>((point) => LatLng(point[1], point[0]))
          .toList();

      setState(() {
        routePoints = points;
      });
    }
  }

  void zoomIn() {
    mapController.move(
      mapController.camera.center,
      mapController.camera.zoom + 1,
    );
  }

  void zoomOut() {
    mapController.move(
      mapController.camera.center,
      mapController.camera.zoom - 1,
    );
  }

  void goToCurrentLocation() {
    getCurrentLocation();
  }

  void clearDestination() {
    setState(() {
      destination = null;
      destinationName = "";
      routePoints.clear();
      searchController.clear();
    });

    mapController.move(userLocation, 15);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          FlutterMap(
            mapController: mapController,
            options: MapOptions(
              initialCenter: userLocation,
              initialZoom: 13,
            ),
            children: [
              TileLayer(
                urlTemplate:
                    "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
                userAgentPackageName:
                    "com.example.ai_tourism_guide",
              ),

              if (routePoints.isNotEmpty)
                PolylineLayer(
                  polylines: [
                    Polyline(
                      points: routePoints,
                      strokeWidth: 6,
                      color: Colors.blue,
                    ),
                  ],
                ),

              MarkerLayer(
                markers: [
                  Marker(
                    point: userLocation,
                    width: 70,
                    height: 70,
                    child: const Icon(
                      Icons.my_location,
                      color: Colors.blue,
                      size: 36,
                    ),
                  ),

                  if (destination != null)
                    Marker(
                      point: destination!,
                      width: 80,
                      height: 80,
                      child: const Icon(
                        Icons.location_pin,
                        color: Colors.red,
                        size: 48,
                      ),
                    ),
                ],
              ),
            ],
          ),

          Positioned(
            top: 45,
            left: 15,
            right: 15,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(28),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.25),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  const Icon(Icons.menu, color: Colors.black54),

                  const SizedBox(width: 10),

                  Expanded(
                    child: TextField(
                      controller: searchController,
                      style: const TextStyle(color: Colors.black),
                      decoration: const InputDecoration(
                        hintText: "Search here",
                        hintStyle: TextStyle(color: Colors.black54),
                        border: InputBorder.none,
                      ),
                      onSubmitted: (_) => searchPlace(),
                    ),
                  ),

                  IconButton(
                    onPressed: searchPlace,
                    icon: const Icon(
                      Icons.search,
                      color: Colors.blue,
                    ),
                  ),
                ],
              ),
            ),
          ),

          Positioned(
            right: 15,
            bottom: destination == null ? 110 : 240,
            child: FloatingActionButton(
              heroTag: "currentLocation",
              backgroundColor: Colors.white,
              onPressed: goToCurrentLocation,
              child: const Icon(
                Icons.my_location,
                color: Colors.blue,
              ),
            ),
          ),

          Positioned(
            right: 15,
            bottom: destination == null ? 180 : 310,
            child: Column(
              children: [
                FloatingActionButton(
                  heroTag: "zoomIn",
                  mini: true,
                  backgroundColor: Colors.white,
                  onPressed: zoomIn,
                  child: const Icon(
                    Icons.add,
                    color: Colors.black,
                  ),
                ),

                const SizedBox(height: 10),

                FloatingActionButton(
                  heroTag: "zoomOut",
                  mini: true,
                  backgroundColor: Colors.white,
                  onPressed: zoomOut,
                  child: const Icon(
                    Icons.remove,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),

          if (destination != null)
            Positioned(
              left: 15,
              right: 15,
              bottom: 20,
              child: Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(22),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.25),
                      blurRadius: 12,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Destination",
                      style: TextStyle(
                        color: Colors.black54,
                        fontSize: 14,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      destinationName,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 15),

                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: getRoute,
                            icon: const Icon(Icons.directions),
                            label: const Text("Directions"),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue,
                              foregroundColor: Colors.white,
                              padding:
                                  const EdgeInsets.symmetric(
                                vertical: 14,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(15),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(width: 10),

                        ElevatedButton(
                          onPressed: clearDestination,
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                Colors.grey.shade200,
                            foregroundColor: Colors.black,
                            padding:
                                const EdgeInsets.symmetric(
                              vertical: 14,
                              horizontal: 18,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(15),
                            ),
                          ),
                          child: const Text("Clear"),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}