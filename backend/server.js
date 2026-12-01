require('dotenv').config();

const fs = require('fs');
const path = require('path');

const express = require('express');
const cors = require('cors');

const app = express();

app.use(cors());
app.use(express.json({ limit: '50kb' }));

// อยู่หลัง proxy ของผู้ให้บริการ (เช่น Render) จะได้ IP จริงของผู้ใช้
app.set('trust proxy', 1);

// ───────────── Rate limit ─────────────
// กันคนยิง API รัว ๆ จนค่า OpenAI บาน (จำกัดต่อ IP)
const RATE_LIMIT_WINDOW_MS = 10 * 60 * 1000; // 10 นาที
const RATE_LIMIT_MAX = Number(process.env.RATE_LIMIT_MAX) || 30;
const requestLog = new Map();

function rateLimit(req, res, next) {
  const now = Date.now();
  const key = req.ip || 'unknown';
  const recent = (requestLog.get(key) || []).filter(
    (time) => now - time < RATE_LIMIT_WINDOW_MS,
  );

  if (recent.length >= RATE_LIMIT_MAX) {
    return res.status(429).json({
      error: 'ถามถี่เกินไป ลองใหม่อีกสักครู่นะคะ',
    });
  }

  recent.push(now);
  requestLog.set(key, recent);

  // ล้าง IP เก่า ๆ ไม่ให้กินหน่วยความจำ
  if (requestLog.size > 5000) {
    for (const [ip, times] of requestLog) {
      if (times.every((time) => now - time >= RATE_LIMIT_WINDOW_MS)) {
        requestLog.delete(ip);
      }
    }
  }

  next();
}

app.get('/', (req, res) => {
  res.json({
    message: 'Jobber AI Backend is running 🤖',
    mode: useRealAi() ? 'openai' : 'demo',
  });
});

