// lib/screens/home_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/app_state.dart';
import '../data/h2h_data.dart';
import '../widgets/common_widgets.dart';
import 'album_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    return Scaffold(
      backgroundColor: kBg,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // ── Header ──────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text('Hearts2Hearts 💙', style: TextStyle(fontSize: 12, color: kTextMuted)),
                      ShaderMask(
                        shaderCallback: (b) => kNeonGradient.createShader(b),
                        child: const Text('H2H Poca', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w800, color: Colors.white)),
                      ),
                    ]),
                    // Avatar user Google
                    GestureDetector(
                      onTap: () => _showProfileSheet(context, state),
                      child: Container(
                        width: 38, height: 38,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: kBgSurface,
                          border: Border.all(color: kNeonBlue.withOpacity(0.4), width: 1),
                          boxShadow: [BoxShadow(color: kNeonBlue.withOpacity(0.2), blurRadius: 10)],
                        ),
                        child: state.currentUser?.photoUrl != null
                            ? ClipOval(child: Image.network(state.currentUser!.photoUrl!, fit: BoxFit.cover))
                            : const Icon(Icons.person_outline_rounded, size: 18, color: kNeonBlue),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ── Greeting ─────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 6, 20, 0),
                child: Text(
                  'Hi, ${state.currentUser?.displayName?.split(' ').first ?? 'S2U'}! 👋',
                  style: TextStyle(fontSize: 13, color: kTextMuted),
                ),
              ),
            ),

            // ── Search bar ───────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
                  decoration: BoxDecoration(
                    color: kBgSurface,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: kBorder, width: 0.8),
                  ),
                  child: Row(children: [
                    Icon(Icons.search_rounded, size: 18, color: kTextMuted),
                    const SizedBox(width: 8),
                    Text('Cari photocard...', style: TextStyle(fontSize: 13, color: kTextMuted)),
                  ]),
                ),
              ),
            ),

            // ── Member filter ────────────────────────────
            SliverToBoxAdapter(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Padding(padding: EdgeInsets.symmetric(horizontal: 20), child: SectionLabel(text: 'Member')),
                SizedBox(
                  height: 76,
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    scrollDirection: Axis.horizontal,
                    itemCount: h2hMembers.length + 1,
                    separatorBuilder: (_, __) => const SizedBox(width: 14),
                    itemBuilder: (context, index) {
                      if (index == 0) {
                        final isAll = state.selectedMemberId == 'all';
                        return GestureDetector(
                          onTap: () => state.setSelectedMember('all'),
                          child: Column(children: [
                            Container(
                              width: 48, height: 48,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: isAll ? kNeonGradient : null,
                                color: isAll ? null : kBgSurface,
                                border: Border.all(color: isAll ? Colors.transparent : kBorder, width: 1),
                                boxShadow: isAll ? [BoxShadow(color: kNeonBlue.withOpacity(0.4), blurRadius: 12)] : null,
                              ),
                              child: Icon(Icons.grid_view_rounded, size: 18, color: isAll ? Colors.white : kTextMuted),
                            ),
                            const SizedBox(height: 4),
                            Text('Semua', style: TextStyle(fontSize: 10, color: isAll ? kNeonBlue : kTextMuted, fontWeight: isAll ? FontWeight.w700 : FontWeight.normal)),
                          ]),
                        );
                      }
                      final member = h2hMembers[index - 1];
                      return MemberAvatar(
                        member: member,
                        isSelected: state.selectedMemberId == member.id,
                        onTap: () => state.setSelectedMember(member.id),
                      );
                    },
                  ),
                ),
              ]),
            ),

            // ── Album/Era (bisa di-tap!) ──────────────────
            SliverToBoxAdapter(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Padding(
                  padding: EdgeInsets.fromLTRB(20, 0, 20, 0),
                  child: SectionLabel(text: 'Era / Album — Tap untuk buka'),
                ),
                SizedBox(
                  height: 118,
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    scrollDirection: Axis.horizontal,
                    itemCount: h2hAlbums.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 10),
                    itemBuilder: (context, index) {
                      final album = h2hAlbums[index];
                      final colors = memberColors[album.colorIndex % memberColors.length];
                      final neon = Color(colors[0]);
                      final ownedCount = state.ownedCards.where((c) => c.albumId == album.id).length;
                      return GestureDetector(
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => AlbumDetailScreen(album: album)),
                        ),
                        child: Container(
                          width: 108,
                          decoration: BoxDecoration(
                            color: kBgCard,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: neon.withOpacity(0.35), width: 0.8),
                            boxShadow: [BoxShadow(color: neon.withOpacity(0.1), blurRadius: 8)],
                          ),
                          clipBehavior: Clip.hardEdge,
                          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Container(
                              height: 65,
                              color: Color(colors[1]),
                              alignment: Alignment.center,
                              child: Stack(alignment: Alignment.center, children: [
                                Icon(Icons.music_note_rounded, size: 28, color: neon.withOpacity(0.6)),
                                Positioned(
                                  top: 6, right: 6,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                                    decoration: BoxDecoration(color: neon.withOpacity(0.2), borderRadius: BorderRadius.circular(6)),
                                    child: Text('$ownedCount', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: neon)),
                                  ),
                                ),
                              ]),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(7),
                              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                Text(album.title, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: kWhite), maxLines: 1, overflow: TextOverflow.ellipsis),
                                Text(album.type, style: TextStyle(fontSize: 9, color: kTextMuted)),
                              ]),
                            ),
                          ]),
                        ),
                      );
                    },
                  ),
                ),
              ]),
            ),

            // ── Trending ─────────────────────────────────
            const SliverToBoxAdapter(
              child: Padding(padding: EdgeInsets.symmetric(horizontal: 20), child: SectionLabel(text: 'Trending Hari Ini')),
            ),
            SliverPadding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                      (context, index) {
                    final card = state.trendingCards[index];
                    return PhotocardListTile(
                      card: card,
                      onWishlistTap: () => state.toggleWishlist(card.id),
                      onOwnedTap: () => state.toggleOwned(card.id),
                      showOwnedToggle: true,
                    );
                  },
                  childCount: state.trendingCards.length,
                ),
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
          ],
        ),
      ),
    );
  }

  void _showProfileSheet(BuildContext context, AppState state) {
    showModalBottomSheet(
      context: context,
      backgroundColor: kBgCard,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Container(width: 40, height: 4, decoration: BoxDecoration(color: kBorder, borderRadius: BorderRadius.circular(2))),
          const SizedBox(height: 20),
          // Avatar besar
          Container(
            width: 72, height: 72,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: kNeonBlue, width: 2),
              boxShadow: [BoxShadow(color: kNeonBlue.withOpacity(0.3), blurRadius: 15)],
            ),
            child: ClipOval(
              child: state.currentUser?.photoUrl != null
                  ? Image.network(state.currentUser!.photoUrl!, fit: BoxFit.cover)
                  : Container(color: kBgSurface, child: const Icon(Icons.person_rounded, size: 36, color: kNeonBlue)),
            ),
          ),
          const SizedBox(height: 12),
          Text(state.currentUser?.displayName ?? 'S2U', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: kWhite)),
          Text(state.currentUser?.email ?? '', style: TextStyle(fontSize: 13, color: kTextMuted)),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(color: kNeonBlue.withOpacity(0.1), borderRadius: BorderRadius.circular(20), border: Border.all(color: kNeonBlue.withOpacity(0.3))),
            child: Text('${state.ownedCards.length} kartu · ${h2hMembers.length} member', style: const TextStyle(fontSize: 12, color: kNeonBlue)),
          ),
          const SizedBox(height: 24),
          // Tombol sign out
          GestureDetector(
            onTap: () { Navigator.pop(context); state.signOut(); },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 14),
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.red.withOpacity(0.3)),
              ),
              alignment: Alignment.center,
              child: const Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                Icon(Icons.logout_rounded, size: 16, color: Colors.red),
                SizedBox(width: 8),
                Text('Sign Out', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Colors.red)),
              ]),
            ),
          ),
          const SizedBox(height: 8),
        ]),
      ),
    );
  }
}