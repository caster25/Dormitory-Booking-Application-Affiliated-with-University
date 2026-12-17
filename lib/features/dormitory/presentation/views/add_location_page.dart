import 'package:dorm_app/core/l10n/l10n.dart';
import 'package:dorm_app/features/dormitory/presentation/views/edit_location_page.dart';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class AddLocation extends StatefulWidget {
  final Function(LatLng) onLocationChanged;
  final LatLng? initialLocation;

  const AddLocation({
    super.key,
    required this.onLocationChanged,
    this.initialLocation,
  });

  @override
  State<AddLocation> createState() => _AddLocationState();
}

class _AddLocationState extends State<AddLocation> {
  LatLng? _currentLocation;
  bool _isLocationServiceEnabled = false;
  bool _isLocationPermissionGranted = false;

  @override
  void initState() {
    super.initState();
    _checkLocationPermission();
  }
  Future<void> _checkLocationPermission() async {
    _isLocationServiceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!mounted) return;
    if (!_isLocationServiceEnabled) {
      _showLocationServiceDisabledDialog();
      return;
    }
    LocationPermission permission = await Geolocator.checkPermission();
    if (!mounted) return;
    if (permission == LocationPermission.denied) {
      bool userAccepted = await _showPermissionDialog();
      if (userAccepted) {
        permission = await Geolocator.requestPermission();
      }
    }

    if (!mounted) return;
    if (permission == LocationPermission.deniedForever) {
      await _showPermissionDeniedForeverDialog();
      return;
    }

    setState(() {
      _isLocationPermissionGranted =
          permission == LocationPermission.whileInUse ||
              permission == LocationPermission.always;
    });

    if (_isLocationPermissionGranted) {
      final current = await _getCurrentLocation();
      if (!mounted) return;
      setState(() => _currentLocation = current);
    }
  }

  Future<void> _showLocationServiceDisabledDialog() async {
    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(context.l10n.locationServiceDisabledTitle),
        content: Text(context.l10n.locationServiceDisabledMessage),
        actions: [
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            child: Text(context.l10n.commonClose),
          ),
        ],
      ),
    );
  }

  Future<bool> _showPermissionDialog() async {
    return await showDialog<bool>(
          context: context,
          builder: (context) => AlertDialog(
            title: Text(context.l10n.locationPermissionTitle),
            content: Text(context.l10n.locationPermissionMessage),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: Text(context.l10n.locationDeny),
              ),
              ElevatedButton(
                onPressed: () => Navigator.pop(context, true),
                child: Text(context.l10n.locationAllow),
              ),
            ],
          ),
        ) ??
        false;
  }

  Future<void> _showPermissionDeniedForeverDialog() async {
    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(context.l10n.locationDeniedForeverTitle),
        content: Text(context.l10n.locationDeniedForeverMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(context.l10n.commonClose),
          ),
          ElevatedButton(
            onPressed: () => Geolocator.openAppSettings(),
            child: Text(context.l10n.locationOpenSettings),
          ),
        ],
      ),
    );
  }

  Future<LatLng> _getCurrentLocation() async {
    Position position = await Geolocator.getCurrentPosition();
    return LatLng(position.latitude, position.longitude);
  }

  Future<void> _navigateToEditLocation(BuildContext context) async {
    final newLocation = await Navigator.push<LatLng>(
      context,
      MaterialPageRoute(
        builder: (context) =>
            EditLocationScreen(
                initialLocation: _currentLocation ??
                    widget.initialLocation ??
                    const LatLng(0, 0)),
      ),
    );
    if (newLocation != null) {
      widget.onLocationChanged(newLocation);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: _isLocationPermissionGranted
          ? () {
              _navigateToEditLocation(context);
            }
          : () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(context.l10n.locationPermissionRequired)),
              );
            },
      child: Text(context.l10n.editPin),
    );
  }
}