import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:chat_app_v1/models/car_model.dart';
import 'package:chat_app_v1/widgets/chat_input_bar.dart';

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
    Future<void> addCar(String name, String cost) async {
      await carsRef.add({'name': name, 'cost': cost});
    }
    // Update
    Future<void> updateCar(Car car) async {
      await carsRef.doc(car.id).update(car.toFirestore());
    }
    // Delete 
    Future<void> deleteCar(String id) async {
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
                      ),                      
                      ChatInputBar(
                        onSend : (message) async{
                          await addCar(message, '20000');
                        }
                      )
                  ]
                ),
      );
    }
}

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
