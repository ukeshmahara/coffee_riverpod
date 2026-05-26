import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:snackbar/models/coffee_model.dart';
import 'package:snackbar/state/coffee_state.dart';
// import 'package:riverpod_starter/models/coffee_item.dart';
// import 'package:riverpod_starter/state/cart_state.dart';

// ── 1. Menu — plain Provider (read-only, hardcoded, never mutates) ────────────
final menuProvider = Provider<List<CoffeeItemModel>>((ref) {
  return [
    CoffeeItemModel(id: '1', name: 'Everest Espresso',    priceNPR: 220),
    CoffeeItemModel(id: '2', name: 'Annapurna Latte',     priceNPR: 280),
    CoffeeItemModel(id: '3', name: 'Langtang Cappuccino', priceNPR: 260),
    CoffeeItemModel(id: '4', name: 'Pokhara Mocha',       priceNPR: 320),
    CoffeeItemModel(id: '5', name: 'Sherpa Cold Brew',    priceNPR: 300),
  ];
});

// ── 2. Cart — NotifierProvider (mutable, all mutations inside notifier) ────────
final cartProvider =
    NotifierProvider<CartNotifier, CartState>(() => CartNotifier());

class CartNotifier extends Notifier<CartState> {
  @override
  CartState build() => const CartState();

  void addItem(String id) => state = state.addItem(id);
  void removeItem(String id) => state = state.removeItem(id);
  void clear() => state = state.clear();
}

// ── 3. Total item count — derived, rebuilds only when count integer changes ────
final totalItemCountProvider = Provider<int>((ref) {
  return ref.watch(cartProvider.select((cart) => cart.totalItemCount));
});

// ── 4. Total price — derived from cart + menu (single source of truth) ─────────
final totalPriceProvider = Provider<int>((ref) {
  final cart = ref.watch(cartProvider);
  final menu = ref.watch(menuProvider);
  return menu.fold(
    0,
    (sum, item) => sum + (item.priceNPR * cart.quantityFor(item.id)),
  );
});