import 'package:flutter/material.dart';
import '../utils/constants.dart';
import '../models/online_class.dart';
import '../services/mock_data_service.dart';
import 'package:intl/intl.dart';

class OnlineClassesScreen extends StatelessWidget {
  const OnlineClassesScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final List<OnlineClass> classes = MockDataService().getOnlineClasses();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Online Classes', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const BackButton(color: AppColors.textPrimary),
      ),
      body: ListView.separated(
        itemCount: classes.length,
        padding: const EdgeInsets.all(20.0),
        separatorBuilder: (context, index) => const SizedBox(height: 16),
        itemBuilder: (context, index) {
          final onlineClass = classes[index];
          return Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                 BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  offset: const Offset(0, 4),
                  blurRadius: 10,
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Thumbnail / Header
Container(
  height: 120,
  decoration: const BoxDecoration(
    borderRadius: BorderRadius.vertical(
      top: Radius.circular(20),
    ),
  ),
  child: ClipRRect(
    borderRadius: const BorderRadius.vertical(
      top: Radius.circular(20),
    ),
    child: Stack(
      fit: StackFit.expand,
      children: [
        Image.network(
          'https://www.classcentral.com/report/wp-content/uploads/2022/04/Physics-Free-Online-Courses.png',
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Colors.indigo.shade300,
                    Colors.indigo.shade100,
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
            );
          },
        ),

        // Play Icon Overlay
        Center(
          child: Icon(
            Icons.play_circle_fill_rounded,
            size: 48,
            color: Colors.white.withOpacity(0.8),
          ),
        ),
      ],
    ),
  ),
)
,
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: AppColors.secondary.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              onlineClass.subject.toUpperCase(),
                              style: const TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                color: AppColors.secondaryVariant,
                              ),
                            ),
                          ),
                          Text(
                            DateFormat('MMM d, h:mm a').format(onlineClass.startTime),
                            style: TextStyle(
                              fontSize: 12,
                              color: AppColors.textSecondary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        onlineClass.title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'with ${onlineClass.instructor}',
                        style: TextStyle(
                          fontSize: 14,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Joining ${onlineClass.title}...')),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: const Text('Join Class'),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
