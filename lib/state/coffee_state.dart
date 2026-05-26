// import 'package:riverpod_starter/models/coffee_item.dart';

/// State — immutable, no Riverpod, no Flutter imports
class CartState {
  final Map<String, int> items; // coffeeItem id → quantity

  const CartState({this.items = const {}});

  // ── Computed getters ──────────────────────────────────────────────────────
  int get totalItemCount =>
      items.values.fold(0, (sum, qty) => sum + qty);

  bool get isEmpty => totalItemCount == 0;

  int quantityFor(String id) => items[id] ?? 0;

  // ── Immutable mutations — always return a NEW CartState ───────────────────
  CartState addItem(String id) {
    final updated = Map<String, int>.from(items);
    updated[id] = (updated[id] ?? 0) + 1;
    return CartState(items: updated);
  }

  CartState removeItem(String id) {
    final updated = Map<String, int>.from(items);
    final current = updated[id] ?? 0;
    if (current <= 1) {
      updated.remove(id);
    } else {
      updated[id] = current - 1;
    }
    return CartState(items: updated);
  }

  CartState clear() => const CartState();
}