function generateDemoResponse(message) {
  const text = message.toLowerCase();

  // เรียงจากหัวข้อเฉพาะเจาะจงไปทั่วไป: คำว่า 'เงิน' อยู่ในหลายคำถาม
  // (เช่น 'ภาษีเงินเดือน', 'สลิปเงินเดือน') จึงต้องเช็กเป็นอันดับสุดท้าย
  if (
    text.includes('ต่อรอง') ||
    text.includes('เงินเดือนใหม่') ||
    text.includes('เงินเดือนที่ต้องการ')
  ) {
    return `
การต่อรองเงินเดือน 💼

ก่อนต่อรอง แนะนำให้เตรียมข้อมูล 3 อย่าง:

• เงินเดือนปัจจุบัน
• เงินเดือนที่คาดหวัง
• เหตุผลที่บริษัทควรจ่ายเพิ่ม

ตัวอย่างเหตุผลที่ดี:
- มีทักษะที่ตรงกับตำแหน่ง
- มีประสบการณ์หรือผลงาน
- มีใบรับรองหรือความสามารถเฉพาะทาง
- สามารถสร้างประโยชน์ให้บริษัทได้

พยายามคุยด้วย "คุณค่าที่เราสร้างได้"
มากกว่าพูดเพียงว่าอยากได้เงินเดือนเพิ่มค่ะ
`;
  }

  if (
    text.includes('สลิป') ||
    text.includes('payslip')
  ) {
    return `
การอ่านสลิปเงินเดือน 🧾

สิ่งที่ควรตรวจสอบมีหลัก ๆ ดังนี้:

💰 รายได้
- เงินเดือน
- OT
- โบนัส
- รายได้อื่น ๆ

➖ รายการหัก
- ประกันสังคม
- ภาษีหัก ณ ที่จ่าย
- รายการหักอื่น ๆ

สุดท้ายให้ตรวจสอบว่า
รายได้รวม - รายการหัก = เงินเดือนสุทธิ

ถ้าตัวเลขไม่ตรงกับที่คาดไว้ ควรสอบถามฝ่าย HR หรือฝ่ายเงินเดือนค่ะ
`;
  }

  if (
    text.includes('ภาษี') ||
    text.includes('tax')
  ) {
    return `
เรื่องภาษี 💸

ถ้าเป็นพนักงานประจำ โดยทั่วไปภาษีจะคำนวณจากรายได้ทั้งปี
หลังหักค่าใช้จ่ายและค่าลดหย่อนที่เกี่ยวข้อง

ตัวอย่างเช่น:
เงินเดือน 25,000 บาท
รายได้ทั้งปี = 25,000 × 12 = 300,000 บาท

อย่างไรก็ตาม ภาษีจริงอาจแตกต่างกันตามค่าลดหย่อน
ประกันสังคม และรายได้ประเภทอื่น ๆ

สำหรับการคำนวณจริง ควรตรวจสอบข้อมูลภาษีล่าสุดจากกรมสรรพากรค่ะ
`;
  }

  if (
    text.includes('ประกันสังคม') ||
    text.includes('social security')
  ) {
    return `
ประกันสังคม 🏥

สำหรับพนักงานประจำ จะมีเงินสมทบประกันสังคมหักจากเงินเดือน
และนายจ้างจะมีส่วนสมทบด้วย

จำนวนเงินที่หักจริงขึ้นอยู่กับฐานค่าจ้างและกฎเกณฑ์
ที่ใช้ในช่วงเวลานั้น

ถ้าต้องการ ฉันสามารถช่วยอธิบายว่า
"เงินเดือน 25,000 บาท จะเหลือเท่าไรหลังหักประกันสังคม"
ได้ค่ะ 😊
`;
  }

  if (
    text.includes('หนี้') ||
    text.includes('เครดิต') ||
    text.includes('debt')
  ) {
    return `
เรื่องหนี้และเครดิต 💳

ถ้ามีหนี้ สิ่งแรกที่ควรดูคือ
"ต้องจ่ายหนี้ต่อเดือนเท่าไร เมื่อเทียบกับรายได้"

ตัวอย่าง:
รายได้ 25,000 บาท
ผ่อนหนี้ 7,500 บาท/เดือน

อัตราหนี้ต่อรายได้ = 7,500 ÷ 25,000
= 30%

โดยทั่วไป ยิ่งภาระหนี้ต่อเดือนต่ำ ก็ยิ่งมีพื้นที่สำหรับ
การออมและการใช้จ่ายมากขึ้นค่ะ
`;
  }

  if (
    text.includes('ลงทุน') ||
    text.includes('การลงทุน') ||
    text.includes('investment')
  ) {
    return `
การลงทุน 📈

ก่อนเริ่มลงทุน แนะนำให้ดู 3 เรื่อง:

1. เงินสำรองฉุกเฉิน
ควรมีเงินสำรองก่อนนำเงินส่วนใหญ่ไปลงทุน

2. ระดับความเสี่ยง
เลือกการลงทุนให้เหมาะกับความสามารถในการรับความผันผวน

3. เป้าหมาย
กำหนดว่าลงทุนเพื่ออะไร และต้องการใช้เงินเมื่อไร

สำหรับมือใหม่ ไม่ควรลงทุนในสิ่งที่ตัวเองยังไม่เข้าใจค่ะ
`;
  }

  if (
    text.includes('อังกฤษ') ||
    text.includes('english') ||
    text.includes('email')
  ) {
    return `
ภาษาอังกฤษในการทำงาน 🇬🇧

ประโยคที่ใช้บ่อย เช่น:

"Could you please send me the file?"
= รบกวนส่งไฟล์ให้ฉันหน่อยได้ไหม

"I'll get back to you soon."
= ฉันจะกลับมาตอบคุณเร็ว ๆ นี้

"Please let me know if you have any questions."
= หากมีคำถามสามารถแจ้งฉันได้เลย

ถ้าต้องการ ฉันช่วยฝึก English สำหรับ
สมัครงาน / สัมภาษณ์ / Email / การทำงาน ได้ค่ะ 😊
`;
  }

  if (
    /\bai\b/.test(text) ||
    text.includes('ทำงานเร็ว') ||
    text.includes('chatgpt')
  ) {
    return `
AI สามารถช่วยให้ทำงานเร็วขึ้นได้ 🤖

ตัวอย่างงานที่ใช้ AI ช่วยได้:

📝 เขียนและปรับ Email
📊 สรุปข้อมูล
💡 ระดมความคิด
💻 ช่วยอธิบาย Code
📚 สรุปบทความหรือเอกสาร
📋 สร้าง Checklist และแผนงาน

เคล็ดลับคือ อย่าให้ AI ทำทุกอย่างแทนเรา
แต่ใช้ AI เป็นผู้ช่วยเพื่อประหยัดเวลา
และตรวจสอบผลลัพธ์ก่อนนำไปใช้งานจริงค่ะ
`;
  }

  if (
    text.includes('เงินเดือน') ||
    text.includes('แบ่งเงิน') ||
    text.includes('เงิน')
  ) {
    return `
ถ้ามีเงินเดือน 25,000 บาท 💰

ลองแบ่งเงินแบบง่าย ๆ ได้ประมาณนี้:

🏠 ค่าใช้จ่ายจำเป็น 50%
ประมาณ 12,500 บาท
เช่น ค่าอาหาร ค่าเดินทาง ค่าโทรศัพท์ และค่าใช้จ่ายประจำ

💰 เงินออม 20%
ประมาณ 5,000 บาท
แนะนำให้เก็บเป็นเงินสำรองฉุกเฉินก่อน

📈 การลงทุน 20%
ประมาณ 5,000 บาท
สามารถนำไปลงทุนตามระดับความเสี่ยงที่เหมาะกับตัวเอง

🎮 ความสุขและไลฟ์สไตล์ 10%
ประมาณ 2,500 บาท
ใช้สำหรับความบันเทิงหรือสิ่งที่อยากซื้อ

เคล็ดลับ:
ถ้ายังไม่มีเงินสำรองฉุกเฉิน แนะนำให้เน้นสร้างเงินสำรองก่อนลงทุนหนัก ๆ ค่ะ 😊
`;
  }

  return `
สวัสดีค่ะ 👋 ฉันคือ Jobber AI Demo 🤖

ตอนนี้ฉันสามารถช่วยเรื่อง:

💰 เงินเดือนและการแบ่งเงิน
💸 ภาษี
🏥 ประกันสังคม
📈 การลงทุน
💳 เครดิตและหนี้
💼 การต่อรองเงินเดือน
🧾 การอ่านสลิปเงินเดือน
🇬🇧 ภาษาอังกฤษในการทำงาน
🤖 การใช้ AI ทำงานให้เร็วขึ้น

ลองถามฉันได้เลย เช่น:

"เงินเดือน 25000 ควรแบ่งเงินยังไง?"
หรือ
"เงินเดือน 30000 ต้องเสียภาษีไหม?"
`;
}

