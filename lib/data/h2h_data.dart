// lib/data/h2h_data.dart
import '../models/photocard.dart';

final List<Member> h2hMembers = [
  Member(id: 'carmen', name: 'Carmen', initials: 'CM', colorIndex: 0),
  Member(id: 'jiwoo',  name: 'Jiwoo',  initials: 'JW', colorIndex: 1),
  Member(id: 'yuha',   name: 'Yuha',   initials: 'YH', colorIndex: 2),
  Member(id: 'stella', name: 'Stella', initials: 'ST', colorIndex: 3),
  Member(id: 'juun',   name: 'Juun',   initials: 'JN', colorIndex: 4),
  Member(id: 'ana',    name: 'A-Na',   initials: 'AN', colorIndex: 5),
  Member(id: 'ian',    name: 'IAN',    initials: 'IN', colorIndex: 6),
  Member(id: 'yeon',   name: 'Ye-on',  initials: 'YN', colorIndex: 7),
];

final List<Album> h2hAlbums = [
  Album(id: 'thechase', title: 'The Chase',          type: '1st Single',     year: '2025', totalCards: 120, colorIndex: 0),
  Album(id: 'style',    title: 'STYLE',              type: '1st Digital',    year: '2025', totalCards: 40,  colorIndex: 1),
  Album(id: 'focus',    title: 'FOCUS',              type: '1st Mini Album', year: '2025', totalCards: 60,  colorIndex: 2),
  Album(id: 'rude',     title: 'RUDE!',              type: '2nd Digital',    year: '2026', totalCards: 30,  colorIndex: 3),
  Album(id: 'sg2026',   title: "Season's Greetings", type: '2026 SG',        year: '2025', totalCards: 16,  colorIndex: 4),
  Album(id: 'teleca',   title: 'TELECA 2025',        type: 'Kpop Rookie',    year: '2025', totalCards: 20,  colorIndex: 5),
];

// Neon H2H palette: [neon accent, dark bg]
const List<List<int>> memberColors = [
  [0xFF00D4FF, 0xFF003A4A], // Carmen  - neon cyan
  [0xFF7B8FFF, 0xFF1A1F4A], // Jiwoo   - neon periwinkle
  [0xFF00FFD4, 0xFF003A35], // Yuha    - neon teal
  [0xFFB57BFF, 0xFF2A1A4A], // Stella  - neon purple
  [0xFF00B4FF, 0xFF001A3A], // Juun    - neon blue
  [0xFFFF7BE8, 0xFF4A003A], // A-Na    - neon pink
  [0xFF7BFFC8, 0xFF003A25], // IAN     - neon mint
  [0xFFFFD47B, 0xFF3A2A00], // Ye-on   - neon gold
];

