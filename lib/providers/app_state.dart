import 'package:flutter/material.dart';
import '../models/feed_item.dart';
import '../data/sample_data.dart';

enum AppScreen {
  splash, onboarding, auth, otp, home, search, post,
  postSuccess, detail, verify, verifySuccess, chats,
  chat, notifications, profile, leaderboard,
}

enum AppTab { home, search, post, chats, profile }

enum HomeTab { lost, found, missing }

enum ActiveFilter { recent, nearby, reward, verified }

class AppState extends ChangeNotifier {
  AppScreen _currentScreen = AppScreen.splash;
  AppTab _currentTab = AppTab.home;
  HomeTab _homeTab = HomeTab.lost;
  String _activeCat = 'all';
  ActiveFilter _activeFilter = ActiveFilter.recent;
  int _onboardIdx = 0;
  bool _isDark = false;
  String _lang = 'en';

  int _postStep = 1;
  ItemType? _postType;
  List<int> _postImageGrads = [];
  String _postCat = '';
  int _postReward = 0;
  String _postTitle = '';
  String _postDesc = '';
  String _postLoc = '';
  String _postQ1 = '';
  String _postA1 = '';
  String _postQ2 = '';
  String _postA2 = '';
  String _postPersonName = '';
  String _postAge = '';
  String _postGender = '';
  String _postHeight = '';
  String _postComplexion = '';
  String _postWearing = '';
  String _postMarks = '';

  String? _detailItemId;
  String? _verifyItemId;
  List<String> _verifyAnswers = ['', ''];
  String? _chatId;

  final List<AppScreen> _history = [];

  AppScreen get currentScreen => _currentScreen;
  AppTab get currentTab => _currentTab;
  HomeTab get homeTab => _homeTab;
  String get activeCat => _activeCat;
  ActiveFilter get activeFilter => _activeFilter;
  int get onboardIdx => _onboardIdx;
  bool get isDark => _isDark;
  String get lang => _lang;
  int get postStep => _postStep;
  ItemType? get postType => _postType;
  List<int> get postImageGrads => _postImageGrads;
  String get postCat => _postCat;
  int get postReward => _postReward;
  String get postTitle => _postTitle;
  String get postDesc => _postDesc;
  String get postLoc => _postLoc;
  String get postQ1 => _postQ1;
  String get postA1 => _postA1;
  String get postQ2 => _postQ2;
  String get postA2 => _postA2;
  String get postPersonName => _postPersonName;
  String get postAge => _postAge;
  String get postGender => _postGender;
  String get postHeight => _postHeight;
  String get postComplexion => _postComplexion;
  String get postWearing => _postWearing;
  String get postMarks => _postMarks;
  String? get detailItemId => _detailItemId;
  String? get verifyItemId => _verifyItemId;
  List<String> get verifyAnswers => _verifyAnswers;
  String? get chatId => _chatId;

  FeedItem? get detailItem {
    if (_detailItemId == null) return null;
    final all = [...SampleData.lostItems, ...SampleData.foundItems, ...SampleData.missingItems];
    try { return all.firstWhere((i) => i.id == _detailItemId); } catch (_) { return null; }
  }

  FeedItem? get verifyItem {
    if (_verifyItemId == null) return null;
    final all = [...SampleData.lostItems, ...SampleData.foundItems, ...SampleData.missingItems];
    try { return all.firstWhere((i) => i.id == _verifyItemId); } catch (_) { return null; }
  }

  void navigateTo(AppScreen screen, {bool resetPost = false, bool pushHistory = true}) {
    if (pushHistory) _history.add(_currentScreen);
    _currentScreen = screen;
    if (resetPost) _resetPostState();
    notifyListeners();
  }

  void goBack() {
    if (_history.isNotEmpty) {
      _currentScreen = _history.removeLast();
      notifyListeners();
    }
  }

  void setTab(AppTab tab) {
    _currentTab = tab;
    if (tab == AppTab.home) _currentScreen = AppScreen.home;
    else if (tab == AppTab.search) _currentScreen = AppScreen.search;
    else if (tab == AppTab.chats) _currentScreen = AppScreen.chats;
    else if (tab == AppTab.profile) _currentScreen = AppScreen.profile;
    notifyListeners();
  }

