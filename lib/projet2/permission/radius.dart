// screens/location_radius_filter.dart
import 'package:blood_bank_logo/projet2/permission/location_help.dart';
import 'package:blood_bank_logo/projet2/permission/location_mat_serv.dart';
import 'package:flutter/material.dart';


class RadiusDonorSearchScreen extends StatefulWidget {
  @override
  State<RadiusDonorSearchScreen> createState() =>
      _RadiusDonorSearchScreenState();
}

class _RadiusDonorSearchScreenState extends State<RadiusDonorSearchScreen> {
  final _service = LocationMatchingService();
  String bloodGroup = "O+";
  double radius = 5;
  List<Map<String, dynamic>> donors = [];
  bool loading = false;

  Future<void> findDonors() async {
    setState(() => loading = true);

    final pos = await LocationHelper.getCurrentLocation();
    if (pos == null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Location permission required")));
      setState(() => loading = false);
      return;
    }

    donors = await _service.donorsWithinRadius(
      userLat: pos.latitude,
      userLng: pos.longitude,
      bloodGroup: bloodGroup,
      radiusKm: radius,
    );

    setState(() => loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Nearby Donors (Radius Filter)")),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            DropdownButtonFormField(
              value: bloodGroup,
              items: ["A+","A-","B+","B-","O+","O-","AB+","AB-"]
                  .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                  .toList(),
              onChanged: (v) => bloodGroup = v!,
            ),

            Slider(
              value: radius,
              min: 1,
              max: 50,
              divisions: 49,
              label: "${radius.toStringAsFixed(0)} km",
              onChanged: (v) => setState(() => radius = v),
            ),

            ElevatedButton(
              onPressed: findDonors,
              child: Text("Search Within ${radius.toStringAsFixed(0)} km"),
            ),

            SizedBox(height: 12),

            if (loading) CircularProgressIndicator(),

            if (!loading)
              Expanded(
                child: donors.isEmpty
                    ? Center(child: Text("No donors found in radius"))
                    : ListView.builder(
                        itemCount: donors.length,
                        itemBuilder: (_, i) {
                          final d = donors[i];
                          return ListTile(
                            title: Text("${d["name"] ?? "Donor"}"),
                            subtitle: Text(
                              "Blood: ${d["bloodGroup"]} • "
                              "Distance: ${d["distanceKm"].toStringAsFixed(2)} km",
                            ),
                          );
                        },
                      ),
              )
          ],
        ),
      ),
    );
  }
}