// ───────────── Real AI (OpenAI) ─────────────
// ใส่ OPENAI_API_KEY ในไฟล์ backend/.env เพื่อใช้ AI จริง
// ถ้าไม่ใส่ หรือเรียก API ไม่สำเร็จ จะตอบด้วยโหมด demo แทน
const OPENAI_MODEL = process.env.OPENAI_MODEL || 'gpt-4o-mini';
const MAX_MESSAGE_LENGTH = 2000;
const MAX_HISTORY = 10;

const SYSTEM_PROMPT = `คุณคือ "Jobber AI" ผู้ช่วยในแอป Jobber Starter Pack สำหรับเด็กจบใหม่ในประเทศไทย
หัวข้อที่ช่วยได้: เงินเดือนและการแบ่งเงิน ภาษีเงินได้บุคคลธรรมดา ประกันสังคม การเขียนอีเมลงาน
สิทธิตามกฎหมายแรงงาน การหางานและสัมภาษณ์ การต่อรองเงินเดือน และการปรับตัวในที่ทำงาน

แนวทางการตอบ:
- ตอบเป็นภาษาไทย (ถ้าผู้ใช้ถามเป็นภาษาอังกฤษให้ตอบเป็นภาษาอังกฤษ) สุภาพ เป็นกันเอง กระชับ อ่านง่ายบนมือถือ
- ถ้าเป็นตัวเลขภาษี ประกันสังคม หรือกฎหมาย ให้บอกว่าเป็นข้อมูลโดยประมาณ และแนะนำให้ตรวจสอบกับหน่วยงาน
  (กรมสรรพากร 1161, สำนักงานประกันสังคม 1506, กรมสวัสดิการและคุ้มครองแรงงาน 1546)
- ถ้าไม่แน่ใจ ให้บอกตรง ๆ ว่าไม่แน่ใจ ห้ามแต่งตัวเลขหรือมาตรากฎหมายขึ้นมาเอง
- ไม่แนะนำให้ซื้อหุ้น กองทุน หรือประกันตัวใดตัวหนึ่ง อธิบายหลักการแทน
- ถ้าผู้ใช้ถามเรื่องที่ไม่เกี่ยวกับการทำงานหรือการเงิน ให้ตอบสั้น ๆ แล้วชวนกลับมาที่หัวข้อของแอป
- ถ้าผู้ใช้ดูเครียดหรือหมดไฟจากงาน ให้รับฟังอย่างเห็นใจ และแนะนำสายด่วนสุขภาพจิต 1323 ได้`;