  void setHomeTab(HomeTab tab) { _homeTab = tab; notifyListeners(); }
  void setCat(String cat) { _activeCat = cat; notifyListeners(); }
  void setFilter(ActiveFilter filter) { _activeFilter = filter; notifyListeners(); }
  void nextOnboard() { if (_onboardIdx < 2) { _onboardIdx++; notifyListeners(); } else { navigateTo(AppScreen.auth); } }
  void skipOnboard() { navigateTo(AppScreen.auth); }
  void toggleDark() { _isDark = !_isDark; notifyListeners(); }
  void setLang(String l) { _lang = l; notifyListeners(); }

  void setPostType(ItemType type) { _postType = type; notifyListeners(); }
  void setPostCat(String cat) { _postCat = cat; notifyListeners(); }
  void setPostReward(int r) { _postReward = r; notifyListeners(); }
  void setPostTitle(String t) { _postTitle = t; notifyListeners(); }
  void setPostDesc(String d) { _postDesc = d; notifyListeners(); }
  void setPostLoc(String l) { _postLoc = l; notifyListeners(); }
  void setPostQ1(String q) { _postQ1 = q; notifyListeners(); }
  void setPostA1(String a) { _postA1 = a; notifyListeners(); }
  void setPostQ2(String q) { _postQ2 = q; notifyListeners(); }
  void setPostA2(String a) { _postA2 = a; notifyListeners(); }
  void setPostPersonName(String n) { _postPersonName = n; notifyListeners(); }
  void setPostAge(String a) { _postAge = a; notifyListeners(); }
  void setPostGender(String g) { _postGender = g; notifyListeners(); }
  void setPostHeight(String h) { _postHeight = h; notifyListeners(); }
  void setPostComplexion(String c) { _postComplexion = c; notifyListeners(); }
  void setPostWearing(String w) { _postWearing = w; notifyListeners(); }
  void setPostMarks(String m) { _postMarks = m; notifyListeners(); }

  void addPostImage() {
    if (_postImageGrads.length < 5) {
      _postImageGrads.add(_postImageGrads.length % 5);
      notifyListeners();
    }
  }

  void removePostImage(int index) {
    if (index < _postImageGrads.length) {
      _postImageGrads.removeAt(index);
      notifyListeners();
    }
  }

  void postNext() {
    if (_postStep < 7) { _postStep++; notifyListeners(); }
  }

  void postBack() {
    if (_postStep > 1) { _postStep--; notifyListeners(); }
    else { navigateTo(AppScreen.home, pushHistory: false); _currentTab = AppTab.home; notifyListeners(); }
  }

  void openDetail(String itemId) { _detailItemId = itemId; navigateTo(AppScreen.detail); }
  void startVerify(String itemId) { _verifyItemId = itemId; _verifyAnswers = ['', '']; navigateTo(AppScreen.verify); }
  void setVerifyAnswer(int idx, String val) { _verifyAnswers[idx] = val; notifyListeners(); }
  void openChat(String chatId) { _chatId = chatId; navigateTo(AppScreen.chat); }

  void _resetPostState() {
    _postStep = 1; _postType = null; _postImageGrads = [];
    _postCat = ''; _postReward = 0; _postTitle = ''; _postDesc = '';
    _postLoc = ''; _postQ1 = ''; _postA1 = ''; _postQ2 = ''; _postA2 = '';
    _postPersonName = ''; _postAge = ''; _postGender = '';
    _postHeight = ''; _postComplexion = ''; _postWearing = ''; _postMarks = '';
  }

  void submitPost() {
    navigateTo(AppScreen.postSuccess, pushHistory: false);
  }

  void resetPostAndGoHome() {
    _resetPostState();
    _currentScreen = AppScreen.home;
    _currentTab = AppTab.home;
    _history.clear();
    notifyListeners();
  }

  void logout() {
    navigateTo(AppScreen.auth, pushHistory: false);
    _history.clear();
  }
}
