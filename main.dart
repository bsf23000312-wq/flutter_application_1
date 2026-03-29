import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Hotel Management',
      theme: ThemeData(
        primarySwatch: Colors.teal,
      ),
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  final List<Map<String, String>> rooms = [
    {'room': 'Room 101', 'type': 'Single', 'price': '\$50'},
    {'room': 'Room 102', 'type': 'Double', 'price': '\$80'},
    {'room': 'Room 201', 'type': 'Suite', 'price': '\$120'},
    {'room': 'Room 202', 'type': 'Deluxe', 'price': '\$150'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Hotel Rooms'),
        centerTitle: true,
      ),
      body: ListView.builder(
        itemCount: rooms.length,
        itemBuilder: (context, index) {
          return Card(
            margin: EdgeInsets.all(10),
            elevation: 5,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            child: ListTile(
              leading: Icon(Icons.hotel, size: 40, color: Colors.teal),
              title: Text(rooms[index]['room']!),
              subtitle: Text(
                  '${rooms[index]['type']} - ${rooms[index]['price']}'),
              trailing: ElevatedButton(
                child: Text('Book'),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => BookingPage(
                        room: rooms[index]['room']!,
                      ),
                    ),
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}

class BookingPage extends StatefulWidget {
  final String room;

  BookingPage({required this.room});

  @override
  _BookingPageState createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  final nameController = TextEditingController();
  final daysController = TextEditingController();

  String message = '';

  void bookRoom() {
    setState(() {
      message =
          'Room ${widget.room} booked for ${nameController.text} for ${daysController.text} days!';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Booking'),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              'Booking for ${widget.room}',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            TextField(
              controller: nameController,
              decoration: InputDecoration(
                labelText: 'Your Name',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 15),
            TextField(
              controller: daysController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Number of Days',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: bookRoom,
              child: Text('Confirm Booking'),
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
              ),
            ),
            SizedBox(height: 20),
            Text(
              message,
              style: TextStyle(color: Colors.green, fontSize: 16),
            )
          ],
        ),
      ),
    );
  }
}
