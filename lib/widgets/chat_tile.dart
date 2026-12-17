import 'package:flutter/material.dart';
import 'package:chat_app_v1/data/dummy_messages.dart';
import 'package:http/http.dart' as http;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
//import 'package:material_ui/material_ui.dart';
import 'package:chat_app_v1/models/car_model.dart';

import 'package:chat_app_v1/firebase_options.dart';

class ChatBox extends StatefulWidget{  
    const ChatBox({super.key});

    @override
    State<ChatBox> createState() => _ChatBox();
}

class _ChatBox extends State<ChatBox>{ 
    final int myUserId = 2;
    final int friendUserId = 1;

  final CollectionReference<Map<String, dynamic>> carsRef =
      FirebaseFirestore.instance.collection('cars');

       late final Stream<List<Car>> _carsStream;

  @override
  void initState() {
    super.initState();

    _carsStream = watchCars();
  }
Stream<List<Car>> watchCars() {
  // final CollectionReference<Map<String, dynamic>> carsRef =
  //     FirebaseFirestore.instance.collection('cars');

  return carsRef
      .orderBy('name')
      .snapshots()
      .map(
        (result) => [
          for (final doc in result.docs)
            Car.fromFirestore(doc),
        ],
      );
}
Future<void> updateCar(Car car) async {
  // final CollectionReference<Map<String, dynamic>> carsRef =
  //     FirebaseFirestore.instance.collection('cars');

  await carsRef.doc(car.id).update(car.toFirestore());
}
// Delete a dog by its document ID.
Future<void> deleteCar(String id) async {
  // final CollectionReference<Map<String, dynamic>> carsRef =
  //     FirebaseFirestore.instance.collection('cars');

  await carsRef.doc(id).delete();
}
    @override
    Widget build(BuildContext context) {
     
        return  Container(
              decoration: BoxDecoration(
                borderRadius : BorderRadius.circular(12),
                border: Border.all(color: Color(0xFFCFD8DC), width: 1), 
              ),
              padding: EdgeInsets.fromLTRB(20, 20, 20, 20),
              child : Column(
                   children :[ 
                        ElevatedButton(
                            onPressed: () {
                              sendMessage(
                                myUserId,
                                friendUserId,
                              );
                            },
                            child: const Text("Send"),
                          ),
                      Expanded(
                        child : StreamBuilder<List<Car>>(
        stream: _carsStream,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final cars = snapshot.data!;
          return ListView.builder(
            itemCount: cars.length,
            itemBuilder: (context, index) {
              final car = cars[index];
              return ListTile(
                title: Text(car.name),
                subtitle: Text('Age: ${car.cost}'),
                // Tap a car to make it a year older.
                onTap: () => updateCar(
                  Car(id: car.id, name: car.name, cost: car.cost),
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () => deleteCar(car.id),
                ),
              );
            },
          );
        },
      ),
                        // child : FutureBuilder<List<Car>>(
                        //       future: getCars(),
                        //       builder: (context, snapshot) {

                        //         if (!snapshot.hasData) {
                        //           return const CircularProgressIndicator();
                        //         }

                        //         final carList = snapshot.data!;

                        //         for (var car in carList) {
                        //           print(car);
                        //         }

                        //         return const Text('Check Console');
                        //       },
                        //     )
                        // child: ListView.builder(
                        //   itemCount: dummyMessages.length,
                        //   itemBuilder: (context, index) {
                        //     final message = dummyMessages[index];

                        //     return ListTile(
                        //       title: Text(message.senderId.toString()),
                        //       subtitle: Text(message.content),
                        //     );
                        //   },
                        // ),
                      )
                  ]
                ),
      );
    }
}

// Read the car collection once.
// Future<List<Car>> getCars() async {
//   final CollectionReference<Map<String, dynamic>> carsRef = FirebaseFirestore
//     .instance
//     .collection('cars');

//   final snapshot = await carsRef.get();
//   return [for (final doc in snapshot.docs) Car.fromFirestore(doc)];
// }
Future<void> sendMessage(
    int senderId,
    int receiverId,
) async {
  // Sending Notification
    final response = await http.post(
          Uri.parse('http://192.168.0.4/fcm_test/send.php'),
          body: {
            'sender_id': senderId.toString(),
            'receiver_id': receiverId.toString(),
            'message': 'Message from Device 1',
          },
      );
    print(response.statusCode);
    print(response.body);
//------------------------
   
}

String getChatRoomId(
    int user1,
    int user2,
) {
  if (user1 < user2) {
    return '${user1}_$user2';
  }
  return '${user2}_$user1';
}
