import '../models/notice_item.dart';

/// Sample notices (a copy of `assets/mock/notices.json`) so the screen can be
/// built before the data layer exists. Replaced by the repository in commit 3.

/// The mock `server_time` (19:30), used for "30 min ago" labels.
final sampleNow = DateTime(2026, 12, 10, 19, 30);

DateTime _at(String hms) {
  final p = hms.split(':').map(int.parse).toList();
  return DateTime(2026, 12, 10, p[0], p[1], p[2]);
}

final sampleNotices = <NoticeItem>[
  NoticeItem(
    id: 'n_001',
    category: NoticeCategory.classes,
    titleEn: 'Class rescheduled',
    titleBn: 'ক্লাসের সময় পরিবর্তন',
    bodyEn: 'Tomorrow\'s Math class moves from 4 PM to 5 PM.',
    bodyBn: 'আগামীকালের গণিত ক্লাস বিকাল ৪টার বদলে ৫টায় হবে।',
    publishedAt: _at('09:45:00'),
    isRead: false,
  ),
  NoticeItem(
    id: 'n_002',
    category: NoticeCategory.general,
    titleEn: 'Holiday notice',
    titleBn: 'ছুটির বিজ্ঞপ্তি',
    bodyEn: 'Classes will be off on Monday for the national holiday.',
    bodyBn: 'জাতীয় ছুটির কারণে সোমবার ক্লাস বন্ধ থাকবে।',
    publishedAt: _at('11:59:59'),
    isRead: true,
  ),
  NoticeItem(
    id: 'n_003',
    category: NoticeCategory.exams,
    titleEn: 'Exam reminder',
    titleBn: 'পরীক্ষার অনুস্মারক',
    bodyEn: 'Model Test 2 starts tomorrow at 10 AM. Be ready 10 minutes early.',
    bodyBn:
        'মডেল টেস্ট ২ আগামীকাল সকাল ১০টায় শুরু হবে। ১০ মিনিট আগে প্রস্তুত থাকুন।',
    publishedAt: _at('16:00:01'),
    isRead: false,
  ),
  NoticeItem(
    id: 'n_004',
    category: NoticeCategory.general,
    titleEn: 'App update available',
    titleBn: 'অ্যাপের নতুন সংস্করণ এসেছে',
    bodyEn: 'Update the app to get the latest fixes and features.',
    bodyBn: 'সর্বশেষ ফিক্স ও ফিচার পেতে অ্যাপ আপডেট করুন।',
    publishedAt: _at('17:30:00'),
    isRead: true,
  ),
  NoticeItem(
    id: 'n_005',
    category: NoticeCategory.classes,
    titleEn: 'Live class recording available',
    titleBn: 'লাইভ ক্লাসের রেকর্ডিং পাওয়া যাচ্ছে',
    bodyEn: 'Yesterday\'s English class recording is now available.',
    bodyBn: 'গতকালের ইংরেজি ক্লাসের রেকর্ডিং এখন পাওয়া যাচ্ছে।',
    publishedAt: _at('19:00:00'),
    isRead: true,
  ),
  NoticeItem(
    id: 'n_006',
    category: NoticeCategory.exams,
    titleEn: 'Admit cards ready',
    titleBn: 'প্রবেশপত্র প্রস্তুত',
    bodyEn: 'Download your admit card for Model Test 2 before Friday.',
    bodyBn: 'শুক্রবারের আগে মডেল টেস্ট ২-এর প্রবেশপত্র ডাউনলোড করুন।',
    publishedAt: _at('08:30:00'),
    isRead: true,
    link: 'https://example.com/admit-card',
  ),
  NoticeItem(
    id: 'n_007',
    category: NoticeCategory.classes,
    titleEn: 'Physics lab moved',
    titleBn: 'পদার্থবিজ্ঞান ল্যাব স্থানান্তর',
    bodyEn: 'This week\'s Physics lab is in Room 204 instead of Room 110.',
    bodyBn:
        'এই সপ্তাহের পদার্থবিজ্ঞান ল্যাব ১১০ নম্বরের বদলে ২০৪ নম্বর কক্ষে হবে।',
    publishedAt: _at('10:15:00'),
    isRead: false,
  ),
  NoticeItem(
    id: 'n_008',
    category: NoticeCategory.general,
    titleEn: 'Library hours extended',
    titleBn: 'লাইব্রেরির সময় বাড়ানো হয়েছে',
    bodyEn: 'The library stays open until 8 PM during exam weeks.',
    bodyBn: 'পরীক্ষার সপ্তাহগুলোতে লাইব্রেরি রাত ৮টা পর্যন্ত খোলা থাকবে।',
    publishedAt: _at('12:30:00'),
    isRead: true,
  ),
  NoticeItem(
    id: 'n_009',
    category: NoticeCategory.exams,
    titleEn: 'Model Test 1 results',
    titleBn: 'মডেল টেস্ট ১-এর ফলাফল',
    bodyEn:
        'Results for Model Test 1 are published. Check your score from the results page.',
    bodyBn:
        'মডেল টেস্ট ১-এর ফলাফল প্রকাশিত হয়েছে। ফলাফল পাতা থেকে আপনার নম্বর দেখুন।',
    publishedAt: _at('13:20:00'),
    isRead: false,
    link: 'https://example.com/results',
  ),
  NoticeItem(
    id: 'n_010',
    category: NoticeCategory.general,
    titleEn: 'Fee reminder',
    titleBn: 'ফি পরিশোধের অনুস্মারক',
    bodyEn: 'Please pay this month\'s tuition fee by the 15th.',
    bodyBn: 'অনুগ্রহ করে ১৫ তারিখের মধ্যে এই মাসের বেতন পরিশোধ করুন।',
    publishedAt: _at('14:05:00'),
    isRead: true,
  ),
  NoticeItem(
    id: 'n_011',
    category: NoticeCategory.classes,
    titleEn: 'Extra Chemistry class',
    titleBn: 'রসায়নের অতিরিক্ত ক্লাস',
    bodyEn: 'An extra Chemistry class is set for Saturday at 3 PM.',
    bodyBn: 'শনিবার বিকাল ৩টায় রসায়নের একটি অতিরিক্ত ক্লাস হবে।',
    publishedAt: _at('15:40:00'),
    isRead: false,
  ),
  NoticeItem(
    id: 'n_012',
    category: NoticeCategory.general,
    titleEn: 'Sports day registration',
    titleBn: 'ক্রীড়া দিবসের নিবন্ধন',
    bodyEn: 'Register for Sports Day events by Thursday. Forms are online.',
    bodyBn:
        'বৃহস্পতিবারের মধ্যে ক্রীড়া দিবসের ইভেন্টে নিবন্ধন করুন। ফর্ম অনলাইনে আছে।',
    publishedAt: _at('18:10:00'),
    isRead: false,
    link: 'https://example.com/sports-day',
  ),
];
