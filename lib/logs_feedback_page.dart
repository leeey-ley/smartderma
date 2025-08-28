import 'package:flutter/material.dart';

// -------------------------------------------------------------------------
// Data Models
// -------------------------------------------------------------------------
enum ViewType { logs, feedback }

class FeedbackItem {
  final String user;
  final String subject;
  final String message;
  final String date;

  const FeedbackItem({
    required this.user,
    required this.subject,
    required this.message,
    required this.date,
  });
}

// -------------------------------------------------------------------------
// Main Logs and Feedback Page
// -------------------------------------------------------------------------
class LogsFeedbackPage extends StatefulWidget {
  const LogsFeedbackPage({super.key});

  @override
  State<LogsFeedbackPage> createState() => _LogsFeedbackPageState();
}

class _LogsFeedbackPageState extends State<LogsFeedbackPage> {
  ViewType _currentView = ViewType.logs;

  // Dummy data for logs
  final List<Map<String, String>> logs = const [
    {'date': '2025-08-07', 'log': 'User Jared submitted feedback.'},
    {'date': '2025-08-06', 'log': 'Scan result added for Renz.'},
    {'date': '2025-08-03', 'log': 'Rechelle updated profile.'},
  ];

  // Dummy data for feedback
  final List<FeedbackItem> feedbackItems = const [
    FeedbackItem(
      user: 'Jared Concengco',
      subject: 'App performance issue',
      message: 'The app is very slow when uploading images. It often crashes.',
      date: '2025-08-11',
    ),
    FeedbackItem(
      user: 'Renz Ami',
      subject: 'New feature suggestion',
      message: 'It would be great to have a feature to save scan results locally.',
      date: '2025-08-09',
    ),
    FeedbackItem(
      user: 'Rechelle Cabaltera',
      subject: 'Typo in Disease Info',
      message: 'Found a typo on the "Psoriasis" disease page. Please check the spelling.',
      date: '2025-08-08',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final screenW = MediaQuery.of(context).size.width;
    final isSmallScreen = screenW < 600; // phones vs tablets

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Logs / Feedback 📋',
          style: TextStyle(
            fontSize: isSmallScreen ? 20 : 24,
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
        ),
        const SizedBox(height: 20),

        // Buttons Row (responsive)
        Row(
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  setState(() {
                    _currentView = ViewType.logs;
                  });
                },
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: isSmallScreen ? 12 : 16),
                  backgroundColor: _currentView == ViewType.logs
                      ? Colors.teal
                      : Colors.grey[200],
                  foregroundColor:
                      _currentView == ViewType.logs ? Colors.white : Colors.black,
                ),
                child: Text(
                  'Logs',
                  style: TextStyle(fontSize: isSmallScreen ? 14 : 16),
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: ElevatedButton(
                onPressed: () {
                  setState(() {
                    _currentView = ViewType.feedback;
                  });
                },
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: isSmallScreen ? 12 : 16),
                  backgroundColor: _currentView == ViewType.feedback
                      ? Colors.teal
                      : Colors.grey[200],
                  foregroundColor:
                      _currentView == ViewType.feedback ? Colors.white : Colors.black,
                ),
                child: Text(
                  'Feedback',
                  style: TextStyle(fontSize: isSmallScreen ? 14 : 16),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),

        // Responsive content
        Expanded(
          child: _currentView == ViewType.logs
              ? _buildLogsList(isSmallScreen)
              : _buildFeedbackList(context, isSmallScreen),
        ),
      ],
    );
  }

  // Logs List
  Widget _buildLogsList(bool isSmallScreen) {
    return ListView.builder(
      itemCount: logs.length,
      itemBuilder: (context, index) {
        final log = logs[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: ListTile(
            leading: const Icon(Icons.event_note, color: Colors.teal),
            title: Text(
              log['log'] ?? '',
              style: TextStyle(fontSize: isSmallScreen ? 14 : 16),
            ),
            subtitle: Text(
              'Date: ${log['date']}',
              style: TextStyle(fontSize: isSmallScreen ? 12 : 14),
            ),
          ),
        );
      },
    );
  }

  // Feedback List
  Widget _buildFeedbackList(BuildContext context, bool isSmallScreen) {
    return ListView.builder(
      itemCount: feedbackItems.length,
      itemBuilder: (context, index) {
        final feedback = feedbackItems[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          child: ListTile(
            leading: const Icon(Icons.feedback, color: Colors.teal),
            title: Text(
              'From: ${feedback.user}',
              style: TextStyle(fontSize: isSmallScreen ? 14 : 16),
            ),
            subtitle: Text(
              'Subject: ${feedback.subject}',
              style: TextStyle(fontSize: isSmallScreen ? 12 : 14),
            ),
            trailing: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        FeedbackDetailScreen(feedback: feedback),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(
                  horizontal: isSmallScreen ? 12 : 16,
                  vertical: isSmallScreen ? 8 : 10,
                ),
              ),
              child: Text(
                'View',
                style: TextStyle(fontSize: isSmallScreen ? 12 : 14),
              ),
            ),
          ),
        );
      },
    );
  }
}

// -------------------------------------------------------------------------
// Feedback Detail Screen
// -------------------------------------------------------------------------
class FeedbackDetailScreen extends StatelessWidget {
  final FeedbackItem feedback;

  const FeedbackDetailScreen({super.key, required this.feedback});

  @override
  Widget build(BuildContext context) {
    final screenW = MediaQuery.of(context).size.width;
    final isSmallScreen = screenW < 600;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Feedback from ${feedback.user}',
          style: TextStyle(fontSize: isSmallScreen ? 16 : 20),
        ),
        backgroundColor: Colors.teal,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Subject: ${feedback.subject}',
              style: TextStyle(
                fontSize: isSmallScreen ? 18 : 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Date: ${feedback.date}',
              style: TextStyle(
                fontSize: isSmallScreen ? 12 : 14,
                color: Colors.grey,
              ),
            ),
            const Divider(),
            Text(
              feedback.message,
              style: TextStyle(fontSize: isSmallScreen ? 14 : 16),
            ),
          ],
        ),
      ),
    );
  }
}