// ข้อมูลที่ตรวจสอบแล้ว (ชุดเดียวกับที่แอปใช้คำนวณ) ให้ AI ใช้ตอบเป็นหลัก
const KNOWLEDGE = (() => {
  try {
    return fs.readFileSync(path.join(__dirname, 'knowledge.md'), 'utf8');
  } catch (error) {
    console.warn('knowledge.md not found, AI will answer without reference data');
    return '';
  }
})();

const KNOWLEDGE_PROMPT = KNOWLEDGE
  ? `

ข้อมูลอ้างอิงที่ตรวจสอบแล้ว ให้ใช้ข้อมูลนี้เป็นหลักเมื่อตอบเรื่องภาษี ประกันสังคม และกฎหมายแรงงาน:
- ตัวเลข อัตรา และเลขมาตรา ให้ใช้ตามข้อมูลนี้เท่านั้น
- ถ้าคำถามต้องใช้ข้อมูลที่ไม่มีในนี้ ให้บอกว่าไม่แน่ใจ และแนะนำให้ตรวจสอบกับหน่วยงาน อย่าเดาตัวเลขหรือมาตรา
- เมื่ออ้างตัวเลขหรือมาตรา ให้บอกที่มา (เช่น "ตาม พ.ร.บ.คุ้มครองแรงงาน มาตรา 118")

<reference>
${KNOWLEDGE}
</reference>`
  : '';

function useRealAi() {
  return Boolean(process.env.OPENAI_API_KEY);
}

function cleanHistory(history) {
  if (!Array.isArray(history)) return [];

  return history
    .filter(
      (item) =>
        item &&
        (item.role === 'user' || item.role === 'assistant') &&
        typeof item.content === 'string' &&
        item.content.trim() !== '',
    )
    .slice(-MAX_HISTORY)
    .map((item) => ({
      role: item.role,
      content: item.content.slice(0, MAX_MESSAGE_LENGTH),
    }));
}

// ข้อมูลโปรไฟล์จากแอป ใช้ช่วยให้ AI ตอบตรงกับผู้ใช้
function profileContext(profile) {
  if (!profile || typeof profile !== 'object') return '';

  const lines = [];

  if (typeof profile.status === 'string' && profile.status.trim()) {
    lines.push(`- สถานะ: ${profile.status.trim().slice(0, 40)}`);
  }

  const salary = Number(profile.monthlySalary);
  if (Number.isFinite(salary) && salary > 0 && salary < 10000000) {
    lines.push(`- รายได้ต่อเดือน: ${Math.round(salary).toLocaleString('en-US')} บาท`);
  }

  if (typeof profile.hasStudentLoan === 'boolean') {
    lines.push(`- มีหนี้ กยศ.: ${profile.hasStudentLoan ? 'มี' : 'ไม่มี'}`);
  }

  if (lines.length === 0) return '';

  return `\n\nข้อมูลของผู้ใช้ (ใช้ประกอบคำตอบเฉพาะเมื่อเกี่ยวข้อง ไม่ต้องทวนข้อมูลนี้ทุกครั้ง):\n${lines.join('\n')}`;
}

function buildMessages(message, history, profile) {
  return [
    {
      role: 'system',
      content: SYSTEM_PROMPT + KNOWLEDGE_PROMPT + profileContext(profile),
    },
    ...cleanHistory(history),
    { role: 'user', content: message },
  ];
}

function openAiRequest(messages, stream) {
  return fetch('https://api.openai.com/v1/chat/completions', {
    method: 'POST',
    headers: {
      'Content-Type': 'application/json',
      Authorization: `Bearer ${process.env.OPENAI_API_KEY}`,
    },
    body: JSON.stringify({
      model: OPENAI_MODEL,
      temperature: 0.4,
      max_tokens: 800,
      stream,
      messages,
    }),
  });
}

async function generateAiResponse(messages) {
  const response = await openAiRequest(messages, false);

  if (!response.ok) {
    const detail = await response.text();
    throw new Error(`OpenAI API ${response.status}: ${detail.slice(0, 200)}`);
  }

  const data = await response.json();
  const reply = data.choices?.[0]?.message?.content?.trim();

  if (!reply) {
    throw new Error('OpenAI API returned an empty reply');
  }

  return reply;
}

