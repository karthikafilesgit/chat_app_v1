import 'package:cloud_firestore/cloud_firestore.dart';

class Car {
    final String id;
    final String name;
    final String cost;

    const Car ({
        required this.id,
        required this.name,
        required this.cost
    });

    factory Car.fromFirestore(DocumentSnapshot<Map<String, dynamic>> doc){
        final data = doc.data();
        if(data == null){
            throw StateError('Document ${doc.id} has no data.');
        }
        return Car(
            id: doc.id,
            name: data['name'] as String,
            cost: (data['cost'] as String)
        );
    }

    Map<String, Object?> toFirestore(){
        return {
           'name': name, 'cost' : cost
        };
    }
    @override
    String toString() {
        return 'Car{id: $id, name: $name, cost: $cost}';
    }
}