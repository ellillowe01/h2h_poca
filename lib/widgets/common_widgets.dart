// lib/widgets/common_widgets.dart
import 'package:flutter/material.dart';
import '../models/photocard.dart';
import '../data/h2h_data.dart';

// ─── H2H Dark Neon Color Palette ─────────────────────────
const Color kBg          = Color(0xFF04091A); // near-black navy
const Color kBgCard      = Color(0xFF0A1128); // dark navy card
const Color kBgSurface   = Color(0xFF0F1A35); // slightly lighter
const Color kNeonBlue    = Color(0xFF00BFFF); // H2H sky blue neon
const Color kNeonCyan    = Color(0xFF00EFFF); // bright cyan
const Color kNeonPurple  = Color(0xFF9B7BFF); // soft purple accent
const Color kSkyBlue     = Color(0xFF7BC8FF); // muted sky blue
const Color kWhite       = Color(0xFFEEF6FF); // cool white
const Color kTextMuted   = Color(0xFF5B7AA8); // muted blue-grey
const Color kBorder      = Color(0xFF1A2D52); // subtle border
const Color kGlowBlue    = Color(0xFF00BFFF); // glow color

// ─── Gradient utama app ───────────────────────────────────
const LinearGradient kNeonGradient = LinearGradient(
  colors: [kNeonBlue, kNeonPurple],
  begin: Alignment.centerLeft,
  end: Alignment.centerRight,
);

// ─── Avatar member ────────────────────────────────────────
class MemberAvatar extends StatelessWidget {
  final Member member;
  final bool isSelected;
  final VoidCallback? onTap;
  const MemberAvatar({super.key, required this.member, this.isSelected = false, this.onTap});

  @override
  Widget build(BuildContext context) {
    final colors = memberColors[member.colorIndex % memberColors.length];
    final neon = Color(colors[0]);
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 48, height: 48,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Color(colors[1]),
              border: Border.all(
                color: isSelected ? neon : kBorder,
                width: isSelected ? 2.5 : 1,
              ),
              boxShadow: isSelected ? [BoxShadow(color: neon.withOpacity(0.5), blurRadius: 10, spreadRadius: 1)] : null,
            ),
            alignment: Alignment.center,
            child: Text(member.initials, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: isSelected ? neon : kSkyBlue)),
          ),
          const SizedBox(height: 4),
          Text(member.name, style: TextStyle(fontSize: 10, color: isSelected ? kNeonBlue : kTextMuted, fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal)),
        ],
      ),
    );
  }
}

// ─── Placeholder photocard ────────────────────────────────
class PocaPlaceholder extends StatelessWidget {
  final String memberId;
  final double width;
  final double height;
  const PocaPlaceholder({super.key, required this.memberId, this.width = 52, this.height = 72});

  @override
  Widget build(BuildContext context) {
    final member = h2hMembers.firstWhere((m) => m.id == memberId, orElse: () => h2hMembers.first);
    final colors = memberColors[member.colorIndex % memberColors.length];
    final neon = Color(colors[0]);
    return Container(
      width: width, height: height,
      decoration: BoxDecoration(
        color: Color(colors[1]),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: neon.withOpacity(0.4), width: 0.8),
        boxShadow: [BoxShadow(color: neon.withOpacity(0.15), blurRadius: 8)],
      ),
      alignment: Alignment.center,
      child: Icon(Icons.photo_camera_outlined, size: width * 0.38, color: neon.withOpacity(0.7)),
    );
  }
}

// ─── Price badge ──────────────────────────────────────────
class PriceBadge extends StatelessWidget {
  final String price;
  const PriceBadge({super.key, required this.price});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: kNeonBlue.withOpacity(0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: kNeonBlue.withOpacity(0.4), width: 0.8),
      ),
      child: Text(price, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: kNeonCyan)),
    );
  }
}

