/// สถานะหลังเรียนจบ
enum CareerStatus {
  seeking('กำลังหางาน', 'Job hunting'),
  working('ทำงานประจำแล้ว', 'Employed'),
  freelance('ฟรีแลนซ์', 'Freelancer'),
  furtherStudy('เรียนต่อ', 'Further study');

  final String label;
  final String labelEn;

  const CareerStatus(this.label, this.labelEn);

  static CareerStatus fromName(String? name) {
    return CareerStatus.values.firstWhere(
      (status) => status.name == name,
      orElse: () => CareerStatus.seeking,
    );
  }
}

class UserProfile {
  final String name;
  final CareerStatus status;
  final double monthlySalary;
  final bool hasStudentLoan;
  /// ยังต้องเข้ารับการตรวจเลือกทหาร (ใช้แสดงเช็กลิสต์และการเตือนเรื่องเกณฑ์ทหาร)
  final bool needsMilitaryService;

  const UserProfile({
    this.name = '',
    this.status = CareerStatus.seeking,
    this.monthlySalary = 0,
    this.hasStudentLoan = false,
    this.needsMilitaryService = false,
  });

  bool get hasJob =>
      status == CareerStatus.working ||
      status == CareerStatus.freelance;

  UserProfile copyWith({
    String? name,
    CareerStatus? status,
    double? monthlySalary,
    bool? hasStudentLoan,
    bool? needsMilitaryService,
  }) {
    return UserProfile(
      name: name ?? this.name,
      status: status ?? this.status,
      monthlySalary: monthlySalary ?? this.monthlySalary,
      hasStudentLoan: hasStudentLoan ?? this.hasStudentLoan,
      needsMilitaryService:
          needsMilitaryService ?? this.needsMilitaryService,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'status': status.name,
      'monthlySalary': monthlySalary,
      'hasStudentLoan': hasStudentLoan,
      'needsMilitaryService': needsMilitaryService,
    };
  }

  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      name: json['name'] as String? ?? '',
      status: CareerStatus.fromName(json['status'] as String?),
      monthlySalary:
          (json['monthlySalary'] as num?)?.toDouble() ?? 0,
      hasStudentLoan: json['hasStudentLoan'] as bool? ?? false,
      // รองรับข้อมูลเก่าที่เคยเก็บเป็น isMale
      needsMilitaryService: json['needsMilitaryService'] as bool? ??
          json['isMale'] as bool? ??
          false,
    );
  }
}
