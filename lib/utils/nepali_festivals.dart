import '../models/nepali_date_model.dart';

class NepaliFestivals {
  static const Map<String, List<Festival>> _festivals = {
    // Baisakh (1st month)
    '1-1': [Festival(name: 'नयाँ वर्ष', description: 'Nepali New Year', isPublicHoliday: true)],
    '1-11': [Festival(name: 'लोकतन्त्र दिवस', description: 'Democracy Day', isPublicHoliday: true)],
    
    // Jestha (2nd month)
    '2-15': [Festival(name: 'बुद्ध जयन्ती', description: 'Buddha Jayanti', isPublicHoliday: true)],
    
    // Ashadh (3rd month)
    '3-15': [Festival(name: 'गुरु पूर्णिमा', description: 'Guru Purnima')],
    
    // Shrawan (4th month)
    '4-1': [Festival(name: 'श्रावण सक्रान्ति', description: 'Shrawan Sankranti')],
    '4-15': [Festival(name: 'जनै पूर्णिमा', description: 'Janai Purnima', isPublicHoliday: true)],
    '4-23': [Festival(name: 'गाई जात्रा', description: 'Gai Jatra')],
    
    // Bhadra (5th month)
    '5-3': [Festival(name: 'कृष्ण जन्माष्टमी', description: 'Krishna Janmashtami', isPublicHoliday: true)],
    '5-18': [Festival(name: 'तीज', description: 'Teej', isPublicHoliday: true)],
    
    // Ashwin (6th month)
    '6-1': [Festival(name: 'घटस्थापना', description: 'Ghatasthapana')],
    '6-7': [Festival(name: 'फुलपाती', description: 'Fulpati')],
    '6-8': [Festival(name: 'महाअष्टमी', description: 'Maha Ashtami')],
    '6-9': [Festival(name: 'नवमी', description: 'Navami')],
    '6-10': [Festival(name: 'दशैं', description: 'Dashain', isPublicHoliday: true)],
    
    // Kartik (7th month)
    '7-14': [Festival(name: 'दीपावली', description: 'Deepawali', isPublicHoliday: true)],
    '7-15': [Festival(name: 'गोवर्धन पूजा', description: 'Govardhan Puja')],
    '7-16': [Festival(name: 'भाई टीका', description: 'Bhai Tika', isPublicHoliday: true)],
    
    // Mangsir (8th month)
    '8-8': [Festival(name: 'छठ', description: 'Chhath', isPublicHoliday: true)],
    
    // Poush (9th month)
    '9-1': [Festival(name: 'पौष सक्रान्ति', description: 'Poush Sankranti')],
    '9-15': [Festival(name: 'पौष पूर्णिमा', description: 'Poush Purnima')],
    
    // Magh (10th month)
    '10-1': [Festival(name: 'माघ सक्रान्ति', description: 'Magh Sankranti')],
    '10-15': [Festival(name: 'माघ पूर्णिमा', description: 'Magh Purnima')],
    
    // Falgun (11th month)
    '11-11': [Festival(name: 'शिवरात्री', description: 'Shivaratri', isPublicHoliday: true)],
    '11-29': [Festival(name: 'होली', description: 'Holi', isPublicHoliday: true)],
    
    // Chaitra (12th month)
    '12-1': [Festival(name: 'चैत्र सक्रान्ति', description: 'Chaitra Sankranti')],
    '12-8': [Festival(name: 'चैत्र दशैं', description: 'Chaitra Dashain')],
  };

  static List<Festival> getFestivals(int month, int day) {
    final key = '$month-$day';
    return _festivals[key] ?? [];
  }

  static bool hasPublicHoliday(int month, int day) {
    final festivals = getFestivals(month, day);
    return festivals.any((festival) => festival.isPublicHoliday);
  }
}