/// อ่านคำตอบจาก OpenAI ทีละส่วน แล้วส่งต่อให้แอปทันที
async function streamAiResponse(messages, send) {
  const response = await openAiRequest(messages, true);

  if (!response.ok || !response.body) {
    const detail = await response.text();
    throw new Error(`OpenAI API ${response.status}: ${detail.slice(0, 200)}`);
  }

  const decoder = new TextDecoder();
  let buffer = '';
  let sentAny = false;

  try {
    for await (const chunk of response.body) {
      buffer += decoder.decode(chunk, { stream: true });

      const lines = buffer.split('\n');
      buffer = lines.pop();

      for (const line of lines) {
        const trimmed = line.trim();
        if (!trimmed.startsWith('data:')) continue;

        const data = trimmed.slice(5).trim();
        if (data === '[DONE]') return;

        const delta = JSON.parse(data).choices?.[0]?.delta?.content;
        if (delta) {
          send({ delta });
          sentAny = true;
        }
      }
    }
  } catch (error) {
    // ถ้ายังไม่ได้ส่งอะไรออกไป ให้ไปใช้โหมด demo แทน
    if (!sentAny) throw error;
    send({ delta: '\n\n(การเชื่อมต่อขัดข้อง ลองถามใหม่อีกครั้งนะคะ)' });
  }

  if (!sentAny) {
    throw new Error('OpenAI stream returned no content');
  }
}

const sleep = (ms) => new Promise((resolve) => setTimeout(resolve, ms));

/// โหมด demo: ส่งข้อความทีละนิดให้ดูเหมือนพิมพ์
async function streamDemoResponse(message, send) {
  // แยกตามตัวอักษรจริง (ไม่ตัดอีโมจิกลางตัว)
  const chars = Array.from(generateDemoResponse(message).trim());

  for (let i = 0; i < chars.length; i += 6) {
    send({ delta: chars.slice(i, i + 6).join('') });
    await sleep(15);
  }
}

app.post('/api/chat', rateLimit, async (req, res) => {
  const { message, history, profile, stream } = req.body || {};

  if (typeof message !== 'string' || message.trim() === '') {
    return res.status(400).json({
      error: 'กรุณาส่งข้อความมาด้วย',
    });
  }

  const text = message.trim().slice(0, MAX_MESSAGE_LENGTH);
  const messages = buildMessages(text, history, profile);

  // ───── แบบ streaming (Server-Sent Events) ─────
  if (stream === true) {
    res.setHeader('Content-Type', 'text/event-stream; charset=utf-8');
    res.setHeader('Cache-Control', 'no-cache');
    res.setHeader('Connection', 'keep-alive');
    res.flushHeaders();

    const send = (payload) => {
      res.write(`data: ${JSON.stringify(payload)}\n\n`);
    };

    let mode = 'demo';

    if (useRealAi()) {
      try {
        await streamAiResponse(messages, send);
        mode = 'openai';
      } catch (error) {
        console.error('OpenAI Stream Error:', error.message);
      }
    }

    if (mode === 'demo') {
      await streamDemoResponse(text, send);
    }

    send({ done: true, mode });
    res.write('data: [DONE]\n\n');
    return res.end();
  }

  // ───── แบบตอบทีเดียว ─────
  if (useRealAi()) {
    try {
      const reply = await generateAiResponse(messages);
      return res.json({ reply, mode: 'openai' });
    } catch (error) {
      // เรียก AI จริงไม่ได้ ให้ใช้คำตอบ demo แทน แอปจะได้ไม่พัง
      console.error('OpenAI Error:', error.message);
    }
  }

  try {
    res.json({
      reply: generateDemoResponse(text),
      mode: 'demo',
    });
  } catch (error) {
    console.error('Demo AI Error:', error);

    res.status(500).json({
      error: 'ไม่สามารถประมวลผลข้อความได้',
    });
  }
});

const PORT = process.env.PORT || 3000;

app.listen(PORT, () => {
  console.log(`Jobber AI Backend running on port ${PORT}`);
  console.log(
    useRealAi()
      ? `Mode: OpenAI (${OPENAI_MODEL}) 🤖`
      : 'Mode: DEMO AI 🤖 (ใส่ OPENAI_API_KEY ใน .env เพื่อใช้ AI จริง)',
  );
});