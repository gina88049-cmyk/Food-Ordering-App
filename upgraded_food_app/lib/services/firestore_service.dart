import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/food_model.dart';
import '../models/cart_item_model.dart';

class FirestoreService {
  static final _db = FirebaseFirestore.instance;
  static String get _uid => FirebaseAuth.instance.currentUser!.uid;

  // ── FAVORITES ──────────────────────────────────────────

  static CollectionReference get _favoritesRef =>
      _db.collection('users').doc(_uid).collection('favorites');

  static Stream<List<FoodModel>> favoritesStream() {
    return _favoritesRef.snapshots().map((snap) => snap.docs
        .map((d) => FoodModel.fromMap(d.data() as Map<String, dynamic>))
        .toList());
  }

  static Future<void> addFavorite(FoodModel food) async {
    await _favoritesRef.doc(food.id).set(food.toMap());
  }

  static Future<void> removeFavorite(String foodId) async {
    await _favoritesRef.doc(foodId).delete();
  }

  static Future<bool> isFavorite(String foodId) async {
    final doc = await _favoritesRef.doc(foodId).get();
    return doc.exists;
  }

  // ── CART ───────────────────────────────────────────────

  static CollectionReference get _cartRef =>
      _db.collection('users').doc(_uid).collection('cart');

  static Stream<List<CartItem>> cartStream() {
    return _cartRef.snapshots().map((snap) => snap.docs
        .map((d) => CartItem.fromMap(d.data() as Map<String, dynamic>))
        .toList());
  }

  static Future<void> addToCart(FoodModel food) async {
    final doc = await _cartRef.doc(food.id).get();
    if (doc.exists) {
      await _cartRef.doc(food.id).update({
        'quantity': FieldValue.increment(1),
      });
    } else {
      final item = CartItem(
        id: food.id,
        name: food.name,
        image: food.image,
        price: food.price,
      );
      await _cartRef.doc(food.id).set(item.toMap());
    }
  }

  static Future<void> removeFromCart(String foodId) async {
    await _cartRef.doc(foodId).delete();
  }

  static Future<void> updateQuantity(String foodId, int quantity) async {
    if (quantity <= 0) {
      await removeFromCart(foodId);
    } else {
      await _cartRef.doc(foodId).update({'quantity': quantity});
    }
  }

  static Future<void> clearCart() async {
    final batch = _db.batch();
    final snap = await _cartRef.get();
    for (final doc in snap.docs) {
      batch.delete(doc.reference);
    }
    await batch.commit();
  }

  // ── ORDERS ─────────────────────────────────────────────

  static Future<void> placeOrder(List<CartItem> items, double total) async {
    await _db.collection('orders').add({
      'uid': _uid,
      'items': items.map((i) => i.toMap()).toList(),
      'total': total,
      'status': 'pending',
      'createdAt': FieldValue.serverTimestamp(),
    });
    await clearCart();
  }

  static Stream<QuerySnapshot> ordersStream() {
    return _db
        .collection('orders')
        .where('uid', isEqualTo: _uid)
        .orderBy('createdAt', descending: true)
        .snapshots();
  }
}
