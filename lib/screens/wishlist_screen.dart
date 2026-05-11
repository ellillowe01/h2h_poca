// lib/screens/wishlist_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/app_state.dart';
import '../data/h2h_data.dart';
import '../models/photocard.dart';
import '../widgets/common_widgets.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  String _getMemberName(String memberId) {
    return h2hMembers.firstWhere((m) => m.id == memberId, orElse: () => h2hMembers.first).name;
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final wishlist = state.wishlistCards;

    return Scaffold(
      backgroundColor: kBg,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          children: [
            const SizedBox(height: 20),
            Row(children: [
              ShaderMask(
                shaderCallback: (b) => kNeonGradient.createShader(b),
                child: const Text('Wishlist', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: Colors.white)),
              ),
              const SizedBox(width: 10),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: kNeonBlue.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: kNeonBlue.withOpacity(0.4)),
                ),
                child: Text('${wishlist.length} kartu', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: kNeonBlue)),
              ),
            ]),

            // ── Search ───────────────────────────────────
            Container(
              margin: const EdgeInsets.only(top: 16, bottom: 4),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
              decoration: BoxDecoration(color: kBgSurface, borderRadius: BorderRadius.circular(12), border: Border.all(color: kBorder, width: 0.8)),
              child: Row(children: [
                Icon(Icons.add_circle_outline_rounded, size: 18, color: kTextMuted),
                const SizedBox(width: 8),
                Text('Tambah ke wishlist...', style: TextStyle(fontSize: 13, color: kTextMuted)),
              ]),
            ),

            // ── Tip ──────────────────────────────────────
            Container(
              margin: const EdgeInsets.only(top: 10),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: kNeonBlue.withOpacity(0.07),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: kNeonBlue.withOpacity(0.25), width: 0.8),
              ),
              child: Row(children: [
                const Icon(Icons.notifications_active_outlined, size: 16, color: kNeonBlue),
                const SizedBox(width: 8),
                Expanded(child: Text('Ketuk 🔔 untuk aktifkan alert harga otomatis', style: TextStyle(fontSize: 12, color: kSkyBlue))),
              ]),
            ),

            const SectionLabel(text: 'Kartu yang Diincar'),
            if (wishlist.isEmpty)
              Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 40),
                  child: Column(children: [
                    Icon(Icons.favorite_border_rounded, size: 48, color: kTextMuted),
                    const SizedBox(height: 12),
                    Text('Belum ada wishlist.', style: TextStyle(color: kTextMuted, fontSize: 13)),
                  ]),
                ),
              )
            else
              ...wishlist.map((card) => _WishlistTile(
                card: card,
                memberName: _getMemberName(card.memberId),
                onMarkOwned: () {
                  state.toggleOwned(card.id);
                  state.toggleWishlist(card.id);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: const Text('Ditambahkan ke koleksi! 🎉'),
                      backgroundColor: kNeonBlue,
                      behavior: SnackBarBehavior.floating,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      duration: const Duration(seconds: 2),
                    ),
                  );
                },
              )),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _WishlistTile extends StatefulWidget {
  final Photocard card;
  final String memberName;
  final VoidCallback onMarkOwned;
  const _WishlistTile({required this.card, required this.memberName, required this.onMarkOwned});
  @override
  State<_WishlistTile> createState() => _WishlistTileState();
}

class _WishlistTileState extends State<_WishlistTile> {
  bool _alertOn = false;

  @override
  Widget build(BuildContext context) {
    final member = h2hMembers.firstWhere((m) => m.id == widget.card.memberId, orElse: () => h2hMembers.first);
    final neon = Color(memberColors[member.colorIndex % memberColors.length][0]);

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: kBgCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: kBorder, width: 0.8),
        boxShadow: [BoxShadow(color: neon.withOpacity(0.06), blurRadius: 12)],
      ),
      child: Row(children: [
        PocaPlaceholder(memberId: widget.card.memberId, width: 40, height: 56),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('${widget.memberName} — ${widget.card.eventName}', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: kWhite), maxLines: 1, overflow: TextOverflow.ellipsis),
          const SizedBox(height: 2),
          Text('${widget.card.eventType} · ${widget.card.date}', style: const TextStyle(fontSize: 11, color: kTextMuted)),
          const SizedBox(height: 6),
          Row(children: [
            PriceBadge(price: '~${widget.card.formattedPrice}'),
            const SizedBox(width: 6),
            PriceChangeBadge(percent: widget.card.priceChangePercent),
          ]),
        ])),
        Column(children: [
          GestureDetector(
            onTap: () => setState(() => _alertOn = !_alertOn),
            child: Icon(_alertOn ? Icons.notifications_active_rounded : Icons.notifications_none_rounded,
                size: 22, color: _alertOn ? kNeonBlue : kTextMuted),
          ),
          const SizedBox(height: 8),
          GestureDetector(
            onTap: widget.onMarkOwned,
            child: const Icon(Icons.check_circle_outline_rounded, size: 22, color: Color(0xFF00FF9D)),
          ),
        ]),
      ]),
    );
  }
}