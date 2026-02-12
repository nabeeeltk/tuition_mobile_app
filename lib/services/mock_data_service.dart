import '../models/online_class.dart';
import '../models/exam.dart';
import '../models/meeting.dart';

class MockDataService {
  List<OnlineClass> getOnlineClasses() {
    return [
      OnlineClass(
        id: '1',
        title: 'Calculus I - Limits',
        subject: 'Mathematics',
        instructor: 'Mr. Smith',
        startTime: DateTime.now().add(const Duration(hours: 1)),
        videoUrl: 'https://example.com/class1',
      ),
      OnlineClass(
        id: '2',
        title: 'Physics - Newton\'s Laws',
        subject: 'Physics',
        instructor: 'Ms. Johnson',
        startTime: DateTime.now().add(const Duration(days: 1)),
        videoUrl: 'https://example.com/class2',
      ),
      OnlineClass(
        id: '3',
        title: 'Chemistry - Periodic Table',
        subject: 'Chemistry',
        instructor: 'Dr. Brown',
        startTime: DateTime.now().add(const Duration(days: 2)),
        videoUrl: 'https://example.com/class3',
      ),
    ];
  }
  
  List<Exam> getExams() {
    return [
      Exam(
        id: '1',
        title: 'Mid-term Mathematics',
        subject: 'Mathematics',
        durationMinutes: 60,
        questions: [
          Question(
            id: 'q1',
            text: 'What is 2 + 2?',
            options: ['3', '4', '5', '6'],
            correctOptionIndex: 1,
          ),
          Question(
            id: 'q2',
            text: 'What is the derivative of x^2?',
            options: ['x', '2x', 'x^2', '2'],
            correctOptionIndex: 1,
          ),
        ],
      ),
       Exam(
        id: '2',
        title: 'Physics Quiz 1',
        subject: 'Physics',
        durationMinutes: 30,
        questions: [
          Question(
            id: 'q1',
            text: 'Force = Mass x ?',
            options: ['Velocity', 'Acceleration', 'Time', 'Distance'],
            correctOptionIndex: 1,
          ),
        ],
      ),
    ];
  }
  List<Meeting> getMeetings() {
    return [
      Meeting(
        id: '1',
        title: 'Project Discussion',
        description: 'Discussing the final year project requirements.',
        startTime: DateTime.now().add(const Duration(hours: 4)),
        joinUrl: 'https://meet.google.com/abc-defg-hij',
      ),
      Meeting(
        id: '2',
        title: 'Parent-Teacher Meeting',
        description: 'Monthly progress review.',
        startTime: DateTime.now().add(const Duration(days: 3, hours: 2)),
        joinUrl: 'https://meet.google.com/xyz-uvwx-yza',
      ),
    ];
  }

}