// ─── Perubahan harga ──────────────────────────────────────
class PriceChangeBadge extends StatelessWidget {
  final int percent;
  const PriceChangeBadge({super.key, required this.percent});
  @override
  Widget build(BuildContext context) {
    if (percent == 0) return const SizedBox.shrink();
    final isUp = percent > 0;
    return Text(
      '${isUp ? '↑' : '↓'} ${percent.abs()}%',
      style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: isUp ? const Color(0xFF00FF9D) : const Color(0xFFFF5E7D)),
    );
  }
}

// ─── Photocard list tile ──────────────────────────────────
class PhotocardListTile extends StatelessWidget {
  final Photocard card;
  final VoidCallback? onWishlistTap;
  final VoidCallback? onOwnedTap;
  final bool showOwnedToggle;
  const PhotocardListTile({super.key, required this.card, this.onWishlistTap, this.onOwnedTap, this.showOwnedToggle = false});

  String get memberName {
    final m = h2hMembers.firstWhere((m) => m.id == card.memberId, orElse: () => h2hMembers.first);
    return m.name;
  }

  @override
  Widget build(BuildContext context) {
    final member = h2hMembers.firstWhere((m) => m.id == card.memberId, orElse: () => h2hMembers.first);
    final neon = Color(memberColors[member.colorIndex % memberColors.length][0]);
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: kBgCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: kBorder, width: 0.8),
        boxShadow: [BoxShadow(color: neon.withOpacity(0.06), blurRadius: 12, offset: const Offset(0, 2))],
      ),
      child: Row(
        children: [
          PocaPlaceholder(memberId: card.memberId),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('$memberName — ${card.eventName}', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: kWhite), maxLines: 1, overflow: TextOverflow.ellipsis),
              const SizedBox(height: 2),
              Text('${card.eventType} · ${card.date}', style: const TextStyle(fontSize: 11, color: kTextMuted)),
              const SizedBox(height: 6),
              Row(children: [PriceBadge(price: card.formattedPrice), const SizedBox(width: 6), PriceChangeBadge(percent: card.priceChangePercent)]),
            ]),
          ),
          Column(children: [
            if (showOwnedToggle) ...[
              GestureDetector(
                onTap: onOwnedTap,
                child: Icon(card.isOwned ? Icons.check_circle_rounded : Icons.check_circle_outline_rounded,
                    color: card.isOwned ? const Color(0xFF00FF9D) : kTextMuted, size: 22),
              ),
              const SizedBox(height: 6),
            ],
            GestureDetector(
              onTap: onWishlistTap,
              child: Icon(card.isWishlist ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                  color: card.isWishlist ? kNeonBlue : kTextMuted, size: 22),
            ),
          ]),
        ],
      ),
    );
  }
}

// ─── Filter pill ──────────────────────────────────────────
class FilterPill extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  const FilterPill({super.key, required this.label, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          gradient: isSelected ? kNeonGradient : null,
          color: isSelected ? null : kBgSurface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: isSelected ? Colors.transparent : kBorder, width: 0.8),
          boxShadow: isSelected ? [BoxShadow(color: kNeonBlue.withOpacity(0.3), blurRadius: 8)] : null,
        ),
        child: Text(label, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: isSelected ? Colors.white : kTextMuted)),
      ),
    );
  }
}

// ─── Section label ────────────────────────────────────────
class SectionLabel extends StatelessWidget {
  final String text;
  const SectionLabel({super.key, required this.text});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 18, bottom: 10),
      child: Row(children: [
        Container(width: 3, height: 14, decoration: BoxDecoration(gradient: kNeonGradient, borderRadius: BorderRadius.circular(2))),
        const SizedBox(width: 8),
        Text(text.toUpperCase(), style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1.2, color: kSkyBlue)),
      ]),
    );
  }
}

// ─── Neon divider ─────────────────────────────────────────
class NeonDivider extends StatelessWidget {
  const NeonDivider({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 0.5,
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [Colors.transparent, kNeonBlue.withOpacity(0.3), Colors.transparent]),
      ),
    );
  }
}