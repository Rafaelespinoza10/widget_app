import 'package:flutter/material.dart';

class UiControlsScreen extends StatelessWidget {
  static const String name = 'ui_controls_screen';

  const UiControlsScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('UI Controls')),
      body: _UIControlsView(),
    );
  }
}

class _UIControlsView extends StatefulWidget {
  const _UIControlsView();

  @override
  State<_UIControlsView> createState() => _UIControlsViewState();
}

enum Transportation { car, plane, boat, bicycle, motorcycle }

class _UIControlsViewState extends State<_UIControlsView> {
  bool isDeveloperMode = true;
  Transportation selectedTransportation = Transportation.car;
  bool wantsBreakfast = false;
  bool wantsLunch = false;
  bool wantsDinner = false;

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const ClampingScrollPhysics(),
      children: [
        SwitchListTile(
          title: Text('Developer Mode'),
          subtitle: Text('Aditionals controls'),
          value: isDeveloperMode,
          onChanged: (value) => setState(() {
            isDeveloperMode = !isDeveloperMode;
          }),
        ),

        ExpansionTile(
          title: Text('Transportation'),
          subtitle: Text('$selectedTransportation'),
          initiallyExpanded: false,
          children: [
            RadioListTile(
              title: Text('Car'),
              subtitle: Text('Transportation by car'),
              value: Transportation.car,
              groupValue: selectedTransportation,
              onChanged: (value) => setState(() {
                selectedTransportation = Transportation.car;
              }),
            ),
            RadioListTile(
              title: Text('Plane'),
              subtitle: Text('Transportation by plane'),
              value: Transportation.plane,
              groupValue: selectedTransportation,
              onChanged: (value) => setState(() {
                selectedTransportation = Transportation.plane;
              }),
            ),
            RadioListTile(
              title: Text('Boat'),
              subtitle: Text('Transportation by boat'),
              value: Transportation.boat,
              groupValue: selectedTransportation,
              onChanged: (value) => setState(() {
                selectedTransportation = Transportation.boat;
              }),
            ),
            RadioListTile(
              title: Text('Bicycle'),
              subtitle: Text('Transportation by bicycle'),
              value: Transportation.bicycle,
              groupValue: selectedTransportation,
              onChanged: (value) => setState(() {
                selectedTransportation = Transportation.bicycle;
              }),
            ),
            RadioListTile(
              title: Text('Motorcycle'),
              subtitle: Text('Transportation by motorcycle'),
              value: Transportation.motorcycle,
              groupValue: selectedTransportation,
              onChanged: (value) => setState(() {
                selectedTransportation = Transportation.motorcycle;
              }),
            ),
          ],
        ),
        CheckboxListTile(
          title: Text('Wants breakfast'),
          subtitle: Text('Select if you want breakfast'),
          value: wantsBreakfast,
          onChanged: (value) => setState((){
            wantsBreakfast = !wantsBreakfast;
          }),
        ),
        CheckboxListTile(
          title: Text('Wants lunch'),
          subtitle: Text('Select if you want lunch'),
          value: wantsLunch,
          onChanged: (value) => setState((){
            wantsLunch = !wantsLunch;
          }),
        ),
        CheckboxListTile(
          title: Text('Wants dinner'),
          subtitle: Text('Select if you want dinner'),
          value: wantsDinner,
          onChanged: (value) => setState((){
            wantsDinner = !wantsDinner;
          }),
        ),
      ],

    );
  }
}
