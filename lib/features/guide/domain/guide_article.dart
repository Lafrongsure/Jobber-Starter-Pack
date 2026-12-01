import '../../../core/config/data_sources.dart';

/// หัวข้อย่อยในคู่มือ มีทั้งภาษาไทยและอังกฤษ
class GuideSection {
  final String title;
  final String titleEn;
  final String? intro;
  final String? introEn;
  final List<String> points;
  final List<String> pointsEn;

  const GuideSection({
    required this.title,
    required this.titleEn,
    this.intro,
    this.introEn,
    required this.points,
    required this.pointsEn,
  });
}

/// ปุ่มลัดไปหน้าอื่นในแอปที่ท้ายคู่มือ
class GuideAction {
  final String route;
  final String label;
  final String labelEn;

  const GuideAction(this.route, this.label, this.labelEn);
}

/// คู่มือแบบอ่านทีละหัวข้อ (ยื่นภาษี / สิทธิประกันสังคม / ทดลองงาน)
class GuideArticle {
  final String id;
  final String title;
  final String titleEn;
  final String heading;
  final String headingEn;
  final String sourceLabel;
  final String sourceLabelEn;
  final List<DataSource> sources;
  final List<GuideSection> sections;
  final String? tip;
  final String? tipEn;
  final List<GuideAction> actions;

  const GuideArticle({
    required this.id,
    required this.title,
    required this.titleEn,
    required this.heading,
    required this.headingEn,
    required this.sourceLabel,
    required this.sourceLabelEn,
    required this.sources,
    required this.sections,
    this.tip,
    this.tipEn,
    this.actions = const [],
  });
}
