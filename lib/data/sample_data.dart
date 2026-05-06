import '../models/category.dart';
import '../models/feed_item.dart';
import '../models/user.dart';
import '../models/chat.dart';
import '../models/notification.dart' as app_notif;
import '../models/leaderboard_user.dart';

class SampleData {
  static final user = AppUser(
    id: 'u-001',
    name: 'Hamza Ali',
    phone: '+92 300 1234567',
    city: 'Lahore',
    gradIndex: 1,
    initials: 'HA',
    trustPoints: 1840,
    finds: 12,
    returns: 9,
    rating: 4.8,
    badges: ['Trusted Finder', 'Community Hero'],
    rank: 14,
  );

  static final cities = [
    'Lahore', 'Karachi', 'Islamabad', 'Rawalpindi',
    'Faisalabad', 'Multan', 'Peshawar', 'Quetta',
  ];

  static final categories = [
    Category(id: 'phone', label: 'Phone', iconCode: 'mobile_screen', gradIndex: 2),
    Category(id: 'wallet', label: 'Wallet', iconCode: 'wallet', gradIndex: 0),
    Category(id: 'keys', label: 'Keys', iconCode: 'key', gradIndex: 6),
    Category(id: 'docs', label: 'Docs', iconCode: 'id_card', gradIndex: 5),
    Category(id: 'bag', label: 'Bag', iconCode: 'bag_shopping', gradIndex: 4),
    Category(id: 'pets', label: 'Pets', iconCode: 'paw', gradIndex: 3),
    Category(id: 'person', label: 'Person', iconCode: 'user', gradIndex: 8),
    Category(id: 'other', label: 'Other', iconCode: 'box', gradIndex: 7),
  ];

