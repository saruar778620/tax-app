import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/constants/app_colors.dart';
import '../models/tax_services_models.dart';

class IrsOfficeMap extends StatelessWidget {
  const IrsOfficeMap({
    super.key,
    required this.offices,
    required this.onOfficeTap,
  });

  final List<IrsOfficeModel> offices;
  final ValueChanged<IrsOfficeModel> onOfficeTap;

  @override
  Widget build(BuildContext context) {
    final locatedOffices = offices
        .where((office) => office.latitude != null && office.longitude != null)
        .toList();
    final firstOffice = locatedOffices.isEmpty ? null : locatedOffices.first;
    final points = locatedOffices
        .map((office) => LatLng(office.latitude!, office.longitude!))
        .toList();
    final hasDistinctLocations =
        points.length > 1 &&
        points
            .skip(1)
            .any(
              (point) =>
                  point.latitude != points.first.latitude ||
                  point.longitude != points.first.longitude,
            );
    final center = firstOffice != null
        ? LatLng(firstOffice.latitude!, firstOffice.longitude!)
        : const LatLng(39.8283, -98.5795);
    final markers = <Marker>[
      for (final office in locatedOffices)
        Marker(
          point: LatLng(office.latitude!, office.longitude!),
          width: 42,
          height: 48,
          child: Tooltip(
            message: office.name,
            child: InkWell(
              onTap: () => onOfficeTap(office),
              child: const Icon(
                Icons.location_on,
                color: AppColors.error,
                size: 38,
              ),
            ),
          ),
        ),
    ];

    return FlutterMap(
      options: MapOptions(
        initialCenter: center,
        initialZoom: firstOffice != null ? 10 : 4,
        initialCameraFit: hasDistinctLocations
            ? CameraFit.coordinates(
                coordinates: points,
                padding: const EdgeInsets.all(36),
                maxZoom: 10,
              )
            : null,
      ),
      children: [
        TileLayer(
          urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
          userAgentPackageName: 'com.example.tax_app',
        ),
        MarkerLayer(markers: markers),
        SimpleAttributionLayer.singleLink(
          text: '© OpenStreetMap contributors',
          onTap: () => launchUrl(
            Uri.https('www.openstreetmap.org', '/copyright'),
            mode: LaunchMode.externalApplication,
          ),
        ),
      ],
    );
  }
}
