import 'package:flutter/material.dart';

import '../../models/activity.model.dart';
import '../../models/trip.model.dart';
import '../../widgets/data.dart';
import 'toggle_activity.dart';
import 'widgets/activity_list.dart';
import 'widgets/responsive_travel_layout.dart';
import 'widgets/trip_activity_list.dart';
import 'widgets/trip_overview.dart';

class City extends StatefulWidget {
  const City({super.key});

  @override
  State<City> createState() => _CityState();
}

class _CityState extends State<City> {
  late Trip mytrip;
  late List<Activity> activities;

  late int _selectedIndex;

  @override
  void initState() {
    super.initState();
    mytrip = Trip(activities: [], city: 'Paris', date: null);
    _selectedIndex = 0;
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    activities = Data.of(context).activities;
  }

  void _selectDestination(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  List<Activity> get tripActivities {
    return activities.where((activity) {
      final activityId = activity.id;
      return activityId != null && mytrip.activities.contains(activityId);
    }).toList();
  }

  Future<void> setDate() async {
    final DateTime today = DateUtils.dateOnly(DateTime.now());
    final DateTime lastDate = DateTime(today.year + 2, 12, 31);
    final DateTime? currentTripDate = mytrip.date;
    final DateTime? normalizedTripDate = currentTripDate == null
        ? null
        : DateUtils.dateOnly(currentTripDate);
    final DateTime initialDate =
        normalizedTripDate == null ||
            normalizedTripDate.isBefore(today) ||
            normalizedTripDate.isAfter(lastDate)
        ? today
        : normalizedTripDate;

    final DateTime? selectedDate = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: today,
      lastDate: lastDate,
    );
    if (!mounted || selectedDate == null) return;

    setState(() {
      mytrip.date = selectedDate;
    });
  }

  void toggleActivity(String activityId) {
    setState(() {
      toggleActivityId(mytrip.activities, activityId);
    });
  }

  void deleteTripActivity(String id) {
    setState(() {
      mytrip.activities.remove(id);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.chevron_left),
        title: const Text('Organisation du voyage'),
        actions: const <Widget>[Icon(Icons.more_vert)],
      ),
      body: ResponsiveTravelLayout(
        summary: TripOverview(mytrip: mytrip, setDate: setDate),
        activities: _selectedIndex == 0
            ? ActivityList(
                activities: activities,
                selectedActivityIds: mytrip.activities,
                onToggle: toggleActivity,
              )
            : TripActivityList(
                activities: tripActivities,
                onDelete: deleteTripActivity,
              ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _selectDestination,
        selectedItemColor: Theme.of(context).colorScheme.primary,
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.map), label: 'Découverte'),
          BottomNavigationBarItem(
            icon: Icon(Icons.stars),
            label: 'Mes activités',
          ),
        ],
      ),
    );
  }
}
