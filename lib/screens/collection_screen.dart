// lib/screens/collection_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/app_state.dart';
import '../data/h2h_data.dart';
import '../widgets/common_widgets.dart';

class CollectionScreen extends StatelessWidget {
  const CollectionScreen({super.key});

  String _formatValue(int value) {
    if (value >= 1000000) return 'Rp ${(value / 1000000).toStringAsFixed(1)} jt';
    return 'Rp ${(value / 1000).toStringAsFixed(0)} rb';
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final ownedCards = state.ownedCards;
    final perMember = state.ownedPerMember;
    final maxCount = perMember.values.isEmpty ? 1 : perMember.values.reduce((a, b) => a > b ? a : b);

    return Scaffold(
      backgroundColor: kBg,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          children: [
            const SizedBox(height: 20),
            ShaderMask(
              shaderCallback: (b) => kNeonGradient.createShader(b),
              child: const Text('Koleksiku', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: Colors.white)),
            ),
            const SizedBox(height: 16),

            // ── Stat cards ──────────────────────────────
            Row(children: [
              Expanded(child: _StatCard(label: 'Total Kartu', value: '${ownedCards.length}', icon: Icons.style_rounded)),
              const SizedBox(width: 10),
              Expanded(child: _StatCard(label: 'Est. Nilai', value: _formatValue(state.totalCollectionValue), icon: Icons.monetization_on_outlined, small: true)),
            ]),

            // ── Bar chart per member ─────────────────────
            const SectionLabel(text: 'Kartu per Member'),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: kBgCard, borderRadius: BorderRadius.circular(14), border: Border.all(color: kBorder, width: 0.8)),
              child: Column(
                children: h2hMembers.map((member) {
                  final count = perMember[member.id] ?? 0;
                  final pct = maxCount == 0 ? 0.0 : count / maxCount;
                  final neon = Color(memberColors[member.colorIndex % memberColors.length][0]);
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 5),
                    child: Row(children: [
                      SizedBox(width: 46, child: Text(member.name, textAlign: TextAlign.right, style: const TextStyle(fontSize: 11, color: kTextMuted))),
                      const SizedBox(width: 10),
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: LinearProgressIndicator(
                            value: pct, minHeight: 8,
                            backgroundColor: kBgSurface,
                            valueColor: AlwaysStoppedAnimation<Color>(neon),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      SizedBox(width: 22, child: Text('$count', style: TextStyle(fontSize: 11, color: neon, fontWeight: FontWeight.w600))),
                    ]),
                  );
                }).toList(),
              ),
            ),

            // ── Kelengkapan album ────────────────────────
            const SectionLabel(text: 'Kelengkapan Era'),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: kBgCard, borderRadius: BorderRadius.circular(14), border: Border.all(color: kBorder, width: 0.8)),
              child: Column(
                children: h2hAlbums.map((album) {
                  final rate = state.albumCompletionRate(album.id);
                  final owned = ownedCards.where((p) => p.albumId == album.id).length;
                  final neon = Color(memberColors[album.colorIndex % memberColors.length][0]);
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                        Expanded(child: Text('${album.title} — ${album.type}', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: kWhite), overflow: TextOverflow.ellipsis)),
                        Text('$owned/${album.totalCards}', style: const TextStyle(fontSize: 11, color: kTextMuted)),
                      ]),
                      const SizedBox(height: 6),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(value: rate, minHeight: 5, backgroundColor: kBgSurface, valueColor: AlwaysStoppedAnimation<Color>(neon)),
                      ),
                    ]),
                  );
                }).toList(),
              ),
            ),

            // ── Daftar kartu ─────────────────────────────
            const SectionLabel(text: 'Semua Kartu Saya'),
            if (ownedCards.isEmpty)
              Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 40),
                  child: Column(children: [
                    Icon(Icons.photo_album_outlined, size: 48, color: kTextMuted),
                    const SizedBox(height: 12),
                    Text('Belum ada kartu.', style: TextStyle(color: kTextMuted, fontSize: 13)),
                  ]),
                ),
              )
            else
              ...ownedCards.map((card) => PhotocardListTile(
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

class _StatCard extends StatelessWidget {
  final String label, value;
  final IconData icon;
  final bool small;
  const _StatCard({required this.label, required this.value, required this.icon, this.small = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: kBgCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: kBorder, width: 0.8),
        boxShadow: [BoxShadow(color: kNeonBlue.withOpacity(0.06), blurRadius: 10)],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(icon, size: 16, color: kNeonBlue),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(fontSize: 11, color: kTextMuted)),
        const SizedBox(height: 4),
        Text(value, style: TextStyle(fontSize: small ? 16 : 24, fontWeight: FontWeight.w700, color: kWhite)),
      ]),
    );
  }
}