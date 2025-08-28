import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart'; // ✅ For formatting date/time

class UserProfilesPage extends StatelessWidget {
  const UserProfilesPage({super.key});

  String _formatTimestamp(dynamic timestamp) {
    if (timestamp == null) return 'N/A';

    try {
      if (timestamp is Timestamp) {
        DateTime dateTime = timestamp.toDate();
        return DateFormat('MMM dd, yyyy – hh:mm a').format(dateTime);
      }
      return timestamp.toString();
    } catch (e) {
      return 'Invalid Date';
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isMobile = constraints.maxWidth < 600; // 📱 Breakpoint

        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'User Profiles 👥',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 20),

              /// 🔹 StreamBuilder listens to Firestore in real-time
              Expanded(
                child: StreamBuilder<QuerySnapshot>(
                  stream: FirebaseFirestore.instance
                      .collection('users')
                      .orderBy('lastLogin', descending: true)
                      .snapshots(),
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                      return const Center(child: Text("No registered users yet."));
                    }

                    final users = snapshot.data!.docs;

                    return ListView.builder(
                      itemCount: users.length,
                      itemBuilder: (context, index) {
                        final user = users[index];

                        // ✅ Username fallback to email
                        final username = user.data().toString().contains('username') &&
                                user['username'].toString().trim().isNotEmpty
                            ? user['username']
                            : (user.data().toString().contains('email')
                                ? user['email']
                                : 'No Username');

                        final email = user.data().toString().contains('email')
                            ? user['email']
                            : 'No Email';
                        final role = user.data().toString().contains('role')
                            ? user['role']
                            : 'user';
                        final lastLogin = user.data().toString().contains('lastLogin')
                            ? _formatTimestamp(user['lastLogin'])
                            : 'N/A';

                        return Card(
                          margin: const EdgeInsets.only(bottom: 18),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: ListTile(
                            contentPadding: EdgeInsets.all(isMobile ? 12 : 20),
                            leading: Icon(
                              role == 'admin'
                                  ? Icons.admin_panel_settings
                                  : Icons.person,
                              size: isMobile ? 32 : 40,
                              color: Colors.teal,
                            ),
                            title: Text(
                              username,
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: isMobile ? 14 : 16,
                              ),
                            ),
                            subtitle: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Email: $email',
                                    style: TextStyle(fontSize: isMobile ? 12 : 14)),
                                Text('Role: $role',
                                    style: TextStyle(fontSize: isMobile ? 12 : 14)),
                                Text('Last Login: $lastLogin',
                                    style: TextStyle(fontSize: isMobile ? 12 : 14)),
                              ],
                            ),
                            trailing: IconButton(
                              icon: Icon(Icons.visibility,
                                  color: Colors.teal,
                                  size: isMobile ? 22 : 28),
                              onPressed: () {
                                if (!context.mounted) return;

                                showDialog(
                                  context: context,
                                  builder: (dialogContext) => AlertDialog(
                                    title: Text('Profile: $username'),
                                    content: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text('Email: $email'),
                                        Text('Role: $role'),
                                        Text('Last Login: $lastLogin'),
                                      ],
                                    ),
                                    actions: [
                                      TextButton(
                                        child: const Text('Close'),
                                        onPressed: () {
                                          Navigator.of(dialogContext).pop();
                                        },
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
