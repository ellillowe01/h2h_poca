// lib/screens/album_detail_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import '../models/app_state.dart';
import '../models/photocard.dart';
import '../data/h2h_data.dart';
import '../widgets/common_widgets.dart';

class AlbumDetailScreen extends StatelessWidget {
  final Album album;
  const AlbumDetailScreen({super.key, required this.album});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final cards = state.getCardsForAlbum(album.id);
    final ownedCount = cards.where((c) => c.isOwned).length;
    final colors = memberColors[album.colorIndex % memberColors.length];
    final neon = Color(colors[0]);

    return Scaffold(
      backgroundColor: kBg,
      appBar: AppBar(
        backgroundColor: kBgCard,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded, color: kWhite, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
        title: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(album.title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: kWhite)),
          Text(album.type, style: TextStyle(fontSize: 11, color: kTextMuted)),
        ]),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(0.5),
          child: Container(height: 0.5, color: kBorder),
        ),
      ),
      body: Column(
        children: [
          // ── Header stats ────────────────────────────
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: kBgCard,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: neon.withOpacity(0.3), width: 0.8),
              boxShadow: [BoxShadow(color: neon.withOpacity(0.08), blurRadius: 12)],
            ),
            child: Row(children: [
              Expanded(child: Column(children: [
                Text('$ownedCount', style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: neon)),
                Text('Dimiliki', style: TextStyle(fontSize: 11, color: kTextMuted)),
              ])),
              Container(width: 0.5, height: 40, color: kBorder),
              Expanded(child: Column(children: [
                Text('${album.totalCards}', style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: kWhite)),
                Text('Total', style: TextStyle(fontSize: 11, color: kTextMuted)),
              ])),
              Container(width: 0.5, height: 40, color: kBorder),
              Expanded(child: Column(children: [
                Text('${cards.where((c) => c.isWishlist).length}', style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: Color(0xFF9B7BFF))),
                Text('Wishlist', style: TextStyle(fontSize: 11, color: kTextMuted)),
              ])),
            ]),
          ),

          // ── Progress bar ─────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text('Kelengkapan', style: TextStyle(fontSize: 12, color: kTextMuted)),
                Text('${(ownedCount / album.totalCards * 100).toStringAsFixed(0)}%', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: neon)),
              ]),
              const SizedBox(height: 6),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: ownedCount / album.totalCards,
                  minHeight: 6,
                  backgroundColor: kBgSurface,
                  valueColor: AlwaysStoppedAnimation<Color>(neon),
                ),
              ),
            ]),
          ),

          const SizedBox(height: 8),

          // ── Grid kartu ───────────────────────────────
          Expanded(
            child: cards.isEmpty
                ? Center(child: Text('Belum ada kartu untuk era ini', style: TextStyle(color: kTextMuted)))
                : GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                childAspectRatio: 0.65,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemCount: cards.length,
              itemBuilder: (context, index) {
                final card = cards[index];
                return _PhotocardGridItem(card: card, albumNeon: neon);
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _PhotocardGridItem extends StatelessWidget {
  final Photocard card;
  final Color albumNeon;
  const _PhotocardGridItem({required this.card, required this.albumNeon});

  Future<void> _pickImage(BuildContext context, AppState state) async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery, imageQuality: 80);
    if (picked != null) {
      state.setPhotocardImage(card.id, File(picked.path));
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final imageFile = state.getPhotocardImage(card.id);
    final member = h2hMembers.firstWhere((m) => m.id == card.memberId, orElse: () => h2hMembers.first);
    final colors = memberColors[member.colorIndex % memberColors.length];
    final neon = Color(colors[0]);

    return GestureDetector(
      onTap: () => _showCardDetail(context, state),
      child: Container(
        decoration: BoxDecoration(
          color: kBgCard,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: card.isOwned ? neon.withOpacity(0.5) : kBorder,
            width: card.isOwned ? 1.2 : 0.8,
          ),
          boxShadow: card.isOwned ? [BoxShadow(color: neon.withOpacity(0.15), blurRadius: 8)] : null,
        ),
        child: Column(
          children: [
            // ── Foto kartu ───────────────────────────
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(11)),
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    // Gambar atau placeholder
                    imageFile != null
                        ? Image.file(imageFile, fit: BoxFit.cover)
                        : Container(
                      color: Color(colors[1]),
                      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                        Icon(Icons.add_photo_alternate_outlined, size: 28, color: neon.withOpacity(0.5)),
                        const SizedBox(height: 4),
                        Text('Tap foto', style: TextStyle(fontSize: 9, color: neon.withOpacity(0.5))),
                      ]),
                    ),

                    // Badge owned
                    if (card.isOwned)
                      Positioned(
                        top: 4, right: 4,
                        child: Container(
                          padding: const EdgeInsets.all(2),
                          decoration: BoxDecoration(
                            color: const Color(0xFF00FF9D),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(Icons.check_rounded, size: 10, color: Colors.black),
                        ),
                      ),

                    // Tombol upload foto
                    Positioned(
                      bottom: 4, right: 4,
                      child: GestureDetector(
                        onTap: () => _pickImage(context, state),
                        child: Container(
                          padding: const EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            color: kBg.withOpacity(0.85),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: neon.withOpacity(0.4), width: 0.8),
                          ),
                          child: Icon(Icons.camera_alt_outlined, size: 12, color: neon),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // ── Info bawah ───────────────────────────
            Padding(
              padding: const EdgeInsets.all(6),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(member.name, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: neon), maxLines: 1, overflow: TextOverflow.ellipsis),
                Text(card.eventName, style: const TextStyle(fontSize: 9, color: kTextMuted), maxLines: 1, overflow: TextOverflow.ellipsis),
              ]),
            ),
          ],
        ),
      ),
    );
  }

  void _showCardDetail(BuildContext context, AppState state) {
    final imageFile = state.getPhotocardImage(card.id);
    final member = h2hMembers.firstWhere((m) => m.id == card.memberId, orElse: () => h2hMembers.first);
    final colors = memberColors[member.colorIndex % memberColors.length];
    final neon = Color(colors[0]);

    showModalBottomSheet(
      context: context,
      backgroundColor: kBgCard,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          // Handle bar
          Container(width: 40, height: 4, decoration: BoxDecoration(color: kBorder, borderRadius: BorderRadius.circular(2))),
          const SizedBox(height: 16),

          Row(children: [
            // Foto besar
            GestureDetector(
              onTap: () async {
                final picker = ImagePicker();
                final picked = await picker.pickImage(source: ImageSource.gallery, imageQuality: 80);
                if (picked != null) {
                  state.setPhotocardImage(card.id, File(picked.path));
                  Navigator.pop(ctx);
                }
              },
              child: Container(
                width: 100, height: 140,
                decoration: BoxDecoration(
                  color: Color(colors[1]),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: neon.withOpacity(0.4), width: 1),
                  boxShadow: [BoxShadow(color: neon.withOpacity(0.2), blurRadius: 12)],
                ),
                clipBehavior: Clip.hardEdge,
                child: imageFile != null
                    ? Image.file(imageFile, fit: BoxFit.cover)
                    : Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Icon(Icons.add_photo_alternate_outlined, size: 32, color: neon.withOpacity(0.6)),
                  const SizedBox(height: 8),
                  Text('Tambah\nfoto', textAlign: TextAlign.center, style: TextStyle(fontSize: 11, color: neon.withOpacity(0.6))),
                ]),
              ),
            ),
            const SizedBox(width: 16),

            // Info kartu
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(member.name, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: neon)),
              const SizedBox(height: 4),
              Text(card.eventName, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: kWhite)),
              const SizedBox(height: 4),
              Text('${card.eventType} · ${card.date}', style: const TextStyle(fontSize: 11, color: kTextMuted)),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: kNeonBlue.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: kNeonBlue.withOpacity(0.3)),
                ),
                child: Text(card.formattedPrice, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: kNeonCyan)),
              ),
              const SizedBox(height: 12),
              // Toggle owned
              GestureDetector(
                onTap: () {
                  state.toggleOwned(card.id);
                  Navigator.pop(ctx);
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: card.isOwned ? const Color(0xFF00FF9D).withOpacity(0.15) : kBgSurface,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: card.isOwned ? const Color(0xFF00FF9D).withOpacity(0.5) : kBorder),
                  ),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    Icon(card.isOwned ? Icons.check_circle_rounded : Icons.check_circle_outline_rounded,
                        size: 16, color: card.isOwned ? const Color(0xFF00FF9D) : kTextMuted),
                    const SizedBox(width: 6),
                    Text(card.isOwned ? 'Sudah punya' : 'Belum punya',
                        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: card.isOwned ? const Color(0xFF00FF9D) : kTextMuted)),
                  ]),
                ),
              ),
            ])),
          ]),
          const SizedBox(height: 16),
        ]),
      ),
    );
  }
}