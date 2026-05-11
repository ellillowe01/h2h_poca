// lib/models/app_state.dart
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'dart:io';
import 'photocard.dart';
import '../data/h2h_data.dart';

class AppState extends ChangeNotifier {
  // ─── Auth ─────────────────────────────────────────────
  final GoogleSignIn _googleSignIn = GoogleSignIn(scopes: ['email', 'profile']);
  GoogleSignInAccount? _currentUser;
  bool _isSigningIn = false;

  GoogleSignInAccount? get currentUser => _currentUser;
  bool get isSignedIn => _currentUser != null;
  bool get isSigningIn => _isSigningIn;

  AppState() {
    _googleSignIn.onCurrentUserChanged.listen((account) {
      _currentUser = account;
      notifyListeners();
    });
    _googleSignIn.signInSilently();
  }

  Future<void> signInWithGoogle() async {
    _isSigningIn = true;
    notifyListeners();
    try {
      await _googleSignIn.signIn();
    } catch (e) {
      debugPrint('Sign in error: $e');
    }
    _isSigningIn = false;
    notifyListeners();
  }

  Future<void> signOut() async {
    await _googleSignIn.signOut();
    _currentUser = null;
    notifyListeners();
  }

  // ─── Photocard data ───────────────────────────────────
  List<Photocard> _photocards = List.from(allPhotocards);
  String _selectedMemberId = 'all';
  String _selectedEventType = 'Semua';

  // Map: photocardId -> File foto dari galeri (sementara)
  final Map<String, File> _photocardImages = {};

  List<Photocard> get photocards => _photocards;
  String get selectedMemberId => _selectedMemberId;
  String get selectedEventType => _selectedEventType;
  Map<String, File> get photocardImages => _photocardImages;

  List<Photocard> get ownedCards => _photocards.where((p) => p.isOwned).toList();
  List<Photocard> get wishlistCards => _photocards.where((p) => p.isWishlist && !p.isOwned).toList();
  int get totalCollectionValue => ownedCards.fold(0, (sum, p) => sum + p.price);

  Map<String, int> get ownedPerMember {
    Map<String, int> result = {};
    for (var member in h2hMembers) {
      result[member.id] = ownedCards.where((p) => p.memberId == member.id).length;
    }
    return result;
  }

  List<Photocard> get filteredPhotocards {
    var list = _selectedMemberId == 'all'
        ? _photocards
        : _photocards.where((p) => p.memberId == _selectedMemberId).toList();
    if (_selectedEventType != 'Semua') {
      list = list.where((p) => p.eventType == _selectedEventType).toList();
    }
    return list;
  }

  List<Photocard> get trendingCards {
    var sorted = List<Photocard>.from(_photocards);
    sorted.sort((a, b) => b.priceChangePercent.abs().compareTo(a.priceChangePercent.abs()));
    return sorted.take(5).toList();
  }

  // Kartu per album
  List<Photocard> getCardsForAlbum(String albumId) =>
      _photocards.where((p) => p.albumId == albumId).toList();

  void setSelectedMember(String memberId) {
    _selectedMemberId = memberId;
    notifyListeners();
  }

  void setSelectedEventType(String eventType) {
    _selectedEventType = eventType;
    notifyListeners();
  }

  void toggleOwned(String id) {
    final idx = _photocards.indexWhere((p) => p.id == id);
    if (idx != -1) {
      _photocards[idx] = _photocards[idx].copyWith(isOwned: !_photocards[idx].isOwned);
      notifyListeners();
    }
  }

  void toggleWishlist(String id) {
    final idx = _photocards.indexWhere((p) => p.id == id);
    if (idx != -1) {
      _photocards[idx] = _photocards[idx].copyWith(isWishlist: !_photocards[idx].isWishlist);
      notifyListeners();
    }
  }

  // Simpan foto photocard (sementara di memory)
  void setPhotocardImage(String photocardId, File imageFile) {
    _photocardImages[photocardId] = imageFile;
    notifyListeners();
  }

  File? getPhotocardImage(String photocardId) => _photocardImages[photocardId];

  double albumCompletionRate(String albumId) {
    final album = h2hAlbums.firstWhere((a) => a.id == albumId, orElse: () => h2hAlbums.first);
    final owned = ownedCards.where((p) => p.albumId == albumId).length;
    return owned / album.totalCards;
  }
}