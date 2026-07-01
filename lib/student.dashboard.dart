import 'package:flutter/material.dart';

class StudentDashboard extends StatelessWidget {
  const StudentDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final subjects = [
      {
        'name': 'Mobile Development',
        'instructor': 'Mr. Jimmy',
        'schedule': 'Mon/Wed 10:00 - 11:30 AM'
      },
      {
        'name': 'Database Systems',
        'instructor': 'Mr. Lebron',
        'schedule': 'Tue/Thu 1:00 - 2:30 PM'
      },
      {
        'name': 'Operating Systems',
        'instructor': 'Mr. Jhay',
        'schedule': 'Fri 8:00 - 11:00 AM'
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
            onPressed: () {
              print('Logout clicked');
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 36,
                  backgroundColor: Colors.grey[200],
                  child: ClipOval(
                    child: Image.network(
                      'https://scontent.fmnl7-2.fna.fbcdn.net/v/t1.6435-9/83904853_2820390891422295_4630552607167873024_n.jpg?stp=dst-jpg_tt6&cstp=mx2010x2015&ctp=s2010x2015&_nc_cat=105&ccb=1-7&_nc_sid=a5f93a&_nc_eui2=AeFQV1pFeA0OXsVzWKJHYnw7VXzgEWrk_W5VfOARauT9bnSBEW6KWll5wvNPvz78sD-AjBNkOt7Lxy894wXJJtnT&_nc_ohc=DNAnZ30vFs8Q7kNvwEguDgf&_nc_oc=Adqmjb2sEmxmmPEUm48QnSkEb8D6PbtDctjSBhxK8E3Mz0Lm6Tb9rfVcLe3zCoxC8e0&_nc_zt=23&_nc_ht=scontent.fmnl7-2.fna&_nc_gid=5-xxwzPCUUwK2kMgtmzgDA&_nc_ss=7b2a8&oh=00_AQAHPKaW1SjxU2Lkspk1ze7oOvNMKIpgrjHeWkdcKMOteQ&oe=6A6C41EB',
                      width: 72,
                      height: 72,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          const Icon(Icons.person, size: 40),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Jhay Cris Anino',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 6),
                      Text('ID: 570836 • BSIT 3RD YEAR'),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Card(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  ListTile(
                    leading: Icon(Icons.email),
                    title: Text('Email'),
                    subtitle: Text('jhaycrisanino23@gmail.com'),
                  ),
                  Divider(height: 1),
                  ListTile(
                    leading: Icon(Icons.phone),
                    title: Text('Contact Number'),
                    subtitle: Text('09063183745'),
                  ),
                  Divider(height: 1),
                  ListTile(
                    leading: Icon(Icons.home),
                    title: Text('Address'),
                    subtitle: Text('MA-A DAVAO CITY'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Subjects',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 10),
            Column(
              children: subjects.map((subject) {
                return Card(
                  child: ListTile(
                    title: Text(subject['name']!),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Instructor: ${subject['instructor']}'),
                        const SizedBox(height: 4),
                        Text('Schedule: ${subject['schedule']}'),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => print('Add Subject Clicked!'),
        tooltip: 'Add Subject',
        child: const Icon(Icons.add),
      ),
    );
  }
}
