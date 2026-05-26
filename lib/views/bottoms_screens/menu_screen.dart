import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:snackbar/models/coffee_model.dart';
import 'package:snackbar/view_model/coffee_viewmadel.dart';
// import 'package:riverpod_starter/models/coffee_item.dart';
// import 'package:riverpod_starter/view_model/cart_viewmodel.dart';

// ─────────────────────────────────────────────────────────────────────────────
// MenuScreen — watches menuProvider only. Each child handles its own rebuilds.
// ─────────────────────────────────────────────────────────────────────────────
class MenuScreen extends ConsumerWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final menu = ref.watch(menuProvider);
    return Scaffold(
      backgroundColor: const Color(0xFFF5F0EB),
      body: Column(
        children: [
          const _AppBar(),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: menu.length,
              separatorBuilder: (_, __) =>
                  const Divider(height: 1, indent: 72, endIndent: 16),
              itemBuilder: (context, index) => _MenuRow(item: menu[index]),
            ),
          ),
          const _TotalPriceBar(),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// _AppBar — title is StatelessWidget (const, zero rebuilds).
// Only _CartBadge is a ConsumerWidget so only it rebuilds on count change.
// ─────────────────────────────────────────────────────────────────────────────
class _AppBar extends StatelessWidget {
  const _AppBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF3E1C00),
      padding:
          const EdgeInsets.only(top: 48, left: 16, right: 16, bottom: 16),
      child: const Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Himalayan Brew',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold)),
              Text('Order in-store',
                  style:
                      TextStyle(color: Color(0xFFD4A96A), fontSize: 13)),
            ],
          ),
          _CartBadge(),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// _CartBadge — ref.watch(totalItemCountProvider)
// Rebuilds ONLY when the total count integer changes.
// Hides automatically when cart is empty (count == 0).
// ─────────────────────────────────────────────────────────────────────────────
class _CartBadge extends ConsumerWidget {
  const _CartBadge();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(totalItemCountProvider);
    return Stack(
      clipBehavior: Clip.none,
      children: [
        const Icon(Icons.shopping_cart_outlined,
            color: Colors.white, size: 28),
        if (count > 0)
          Positioned(
            top: -6,
            right: -6,
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: const BoxDecoration(
                  color: Color(0xFFD4A96A), shape: BoxShape.circle),
              child: Text('$count',
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold)),
            ),
          ),
      ],
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// _MenuRow — ref.watch(cartProvider.select(...))
// Each row watches ONLY its own item's quantity via .select().
// Tapping + on Latte does NOT rebuild the Espresso row.
// ─────────────────────────────────────────────────────────────────────────────
class _MenuRow extends ConsumerWidget {
  final CoffeeItemModel item;
  const _MenuRow({required this.item});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // select() → this row rebuilds only when THIS item's quantity changes
    final quantity = ref.watch(
      cartProvider.select((cart) => cart.quantityFor(item.id)),
    );
    // ref.read → fire actions without subscribing to rebuilds
    final notifier = ref.read(cartProvider.notifier);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
                color: const Color(0xFFF5E6D3),
                borderRadius: BorderRadius.circular(10)),
            child: const Icon(Icons.coffee,
                color: Color(0xFF3E1C00), size: 28),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item.name,
                    style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                        color: Color(0xFF1A1A1A))),
                const SizedBox(height: 2),
                Text('NPR ${item.priceNPR}',
                    style: const TextStyle(
                        color: Color(0xFF888888), fontSize: 13)),
              ],
            ),
          ),
          Row(
            children: [
              _CircleButton(
                icon: Icons.remove,
                onTap: () => notifier.removeItem(item.id),
              ),
              SizedBox(
                width: 28,
                child: Text('$quantity',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1A1A1A))),
              ),
              _CircleButton(
                icon: Icons.add,
                onTap: () => notifier.addItem(item.id),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// _CircleButton — pure StatelessWidget, zero state, never rebuilds
// ─────────────────────────────────────────────────────────────────────────────
class _CircleButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _CircleButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 30,
        height: 30,
        decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: const Color(0xFFCCCCCC))),
        child: Icon(icon, size: 16, color: const Color(0xFF555555)),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// _TotalPriceBar — ref.watch(totalPriceProvider) + select(isEmpty)
// Rebuilds independently from menu rows and app bar.
// Button disables/enables only when isEmpty flips — not on every qty change.
// ─────────────────────────────────────────────────────────────────────────────
class _TotalPriceBar extends ConsumerWidget {
  const _TotalPriceBar();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final total = ref.watch(totalPriceProvider);
    // select on isEmpty → rebuilds only when cart flips empty ↔ non-empty
    final isEmpty = ref.watch(cartProvider.select((c) => c.isEmpty));

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
              color: Color(0x1A000000),
              blurRadius: 8,
              offset: Offset(0, -2))
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('TOTAL',
                  style: TextStyle(
                      color: Color(0xFF888888),
                      fontSize: 12,
                      letterSpacing: 1.2)),
              Text('NPR $total',
                  style: const TextStyle(
                      color: Color(0xFF1A1A1A),
                      fontSize: 22,
                      fontWeight: FontWeight.bold)),
            ],
          ),
          ElevatedButton(
            onPressed: isEmpty
                ? null
                : () {
                    ref.read(cartProvider.notifier).clear();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('✅ Order placed successfully!'),
                        backgroundColor: Color(0xFF3E1C00),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF3E1C00),
              foregroundColor: Colors.white,
              disabledBackgroundColor: const Color(0xFF9E8070),
              padding:
                  const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30)),
            ),
            child: const Row(
              children: [
                Text('Place order',
                    style: TextStyle(fontWeight: FontWeight.w600)),
                SizedBox(width: 6),
                Icon(Icons.arrow_forward, size: 16),
              ],
            ),
          ),
        ],
      ),
    );
  }
}