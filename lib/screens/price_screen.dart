// lib/screens/price_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/app_state.dart';
import '../data/h2h_data.dart';
import '../models/photocard.dart';
import '../widgets/common_widgets.dart';

class PriceScreen extends StatefulWidget {
  const PriceScreen({super.key});
  @override
  State<PriceScreen> createState() => _PriceScreenState();
}

class _PriceScreenState extends State<PriceScreen> {
  final List<String> _eventTypes = ['Semua', 'Fansign', 'POB', 'Lucky Draw', 'Event'];

  String _getMemberName(String memberId) {
    return h2hMembers.firstWhere((m) => m.id == memberId, orElse: () => h2hMembers.first).name;
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final filtered = state.filteredPhotocards;

    return Scaffold(
      backgroundColor: kBg,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          children: [
            const SizedBox(height: 20),
            ShaderMask(
              shaderCallback: (b) => kNeonGradient.createShader(b),
              child: const Text('Cek Harga', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: Colors.white)),
            ),

            // ── Search ───────────────────────────────────
            Container(
              margin: const EdgeInsets.only(top: 16),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
              decoration: BoxDecoration(color: kBgSurface, borderRadius: BorderRadius.circular(12), border: Border.all(color: kBorder, width: 0.8)),
              child: Row(children: [
                Icon(Icons.search_rounded, size: 18, color: kTextMuted),
                const SizedBox(width: 8),
                Text('Cari kartu atau event...', style: TextStyle(fontSize: 13, color: kTextMuted)),
              ]),
            ),

            // ── Filter pills ─────────────────────────────
            const SizedBox(height: 14),
            SizedBox(
              height: 36,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _eventTypes.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, i) => FilterPill(
                  label: _eventTypes[i],
                  isSelected: state.selectedEventType == _eventTypes[i],
                  onTap: () => state.setSelectedEventType(_eventTypes[i]),
                ),
              ),
            ),

            // ── Detail harga highlight ───────────────────
            if (filtered.isNotEmpty) ...[
              const SectionLabel(text: 'Detail Harga'),
              _PriceDetailCard(
                card: filtered.first,
                memberName: _getMemberName(filtered.first.memberId),
                onWishlist: () => state.toggleWishlist(filtered.first.id),
              ),
            ],

            // ── Mini bar chart ───────────────────────────
            const SectionLabel(text: 'Riwayat Harga — 30 Hari'),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: kBgCard, borderRadius: BorderRadius.circular(14), border: Border.all(color: kBorder, width: 0.8)),
              child: Column(children: [
                SizedBox(
                  height: 64,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [40, 55, 70, 60, 80, 90, 75].map((h) {
                      return Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 2),
                          child: Container(
                            height: h.toDouble(),
                            decoration: BoxDecoration(
                              gradient: h >= 80 ? kNeonGradient : LinearGradient(colors: [kNeonBlue.withOpacity(0.3), kNeonPurple.withOpacity(0.3)]),
                              borderRadius: BorderRadius.circular(4),
                              boxShadow: h >= 80 ? [BoxShadow(color: kNeonBlue.withOpacity(0.4), blurRadius: 8)] : null,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: 8),
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Text('Apr 8', style: TextStyle(fontSize: 10, color: kTextMuted)),
                  Text('Mei 8', style: TextStyle(fontSize: 10, color: kTextMuted)),
                ]),
              ]),
            ),

            // ── Semua listing ────────────────────────────
            const SectionLabel(text: 'Semua Listing'),
            if (filtered.isEmpty)
              Center(child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 32),
                child: Text('Tidak ada kartu ditemukan.', style: TextStyle(color: kTextMuted, fontSize: 13)),
              ))
            else
              ...filtered.map((card) => PhotocardListTile(
                card: card,
                onWishlistTap: () => state.toggleWishlist(card.id),
                onOwnedTap: () => state.toggleOwned(card.id),
                showOwnedToggle: true,
              )),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _PriceDetailCard extends StatelessWidget {
  final Photocard card;
  final String memberName;
  final VoidCallback onWishlist;
  const _PriceDetailCard({required this.card, required this.memberName, required this.onWishlist});

  @override
  Widget build(BuildContext context) {
    final low = (card.price * 0.82).toInt();
    final high = (card.price * 1.30).toInt();
    String fmt(int v) => v >= 1000000 ? 'Rp ${(v/1000000).toStringAsFixed(1)}jt' : 'Rp ${(v/1000).toStringAsFixed(0)}rb';

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: kBgCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: kBorder, width: 0.8),
        boxShadow: [BoxShadow(color: kNeonBlue.withOpacity(0.08), blurRadius: 12)],
      ),
      child: Column(children: [
        Row(children: [
          PocaPlaceholder(memberId: card.memberId, width: 44, height: 60),
          const SizedBox(width: 12),
          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('$memberName — ${card.eventName}', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: kWhite), maxLines: 1, overflow: TextOverflow.ellipsis),
            const SizedBox(height: 2),
            Text('${card.eventType} · ${card.date}', style: const TextStyle(fontSize: 11, color: kTextMuted)),
          ])),
          GestureDetector(
            onTap: onWishlist,
            child: Icon(card.isWishlist ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                color: card.isWishlist ? kNeonBlue : kTextMuted),
          ),
        ]),
        const SizedBox(height: 14),
        Row(children: [
          _PriceBox(label: 'Terendah', value: fmt(low), highlight: false),
          const SizedBox(width: 8),
          _PriceBox(label: 'Rata-rata', value: card.formattedPrice, highlight: true),
          const SizedBox(width: 8),
          _PriceBox(label: 'Tertinggi', value: fmt(high), highlight: false),
        ]),
        const SizedBox(height: 10),
        Row(children: [
          Container(width: 8, height: 8, decoration: const BoxDecoration(color: Color(0xFF00FF9D), shape: BoxShape.circle)),
          const SizedBox(width: 6),
          Text('Data dari ${5 + (card.price ~/ 20000)} listing aktif', style: const TextStyle(fontSize: 11, color: kTextMuted)),
        ]),
      ]),
    );
  }
}

class _PriceBox extends StatelessWidget {
  final String label, value;
  final bool highlight;
  const _PriceBox({required this.label, required this.value, required this.highlight});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          gradient: highlight ? LinearGradient(colors: [kNeonBlue.withOpacity(0.15), kNeonPurple.withOpacity(0.15)]) : null,
          color: highlight ? null : kBgSurface,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: highlight ? kNeonBlue.withOpacity(0.5) : kBorder, width: 0.8),
          boxShadow: highlight ? [BoxShadow(color: kNeonBlue.withOpacity(0.2), blurRadius: 8)] : null,
        ),
        child: Column(children: [
          Text(label, style: TextStyle(fontSize: 10, color: highlight ? kSkyBlue : kTextMuted)),
          const SizedBox(height: 4),
          Text(value, style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: highlight ? kNeonCyan : kWhite)),
        ]),
      ),
    );
  }
}