import 'package:flutter/material.dart';
import '../../../core/i18n/app_language.dart';

import '../../../core/config/data_sources.dart';
import '../../../shared/widgets/number_field.dart';
import '../../../shared/widgets/source_note.dart';

/// เช่าหอ/คอนโดครั้งแรก
class RentingPage extends StatelessWidget {
  const RentingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr('เช่าห้องครั้งแรก', 'First-time renting')),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const SourceNote(
            label: 'ประกาศ สคบ. เรื่องสัญญาเช่าอาคารเพื่ออยู่อาศัย พ.ศ. 2568',
            sources: [DataSources.consumerProtection],
          ),
          const Text(
            'เช่าหอ / อพาร์ตเมนต์ / คอนโดครั้งแรก 🏠',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          const _Section(
            title: '⚖️ สิทธิของผู้เช่าที่ควรรู้',
            intro: 'ใช้กับผู้ให้เช่าที่มีห้อง/บ้าน/คอนโดให้เช่าตั้งแต่ 3 หน่วยขึ้นไป '
                '(มีผลตั้งแต่ 4 ก.ย. 2568) ยกเว้นหอพักตาม พ.ร.บ.หอพักและโรงแรม ซึ่งมีกฎหมายของตัวเอง',
            points: [
              'ค่าน้ำค่าไฟต้องคิดตามอัตราที่การประปาและการไฟฟ้าเรียกเก็บจริง เก็บแพงกว่านั้นผิดกฎหมาย',
              'ใบแจ้งหนี้ต้องแสดงจำนวนหน่วยและราคาต่อหน่วย ให้ผู้เช่าตรวจสอบได้',
              'ระหว่างสัญญา ห้ามขึ้นค่าเช่าหรือค่าบริการ ถ้าสัญญาไม่ได้เขียนไว้ก่อน',
              'เจ้าของห้ามเข้าห้องโดยไม่ได้รับอนุญาตหรือไม่แจ้งล่วงหน้า ยกเว้นเหตุฉุกเฉิน เช่น ไฟไหม้ น้ำรั่ว',
              'ความเสื่อมจากการใช้งานปกติเป็นหน้าที่เจ้าของซ่อม หักเงินประกันไม่ได้',
              'สิ้นสุดสัญญาแล้วถ้าไม่มีค้างค่าเช่าหรือความเสียหาย ต้องคืนเงินประกันภายใน 7 วัน',
              'ถ้าผู้เช่าทำผิดสัญญา เจ้าของต้องแจ้งเป็นหนังสือให้แก้ไขก่อน จะไล่ออกด้วยปากเปล่าทันทีไม่ได้',
            ],
          ),
          const _Section(
            title: '🔍 ก่อนเซ็นสัญญา',
            points: [
              'ไปดูห้องจริง เปิดน้ำ เปิดไฟ ลองแอร์ ดูความชื้น เสียงรบกวน และสัญญาณมือถือ',
              'ถามค่าใช้จ่ายทั้งหมด: ค่าเช่า ค่าน้ำ ค่าไฟ ค่าส่วนกลาง อินเทอร์เน็ต ที่จอดรถ ค่าทำความสะอาดตอนย้ายออก',
              'อ่านสัญญาให้ครบ: ระยะเวลาเช่า เงินประกัน วันจ่ายค่าเช่า ค่าปรับ การบอกเลิกก่อนครบสัญญา กฎเลี้ยงสัตว์/สูบบุหรี่',
              'ขอสำเนาสัญญาที่เซ็นแล้วเก็บไว้ 1 ชุด',
              'ระวังมิจฉาชีพ: อย่าโอนมัดจำก่อนเห็นห้องจริงและเจอเจ้าของหรือผู้ดูแล',
            ],
          ),
          const _Section(
            title: '📦 วันย้ายเข้า',
            points: [
              'ถ่ายรูป/วิดีโอทุกมุมของห้องและเฟอร์นิเจอร์ พร้อมวันที่ ไว้เป็นหลักฐานตอนย้ายออก',
              'จดเลขมิเตอร์น้ำไฟวันแรก',
              'ทำรายการของในห้อง (inventory) ให้เจ้าของเซ็นรับทราบ',
            ],
          ),
          const _Section(
            title: '🚪 ตอนย้ายออก',
            points: [
              'แจ้งย้ายออกล่วงหน้าตามที่สัญญากำหนด เป็นลายลักษณ์อักษร (แชตหรืออีเมลก็ได้ เก็บหลักฐานไว้)',
              'ตรวจห้องพร้อมเจ้าของ เทียบกับรูปวันย้ายเข้า',
              'ถ้าถูกหักเงินประกัน ขอให้แสดงหลักฐานค่าซ่อมที่ชัดเจน',
              'ถ้าไม่ได้เงินประกันคืนตามกำหนด ร้องเรียน สคบ. สายด่วน 1166',
            ],
          ),
          const SizedBox(height: 8),
          const InfoBox(
            '💰 เตรียมเงินก้อนแรก\n'
            'ตอนทำสัญญามักต้องจ่ายเงินประกันและค่าเช่าล่วงหน้ารวมกันหลายเดือน '
            'บวกค่าย้ายของ เตรียมเงินก้อนไว้ก่อนได้เงินเดือนแรก '
            'แล้วลองใส่ค่าห้องในหน้า "ค่าครองชีพในเมือง" ว่าไม่เกิน 30% ของรายได้',
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: () => Navigator.pushNamed(context, '/tools/living'),
            icon: const Icon(Icons.calculate_outlined),
            label: Text(context.tr('เปิดค่าครองชีพในเมือง', 'Open cost of living')),
          ),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final String title;
  final String? intro;
  final List<String> points;

  const _Section({
    required this.title,
    this.intro,
    required this.points,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
            if (intro != null) ...[
              const SizedBox(height: 6),
              Text(
                intro!,
                style: TextStyle(
                  fontSize: 13,
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            ],
            const SizedBox(height: 8),
            for (final point in points)
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Text('• $point', style: const TextStyle(height: 1.5)),
              ),
          ],
        ),
      ),
    );
  }
}
