import 'package:flutter/material.dart';

import '../../../models/activity.model.dart';

class TripActivityList extends StatelessWidget {
  const TripActivityList({
    super.key,
    required this.activities,
    required this.onDelete,
  });

  final List<Activity> activities;
  final ValueChanged<String> onDelete;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: activities.length,
      itemBuilder: (context, index) {
        final activity = activities[index];
        final activityId = activity.id;

        return Card(
          child: ListTile(
            leading: CircleAvatar(backgroundImage: AssetImage(activity.image)),
            title: Text(activity.name),
            trailing: IconButton(
              tooltip: 'Retirer ${activity.name} du voyage',
              icon: Icon(
                Icons.delete,
                color: Theme.of(context).colorScheme.error,
              ),
              onPressed: activityId == null ? null : () => onDelete(activityId),
            ),
          ),
        );
      },
    );
  }
}