  static final lostItems = [
    FeedItem(
      id: 'L-101', type: ItemType.lost, cat: 'phone',
      title: 'iPhone 13 Pro (Sierra Blue)',
      loc: 'Liberty Market, Lahore', city: 'Lahore', dist: '1.2 km',
      time: '32 min ago', reward: 15000, gradIndex: 2, iconCode: 'mobile_screen',
      thumb: 'https://images.unsplash.com/photo-1632661674596-df8be0860f1e?w=400&h=300&fit=crop',
      desc: 'Lost in food court area near Salt n Pepper. Has black Spigen case with cracked corner. Lock screen has my daughter\'s photo.',
      owner: OwnerInfo(name: 'Sara Khan', initials: 'SK', gradIndex: 4, rating: 4.9, posts: 3),
      tags: ['Phone', '3 hrs', 'Reward'], status: ItemStatus.active,
      securityQ1: 'Phone case color?', securityA1: 'Black Spigen with cracked corner',
      securityQ2: 'Lock screen photo?', securityA2: 'Daughter photo',
    ),
    FeedItem(
      id: 'L-102', type: ItemType.lost, cat: 'wallet',
      title: 'Brown Leather Wallet — CNIC, ATM',
      loc: 'F-7 Markaz, Islamabad', city: 'Islamabad', dist: '3.4 km',
      time: '2 hrs ago', reward: 5000, gradIndex: 0, iconCode: 'wallet',
      thumb: 'https://images.unsplash.com/photo-1627123424574-724758594e93?w=400&h=300&fit=crop',
      desc: 'Brown leather wallet with my CNIC, HBL debit card, and Rs. 8,000 cash. Last seen at Centaurus parking.',
      owner: OwnerInfo(name: 'Bilal Ahmed', initials: 'BA', gradIndex: 5, rating: 4.7, posts: 1),
      tags: ['Wallet', '2 hrs', 'Reward'], status: ItemStatus.active,
      securityQ1: 'Which bank card inside?', securityA1: 'HBL debit card',
      securityQ2: 'How much cash?', securityA2: 'Rs 8000',
    ),
    FeedItem(
      id: 'L-103', type: ItemType.lost, cat: 'keys',
      title: 'Honda Civic Keys + Office Tag',
      loc: 'Gulshan-e-Iqbal, Karachi', city: 'Karachi', dist: '5.1 km',
      time: '5 hrs ago', reward: 0, gradIndex: 6, iconCode: 'key',
      thumb: 'https://images.unsplash.com/photo-1558618666-fcd25c85f82e?w=400&h=300&fit=crop',
      desc: 'Black Honda Civic key fob with red lanyard saying "TCS Express". Dropped near Bin Hashim pharmacy.',
      owner: OwnerInfo(name: 'Faisal Iqbal', initials: 'FI', gradIndex: 1, rating: 4.6, posts: 2),
      tags: ['Keys', '5 hrs'], status: ItemStatus.active,
    ),
    FeedItem(
      id: 'L-104', type: ItemType.lost, cat: 'docs',
      title: 'CNIC + Passport in Blue Folder',
      loc: 'Saddar, Rawalpindi', city: 'Rawalpindi', dist: '8.2 km',
      time: '1 day ago', reward: 10000, gradIndex: 5, iconCode: 'id_card',
      thumb: 'https://images.unsplash.com/photo-1554224155-6726b3ff858f?w=400&h=300&fit=crop',
      desc: 'Sky blue plastic folder containing my CNIC, Passport, and degree attestation papers. Critical documents!',
      owner: OwnerInfo(name: 'Ayesha Tariq', initials: 'AT', gradIndex: 3, rating: 5.0, posts: 1),
      tags: ['Docs', '1 day', 'Urgent'], status: ItemStatus.active,
    ),
    FeedItem(
      id: 'L-105', type: ItemType.lost, cat: 'pets',
      title: 'Golden Retriever (Max)',
      loc: 'Model Town Park, Lahore', city: 'Lahore', dist: '4.5 km',
      time: '2 days ago', reward: 25000, gradIndex: 3, iconCode: 'paw',
      thumb: 'https://images.unsplash.com/photo-1552053831-71594a27632d?w=400&h=300&fit=crop',
      desc: 'Very friendly 2 year old Golden Retriever. Wearing a blue collar with a bone-shaped tag. Scared of loud noises.',
      owner: OwnerInfo(name: 'Ali Khan', initials: 'AK', gradIndex: 7, rating: 4.2, posts: 2),
      tags: ['Pets', '2 days', 'High Reward'], status: ItemStatus.active,
    ),
    FeedItem(
      id: 'L-106', type: ItemType.lost, cat: 'bag',
      title: 'Black NorthFace Backpack',
      loc: 'DHA Phase 6, Karachi', city: 'Karachi', dist: '2.1 km',
      time: '6 hrs ago', reward: 2000, gradIndex: 4, iconCode: 'bag_shopping',
      thumb: 'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=400&h=300&fit=crop',
      desc: 'Contains university notes and a Lenovo laptop. Left at a cafe in DHA Phase 6.',
      owner: OwnerInfo(name: 'Zainab Abbas', initials: 'ZA', gradIndex: 2, rating: 4.9, posts: 1),
      tags: ['Bag', '6 hrs', 'Reward'], status: ItemStatus.active,
    ),
    FeedItem(
      id: 'L-107', type: ItemType.lost, cat: 'phone',
      title: 'Google Pixel 6',
      loc: 'Jinnah Park, Rawalpindi', city: 'Rawalpindi', dist: '3.0 km',
      time: '1 hr ago', reward: 8000, gradIndex: 2, iconCode: 'mobile_screen',
      thumb: 'https://images.unsplash.com/photo-1598327105666-5b89351cb31b?w=400&h=300&fit=crop',
      desc: 'Sorta Seafoam color. Has a clear case. Dropped while jogging.',
      owner: OwnerInfo(name: 'Omar Farooq', initials: 'OF', gradIndex: 0, rating: 4.5, posts: 4),
      tags: ['Phone', '1 hr', 'Reward'], status: ItemStatus.active,
    ),
    FeedItem(
      id: 'L-108', type: ItemType.lost, cat: 'wallet',
      title: 'Red Ladies Wallet',
      loc: 'Giga Mall, Islamabad', city: 'Islamabad', dist: '9.5 km',
      time: '4 hrs ago', reward: 0, gradIndex: 0, iconCode: 'wallet',
      thumb: 'https://images.unsplash.com/photo-1590845947376-2638caa89309?w=400&h=300&fit=crop',
      desc: 'Red GUESS wallet. Contains debit cards and family photos.',
      owner: OwnerInfo(name: 'Sana Malik', initials: 'SM', gradIndex: 6, rating: 5.0, posts: 1),
      tags: ['Wallet', '4 hrs'], status: ItemStatus.active,
    ),
  ];