final List<Photocard> allPhotocards = [
  // THE CHASE
  Photocard(id:'tc_cm_01', memberId:'carmen', albumId:'thechase', eventType:'POB',       eventName:'Photobook vers.',       date:'Feb 2025', price:95000,  priceChangePercent:15,  isOwned:true),
  Photocard(id:'tc_cm_02', memberId:'carmen', albumId:'thechase', eventType:'POB',       eventName:'Apple Music POB',       date:'Feb 2025', price:120000, priceChangePercent:-5,  isOwned:true),
  Photocard(id:'tc_cm_03', memberId:'carmen', albumId:'thechase', eventType:'Fansign',   eventName:'Kmstation Fansign 1.0', date:'Mar 2025', price:90000,  priceChangePercent:12,  isOwned:true),
  Photocard(id:'tc_cm_04', memberId:'carmen', albumId:'thechase', eventType:'Fansign',   eventName:'Jakarta Fansign',       date:'Apr 2025', price:150000, priceChangePercent:25,  isOwned:true),
  Photocard(id:'tc_cm_05', memberId:'carmen', albumId:'thechase', eventType:'Lucky Draw', eventName:'Kmstation Lucky Draw', date:'Mar 2025', price:200000, priceChangePercent:30,  isOwned:true),
  Photocard(id:'tc_jw_01', memberId:'jiwoo',  albumId:'thechase', eventType:'POB',       eventName:'Photobook vers.',       date:'Feb 2025', price:90000,  priceChangePercent:10,  isOwned:true),
  Photocard(id:'tc_jw_02', memberId:'jiwoo',  albumId:'thechase', eventType:'POB',       eventName:'Apple Music POB',       date:'Feb 2025', price:110000, priceChangePercent:20,  isOwned:true),
  Photocard(id:'tc_jw_03', memberId:'jiwoo',  albumId:'thechase', eventType:'Fansign',   eventName:'Jakarta Fansign',       date:'Apr 2025', price:145000, priceChangePercent:22,  isOwned:true),
  Photocard(id:'tc_yh_01', memberId:'yuha',   albumId:'thechase', eventType:'POB',       eventName:'Apple Music POB',       date:'Feb 2025', price:105000, priceChangePercent:15,  isOwned:true),
  Photocard(id:'tc_yh_02', memberId:'yuha',   albumId:'thechase', eventType:'Fansign',   eventName:'Kmstation Fansign 2.0', date:'Mar 2025', price:92000,  priceChangePercent:10,  isOwned:true),
  Photocard(id:'tc_st_01', memberId:'stella', albumId:'thechase', eventType:'POB',       eventName:'Photobook vers.',       date:'Feb 2025', price:87000,  priceChangePercent:7,   isOwned:true),
  Photocard(id:'tc_st_02', memberId:'stella', albumId:'thechase', eventType:'Lucky Draw', eventName:'HMV Lucky Draw',       date:'Mar 2025', price:175000, priceChangePercent:18,  isOwned:true),
  Photocard(id:'tc_jn_01', memberId:'juun',   albumId:'thechase', eventType:'POB',       eventName:'Ktown4u POB',           date:'Feb 2025', price:95000,  priceChangePercent:15,  isOwned:true),
  Photocard(id:'tc_jn_02', memberId:'juun',   albumId:'thechase', eventType:'Fansign',   eventName:'Kmstation Fansign 3.0', date:'Apr 2025', price:98000,  priceChangePercent:20,  isOwned:true),
  Photocard(id:'tc_an_01', memberId:'ana',    albumId:'thechase', eventType:'POB',       eventName:'Smtown POB',            date:'Feb 2025', price:82000,  priceChangePercent:5,   isOwned:true),
  Photocard(id:'tc_an_02', memberId:'ana',    albumId:'thechase', eventType:'Fansign',   eventName:'Kmstation Fansign 1.0', date:'Mar 2025', price:86000,  priceChangePercent:8,   isOwned:true),
  Photocard(id:'tc_in_01', memberId:'ian',    albumId:'thechase', eventType:'POB',       eventName:'Dearmymuse POB',        date:'Feb 2025', price:88000,  priceChangePercent:10,  isOwned:true),
  Photocard(id:'tc_in_02', memberId:'ian',    albumId:'thechase', eventType:'Fansign',   eventName:'Kmstation Fansign 2.0', date:'Mar 2025', price:90000,  priceChangePercent:12,  isOwned:true),
  Photocard(id:'tc_yn_01', memberId:'yeon',   albumId:'thechase', eventType:'POB',       eventName:'Photobook vers.',       date:'Feb 2025', price:85000,  priceChangePercent:8,   isOwned:true),
  Photocard(id:'tc_yn_02', memberId:'yeon',   albumId:'thechase', eventType:'Fansign',   eventName:'Jakarta Fansign',       date:'Apr 2025', price:140000, priceChangePercent:20,  isOwned:true),

  // STYLE
  Photocard(id:'st_cm_01', memberId:'carmen', albumId:'style', eventType:'Lucky Draw', eventName:'Everline LD 1.0',  date:'Jun 2025', price:110000, priceChangePercent:18, isOwned:true),
  Photocard(id:'st_cm_02', memberId:'carmen', albumId:'style', eventType:'Lucky Draw', eventName:'Ktown4u LD 2.0',  date:'Jul 2025', price:130000, priceChangePercent:22, isOwned:true),
  Photocard(id:'st_jw_01', memberId:'jiwoo',  albumId:'style', eventType:'Lucky Draw', eventName:'Everline LD 1.0', date:'Jun 2025', price:105000, priceChangePercent:15, isOwned:true),
  Photocard(id:'st_jw_02', memberId:'jiwoo',  albumId:'style', eventType:'Lucky Draw', eventName:'Mubeat LD 1.0',   date:'Jun 2025', price:88000,  priceChangePercent:8,  isOwned:true),
  Photocard(id:'st_yh_01', memberId:'yuha',   albumId:'style', eventType:'Lucky Draw', eventName:'Interasia LD 1.0',date:'Jun 2025', price:98000,  priceChangePercent:12, isOwned:true),
  Photocard(id:'st_st_01', memberId:'stella', albumId:'style', eventType:'Lucky Draw', eventName:'Mokketshop LD',   date:'Jun 2025', price:102000, priceChangePercent:14, isOwned:true),
  Photocard(id:'st_jn_01', memberId:'juun',   albumId:'style', eventType:'Lucky Draw', eventName:'Ktown4u LD 1.0',  date:'Jun 2025', price:108000, priceChangePercent:16, isOwned:true),
  Photocard(id:'st_an_01', memberId:'ana',    albumId:'style', eventType:'Lucky Draw', eventName:'Jump Up LD 1.0',  date:'Jun 2025', price:92000,  priceChangePercent:9,  isOwned:true),
  Photocard(id:'st_in_01', memberId:'ian',    albumId:'style', eventType:'Lucky Draw', eventName:'Everline LD 2.0', date:'Jul 2025', price:115000, priceChangePercent:20, isOwned:true),
  Photocard(id:'st_yn_01', memberId:'yeon',   albumId:'style', eventType:'Lucky Draw', eventName:'Ktown4u LD 2.0',  date:'Jul 2025', price:125000, priceChangePercent:18, isOwned:true),

  // FOCUS
  Photocard(id:'fc_cm_01', memberId:'carmen', albumId:'focus', eventType:'POB',     eventName:'Apple Music POB',       date:'Oct 2025', price:130000, priceChangePercent:20, isOwned:true),
  Photocard(id:'fc_cm_02', memberId:'carmen', albumId:'focus', eventType:'Fansign', eventName:'Starriver Fansign 1.0', date:'Nov 2025', price:145000, priceChangePercent:25, isOwned:true),
  Photocard(id:'fc_jw_01', memberId:'jiwoo',  albumId:'focus', eventType:'POB',     eventName:'Ktown4u POB',           date:'Oct 2025', price:125000, priceChangePercent:18, isOwned:true),
  Photocard(id:'fc_jw_02', memberId:'jiwoo',  albumId:'focus', eventType:'Fansign', eventName:'Bangkok Fansign',       date:'Des 2025', price:180000, priceChangePercent:30, isOwned:true),
  Photocard(id:'fc_yh_01', memberId:'yuha',   albumId:'focus', eventType:'POB',     eventName:'Apple Music POB',       date:'Oct 2025', price:128000, priceChangePercent:18, isOwned:true),
  Photocard(id:'fc_yh_02', memberId:'yuha',   albumId:'focus', eventType:'Fansign', eventName:'Starriver Fansign 2.0', date:'Nov 2025', price:142000, priceChangePercent:22, isOwned:true),
  Photocard(id:'fc_st_01', memberId:'stella', albumId:'focus', eventType:'POB',     eventName:'Weverse POB',           date:'Oct 2025', price:115000, priceChangePercent:14, isOwned:true),
  Photocard(id:'fc_jn_01', memberId:'juun',   albumId:'focus', eventType:'POB',     eventName:'Makestar POB',          date:'Oct 2025', price:122000, priceChangePercent:16, isOwned:true),
  Photocard(id:'fc_an_01', memberId:'ana',    albumId:'focus', eventType:'POB',     eventName:'Apple Music POB',       date:'Oct 2025', price:120000, priceChangePercent:15, isOwned:true),
  Photocard(id:'fc_in_01', memberId:'ian',    albumId:'focus', eventType:'Fansign', eventName:'Bangkok Fansign',       date:'Des 2025', price:175000, priceChangePercent:28, isOwned:true),
  Photocard(id:'fc_yn_01', memberId:'yeon',   albumId:'focus', eventType:'POB',     eventName:'Ny Music POB',          date:'Oct 2025', price:118000, priceChangePercent:15, isOwned:true),

  // RUDE!
  Photocard(id:'rd_cm_01', memberId:'carmen', albumId:'rude', eventType:'Lucky Draw', eventName:'Apple Music LD',      date:'Feb 2026', price:155000, priceChangePercent:28, isOwned:true),
  Photocard(id:'rd_jw_01', memberId:'jiwoo',  albumId:'rude', eventType:'Lucky Draw', eventName:'Ktown4u LD',          date:'Feb 2026', price:148000, priceChangePercent:25, isOwned:true),
  Photocard(id:'rd_yh_01', memberId:'yuha',   albumId:'rude', eventType:'Lucky Draw', eventName:'QQ Music Lucky Draw', date:'Mar 2026', price:165000, priceChangePercent:30, isOwned:true),
  Photocard(id:'rd_st_01', memberId:'stella', albumId:'rude', eventType:'Lucky Draw', eventName:'Apple Music LD 2.0',  date:'Mar 2026', price:152000, priceChangePercent:24, isOwned:true),
  Photocard(id:'rd_jn_01', memberId:'juun',   albumId:'rude', eventType:'Lucky Draw', eventName:'Hellolive LD 2.0',    date:'Feb 2026', price:145000, priceChangePercent:20, isOwned:true),
  Photocard(id:'rd_an_01', memberId:'ana',    albumId:'rude', eventType:'Lucky Draw', eventName:'Jump Up LD',          date:'Feb 2026', price:138000, priceChangePercent:18, isOwned:true),
  Photocard(id:'rd_in_01', memberId:'ian',    albumId:'rude', eventType:'Lucky Draw', eventName:'Kpopnara LD',         date:'Feb 2026', price:142000, priceChangePercent:20, isOwned:true),
  Photocard(id:'rd_yn_01', memberId:'yeon',   albumId:'rude', eventType:'Lucky Draw', eventName:'QQ Music Lucky Draw', date:'Mar 2026', price:160000, priceChangePercent:28, isOwned:true),

  // WISHLIST
  Photocard(id:'wl_jn_01', memberId:'juun',   albumId:'thechase', eventType:'Fansign',    eventName:'Ktown4u Fansign',     date:'Mar 2025', price:200000, priceChangePercent:35, isWishlist:true),
  Photocard(id:'wl_an_01', memberId:'ana',    albumId:'focus',    eventType:'Fansign',    eventName:'Bangkok Fansign',     date:'Des 2025', price:190000, priceChangePercent:28, isWishlist:true),
  Photocard(id:'wl_in_01', memberId:'ian',    albumId:'style',    eventType:'Lucky Draw', eventName:'QQ Starlight Cards',  date:'Jun 2025', price:145000, priceChangePercent:22, isWishlist:true),
  Photocard(id:'wl_yn_01', memberId:'yeon',   albumId:'sg2026',   eventType:'Event',      eventName:'Birthday 2026 Box',   date:'Jan 2026', price:250000, priceChangePercent:40, isWishlist:true),
  Photocard(id:'wl_st_01', memberId:'stella', albumId:'rude',     eventType:'Lucky Draw', eventName:'Kpopnara LD',         date:'Feb 2026', price:168000, priceChangePercent:26, isWishlist:true),
];