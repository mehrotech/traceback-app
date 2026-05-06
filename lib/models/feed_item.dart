import 'user.dart';

enum ItemType { lost, found, missing }

enum ItemStatus { active, unverified, police, emergency, resolved }

class FeedItem {
  final String id;
  final ItemType type;
  final String cat;
  final String title;
  final String loc;
  final String city;
  final String dist;
  final String time;
  final int reward;
  final int gradIndex;
  final String iconCode;
  final String? thumb;
  final String desc;
  final OwnerInfo owner;
  final List<String> tags;
  final ItemStatus status;

  final String? securityQ1;
  final String? securityA1;
  final String? securityQ2;
  final String? securityA2;

  final int? age;
  final String? gender;
  final String? height;
  final String? complexion;
  final String? lastWearing;
  final String? identifyingMarks;

  FeedItem({
    required this.id,
    required this.type,
    required this.cat,
    required this.title,
    required this.loc,
    required this.city,
    required this.dist,
    required this.time,
    required this.reward,
    required this.gradIndex,
    required this.iconCode,
    this.thumb,
    required this.desc,
    required this.owner,
    required this.tags,
    required this.status,
    this.securityQ1,
    this.securityA1,
    this.securityQ2,
    this.securityA2,
    this.age,
    this.gender,
    this.height,
    this.complexion,
    this.lastWearing,
    this.identifyingMarks,
  });
}

class OwnerInfo {
  final String name;
  final String initials;
  final int gradIndex;
  final double rating;
  final int posts;

  OwnerInfo({
    required this.name,
    required this.initials,
    required this.gradIndex,
    required this.rating,
    required this.posts,
  });
}