  static final foundItems = [
    FeedItem(
      id: 'F-201', type: ItemType.found, cat: 'wallet',
      title: 'Black Wallet Found — Rickshaw Backseat',
      loc: 'Mall Road, Lahore', city: 'Lahore', dist: '0.8 km',
      time: '15 min ago', reward: 0, gradIndex: 7, iconCode: 'wallet',
      thumb: 'https://images.unsplash.com/photo-1624996379697-f01d168b1a52?w=400&h=300&fit=crop',
      desc: 'Found a black leather wallet in my rickshaw. Has cards inside but no cash. Owner please verify with security questions.',
      owner: OwnerInfo(name: 'Nasir Khan', initials: 'NK', gradIndex: 9, rating: 4.5, posts: 7),
      tags: ['Wallet', '15 min', 'Verify'], status: ItemStatus.unverified,
      securityQ1: 'What cards are inside?', securityA1: 'HBL and Meezan debit cards',
      securityQ2: 'Wallet brand?', securityA2: 'Dunhill',
    ),
    FeedItem(
      id: 'F-202', type: ItemType.found, cat: 'phone',
      title: 'Samsung Galaxy A52 — Locked',
      loc: 'Emporium Mall, Lahore', city: 'Lahore', dist: '2.3 km',
      time: '1 hr ago', reward: 0, gradIndex: 2, iconCode: 'mobile_screen',
      thumb: 'https://images.unsplash.com/photo-1610945415295-d9bbf067e59c?w=400&h=300&fit=crop',
      desc: 'Found near food court entrance. Phone is locked. Black case with anime sticker on back.',
      owner: OwnerInfo(name: 'Mariam Sheikh', initials: 'MS', gradIndex: 4, rating: 4.8, posts: 4),
      tags: ['Phone', '1 hr', 'Verify'], status: ItemStatus.unverified,
    ),
    FeedItem(
      id: 'F-203', type: ItemType.found, cat: 'pets',
      title: 'Friendly Persian Cat — Cream Color',
      loc: 'DHA Phase 5, Karachi', city: 'Karachi', dist: '4.7 km',
      time: '3 hrs ago', reward: 0, gradIndex: 3, iconCode: 'paw',
      thumb: 'https://images.unsplash.com/photo-1574158622682-e40e69881006?w=400&h=300&fit=crop',
      desc: 'Sweet cream-colored Persian cat wandering near Lucky One Mall. Wearing red collar, no tag. Currently with me & safe.',
      owner: OwnerInfo(name: 'Zoya Hassan', initials: 'ZH', gradIndex: 8, rating: 4.9, posts: 11),
      tags: ['Pets', '3 hrs'], status: ItemStatus.active,
    ),
    FeedItem(
      id: 'F-204', type: ItemType.found, cat: 'docs',
      title: 'Passport — Submitted to Police',
      loc: 'Police Station, F-8 Islamabad', city: 'Islamabad', dist: '6.1 km',
      time: '2 days ago', reward: 0, gradIndex: 5, iconCode: 'id_card',
      thumb: 'https://images.unsplash.com/photo-1544797744-46eda15b1c0b?w=400&h=300&fit=crop',
      desc: 'Found Pakistani passport at airport pickup zone. Submitted to F-8 Police Station. Owner can collect with proof.',
      owner: OwnerInfo(name: 'Imran Yousaf', initials: 'IY', gradIndex: 1, rating: 5.0, posts: 18),
      tags: ['Docs', 'Police'], status: ItemStatus.police,
    ),
    FeedItem(
      id: 'F-205', type: ItemType.found, cat: 'keys',
      title: 'Bunch of House Keys',
      loc: 'Saddar, Karachi', city: 'Karachi', dist: '1.5 km',
      time: '30 min ago', reward: 0, gradIndex: 6, iconCode: 'key',
      thumb: 'https://images.unsplash.com/photo-1610486058097-f5848aa61b36?w=400&h=300&fit=crop',
      desc: 'Found a bunch of 4 brass keys on a Spiderman keychain near Zainab Market.',
      owner: OwnerInfo(name: 'Hassan Raza', initials: 'HR', gradIndex: 7, rating: 4.6, posts: 2),
      tags: ['Keys', '30 min'], status: ItemStatus.unverified,
    ),
    FeedItem(
      id: 'F-206', type: ItemType.found, cat: 'phone',
      title: 'iPhone 13 Pro (Blue)',
      loc: 'MM Alam Road, Lahore', city: 'Lahore', dist: '1.0 km',
      time: '10 min ago', reward: 0, gradIndex: 2, iconCode: 'mobile_screen',
      thumb: 'https://images.unsplash.com/photo-1603898037225-b4ee5cb19eeb?w=400&h=300&fit=crop',
      desc: 'Found an iPhone with a cracked corner black case. Left at Cafe Zouk counter.',
      owner: OwnerInfo(name: 'Cafe Zouk Staff', initials: 'CZ', gradIndex: 0, rating: 5.0, posts: 5),
      tags: ['Phone', '10 min', 'Verify'], status: ItemStatus.unverified,
    ),
    FeedItem(
      id: 'F-207', type: ItemType.found, cat: 'bag',
      title: 'Grey Laptop Bag',
      loc: 'Blue Area, Islamabad', city: 'Islamabad', dist: '2.8 km',
      time: '5 hrs ago', reward: 0, gradIndex: 4, iconCode: 'bag_shopping',
      thumb: 'https://images.unsplash.com/photo-1547949003-9792a18a2601?w=400&h=300&fit=crop',
      desc: 'Grey HP laptop bag left on a bench outside Centaurus. Has some documents inside.',
      owner: OwnerInfo(name: 'Usman Ali', initials: 'UA', gradIndex: 3, rating: 4.8, posts: 3),
      tags: ['Bag', '5 hrs'], status: ItemStatus.unverified,
    ),
  ];

