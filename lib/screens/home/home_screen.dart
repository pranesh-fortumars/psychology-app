
import 'package:flutter/material.dart';
import 'package:clarity_mind/data/dummy_data.dart';
import 'package:clarity_mind/screens/home/widgets/featured_therapist_card.dart';
import 'package:clarity_mind/screens/home/widgets/upcoming_appointment_card.dart';
import 'package:clarity_mind/screens/home/widgets/welcome_banner.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          const WelcomeBanner(),
          const SizedBox(height: 24.0),
          UpcomingAppointmentCard(
            appointment: dummyAppointments[0],
            therapist: dummyTherapists.firstWhere(
              (therapist) => therapist.id == dummyAppointments[0].therapistId,
            ),
          ),
          const SizedBox(height: 24.0),
          Text(
            'Featured Therapists',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
          ),
          const SizedBox(height: 16.0),
          SizedBox(
            height: 250,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: dummyTherapists.length,
              itemBuilder: (context, index) {
                return SizedBox(
                  width: 200,
                  child: FeaturedTherapistCard(
                    therapist: dummyTherapists[index],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