  static final missingItems = [
    FeedItem(
      id: 'M-301', type: ItemType.missing, cat: 'person',
      title: 'Ahmed Raza, 8 yrs — Last seen Anarkali',
      loc: 'Anarkali Bazaar, Lahore', city: 'Lahore', dist: '2.5 km',
      time: '45 min ago', reward: 50000, gradIndex: 8, iconCode: 'user',
      thumb: null,
      desc: 'My son Ahmed (8 years) lost contact during shopping. Wearing white shalwar kameez and blue sneakers. Has small mole on right cheek.',
      owner: OwnerInfo(name: 'Tariq Mahmood', initials: 'TM', gradIndex: 6, rating: 5.0, posts: 1),
      tags: ['Child', '45 min', 'EMERGENCY'], status: ItemStatus.emergency,
      age: 8, gender: 'Male', height: '4\'2"', complexion: 'Wheatish',
      lastWearing: 'White shalwar kameez, blue sneakers',
      identifyingMarks: 'Small mole on right cheek',
    ),
    FeedItem(
      id: 'M-302', type: ItemType.missing, cat: 'person',
      title: 'Rashida Bibi, 67 yrs — Alzheimer\'s',
      loc: 'Faisal Town, Lahore', city: 'Lahore', dist: '6.8 km',
      time: '4 hrs ago', reward: 25000, gradIndex: 4, iconCode: 'user',
      thumb: null,
      desc: 'Elderly mother with Alzheimer\'s walked out of home. Wearing pink shalwar kameez and white dupatta. May not remember her name.',
      owner: OwnerInfo(name: 'Nadia Rashid', initials: 'NR', gradIndex: 0, rating: 5.0, posts: 1),
      tags: ['Elderly', '4 hrs', 'URGENT'], status: ItemStatus.emergency,
      age: 67, gender: 'Female', height: '5\'1"', complexion: 'Fair',
      lastWearing: 'Pink shalwar kameez, white dupatta',
      identifyingMarks: 'Needs medication for Alzheimer\'s',
    ),
    FeedItem(
      id: 'M-303', type: ItemType.missing, cat: 'person',
      title: 'Hassan Ali, 16 yrs — Left for Tuition',
      loc: 'North Nazimabad, Karachi', city: 'Karachi', dist: '12 km',
      time: '1 day ago', reward: 100000, gradIndex: 6, iconCode: 'user',
      thumb: null,
      desc: 'Hassan left home for tuition class on Tuesday morning and never returned. Wearing school uniform.',
      owner: OwnerInfo(name: 'Saima Ali', initials: 'SA', gradIndex: 3, rating: 5.0, posts: 2),
      tags: ['Teen', '1 day', 'High Reward'], status: ItemStatus.active,
      age: 16, gender: 'Male', height: '5\'7"', complexion: 'Brown',
      lastWearing: 'White shirt, gray pants, black backpack',
      identifyingMarks: 'Scar on left hand',
    ),
    FeedItem(
      id: 'M-304', type: ItemType.missing, cat: 'person',
      title: 'Zubaida Khatoon, 72 yrs',
      loc: 'F-10 Markaz, Islamabad', city: 'Islamabad', dist: '5.2 km',
      time: '3 hrs ago', reward: 0, gradIndex: 8, iconCode: 'user',
      thumb: null,
      desc: 'Grandmother missing since Maghrib. Wearing a green sweater and black burqa.',
      owner: OwnerInfo(name: 'Kamran F', initials: 'KF', gradIndex: 1, rating: 4.8, posts: 1),
      tags: ['Elderly', '3 hrs'], status: ItemStatus.emergency,
      age: 72, gender: 'Female', height: '5\'3"', complexion: 'Fair',
      lastWearing: 'Green sweater, black burqa',
      identifyingMarks: 'Uses a wooden walking stick',
    ),
  ];

  static final chats = [
    ChatItem(
      id: 'C1', name: 'Nasir Khan', initials: 'NK', gradIndex: 9,
      online: true, listing: 'Black Wallet', preview: 'Yes that\'s mine! Can you share location?',
      time: '9:47 AM', unread: 2,
    ),
    ChatItem(
      id: 'C2', name: 'Sara Khan', initials: 'SK', gradIndex: 4,
      online: false, listing: 'iPhone 13 Pro', preview: 'I can verify, where did you find it?',
      time: 'Yesterday', unread: 0,
    ),
    ChatItem(
      id: 'C3', name: 'Zoya Hassan', initials: 'ZH', gradIndex: 8,
      online: true, listing: 'Persian Cat', preview: 'She\'s safe and eating 😺',
      time: '2 days ago', unread: 0,
    ),
  ];

  static final chatMessages = [
    ChatMessage(text: 'Asalamoalikum, I think I have your wallet 🙏', isMe: false, time: '9:42 AM'),
    ChatMessage(text: 'Wassalam! Thank you so much. Can you describe what\'s inside?', isMe: true, time: '9:43 AM'),
    ChatMessage(text: 'Brown leather, has HBL ATM, your CNIC, and around 8000 cash 💸', isMe: false, time: '9:44 AM'),
    ChatMessage(text: 'Yes that\'s mine! Can you share location?', isMe: true, time: '9:45 AM'),
    ChatMessage(text: 'Mall Road, Lahore', isMe: false, time: '9:46 AM', isLocation: true, locationText: 'Mall Road, Lahore'),
    ChatMessage(text: 'On my way! ETA 15 min 🚗', isMe: true, time: '9:47 AM'),
  ];

  static final notifications = [
    app_notif.NotificationItem(
      title: 'Match Found!', body: 'A found wallet near Mall Road matches your lost wallet report.',
      time: '5 min ago', iconCode: 'circle_check', bgGradIndex: 1, unread: true,
    ),
    app_notif.NotificationItem(
      title: 'Emergency Alert', body: 'Missing child reported 2.5 km from your location.',
      time: '45 min ago', iconCode: 'triangle_exclamation', bgGradIndex: 8, unread: true,
    ),
    app_notif.NotificationItem(
      title: 'Chat Message', body: 'Nasir Khan sent you a message about your wallet.',
      time: '1 hr ago', iconCode: 'comment_dots', bgGradIndex: 5, unread: true,
    ),
    app_notif.NotificationItem(
      title: 'Trust Points', body: 'You earned +50 trust points for a resolved case!',
      time: '2 hrs ago', iconCode: 'star', bgGradIndex: 0, unread: false,
    ),
    app_notif.NotificationItem(
      title: 'Post Expired', body: 'Your "Honda Civic Keys" post has been marked as expired.',
      time: '1 day ago', iconCode: 'clock', bgGradIndex: 7, unread: false,
    ),
  ];

  static final leaderboard = [
    LeaderboardUser(name: 'Imran Yousaf', initials: 'IY', gradIndex: 1, points: 4820, rank: 1, city: 'Islamabad', returns: 18),
    LeaderboardUser(name: 'Zoya Hassan', initials: 'ZH', gradIndex: 8, points: 3950, rank: 2, city: 'Karachi', returns: 11),
    LeaderboardUser(name: 'Mariam Sheikh', initials: 'MS', gradIndex: 4, points: 3200, rank: 3, city: 'Lahore', returns: 4),
    LeaderboardUser(name: 'Nasir Khan', initials: 'NK', gradIndex: 9, points: 2870, rank: 4, city: 'Lahore', returns: 7),
    LeaderboardUser(name: 'Cafe Zouk Staff', initials: 'CZ', gradIndex: 0, points: 2450, rank: 5, city: 'Lahore', returns: 5),
    LeaderboardUser(name: 'Usman Ali', initials: 'UA', gradIndex: 3, points: 2100, rank: 6, city: 'Islamabad', returns: 3),
    LeaderboardUser(name: 'Sara Khan', initials: 'SK', gradIndex: 4, points: 1950, rank: 7, city: 'Lahore', returns: 3),
    LeaderboardUser(name: 'Hassan Raza', initials: 'HR', gradIndex: 7, points: 1680, rank: 8, city: 'Karachi', returns: 2),
    LeaderboardUser(name: 'Bilal Ahmed', initials: 'BA', gradIndex: 5, points: 1420, rank: 9, city: 'Islamabad', returns: 1),
    LeaderboardUser(name: 'Faisal Iqbal', initials: 'FI', gradIndex: 1, points: 1200, rank: 10, city: 'Karachi', returns: 2),
  ];
}
