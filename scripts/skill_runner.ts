import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
  "id": "305",
  "slug": "fnb-kitchen-prep-waste-control",
  "title": "Kiểm soát định mức sơ chế (Yield Test) và giảm tỷ lệ hủy đồ ăn",
  "description": "Thiết lập quy trình thực hiện Yield Test (kiểm tra tỷ lệ thu hồi thực tế) cho nguyên liệu tươi sống, chuẩn hóa bảng định mức sơ chế (Prep List) theo dự báo bán hàng và xây dựng nhật ký hủy hàng (Waste Log) để kéo giảm thất thoát bếp.",
  "category": "F&B, Nhà hàng, Khách sạn & Du lịch",
  "language": "vi",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Danh mục nguyên liệu tươi sống",
      "detail": "Các mặt hàng có hao hụt cao như thịt bò, heo, gà, cá nguyên con, tôm, mực, rau củ quả."
    },
    {
      "field": "Dữ liệu bán hàng theo ngày/tuần",
      "detail": "Sản lượng tiêu thụ bình quân của các món trong 4 tuần gần nhất (tách ngày thường và cuối tuần)."
    },
    {
      "field": "Quy trình bảo quản hiện tại",
      "detail": "Thời hạn sử dụng nội bộ (Shelf-life) sau khi rã đông hoặc sơ chế, nhiệt độ kho mát/đông."
    },
    {
      "field": "Lịch sử hủy hàng gần nhất",
      "detail": "Ghi nhận các nguyên nhân hủy hàng hiện có (hỏng, quá hạn, cháy khét, khách trả món)."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Thực hiện Yield Test thực tế cho các nguyên liệu trọng yếu",
      "actions": [
        "Cân trọng lượng mua vào ban đầu (AP Weight), tiến hành sơ chế theo đúng chuẩn của nhà hàng rồi cân riêng từng phần: phần thịt chính dùng được (EP Weight), phần phụ phẩm tận dụng được (xương nấu nước dùng, thịt vụn làm nhân) và phần bỏ đi không dùng được.",
        "Lặp lại test tối thiểu 3 lần trên các lô hàng khác nhau để lấy tỷ lệ thu hồi (Yield %) trung bình và cập nhật vào phần mềm tính giá vốn."
      ]
    },
    {
      "stepTitle": "Thiết lập bảng định mức tồn chuẩn (PAR Level) và Phiếu sơ chế (Prep List)",
      "actions": [
        "Xác định lượng tồn tối thiểu (PAR Level) cho từng bán thành phẩm vào đầu ca dựa trên dự báo số khách ngày thường và cuối tuần.",
        "Yêu cầu bếp trưởng lập Prep List vào cuối ca tối hôm trước hoặc đầu ca sáng, chỉ sơ chế đủ lượng cần dùng trong 24-48 giờ để giữ độ tươi và giảm hàng tồn."
      ]
    },
    {
      "stepTitle": "Áp dụng kỷ luật dán nhãn Date và luân chuyển FIFO/FEFO",
      "actions": [
        "Quy định bắt buộc dán nhãn ghi rõ Tên nguyên liệu, Ngày sơ chế, Hạn sử dụng (Use-by Date) và Tên người sơ chế trên mọi hộp bảo quản.",
        "Sắp xếp kho theo nguyên tắc FIFO (mới để sau/dưới, cũ để trước/trên) và kiểm tra hạn sử dụng đầu mỗi ca làm việc."
      ]
    },
    {
      "stepTitle": "Triển khai Nhật ký hủy hàng (Waste Log) bắt buộc ghi nhận",
      "actions": [
        "Đặt bảng Waste Log tại khu vực bếp và quầy bar; mọi món ăn nấu hỏng, thực phẩm hết hạn hoặc bị khách trả lại đều phải cân/đếm và ghi lý do trước khi bỏ vào thùng rác.",
        "Phân loại mã lỗi hủy hàng (Lỗi nhà cung cấp, Lỗi bảo quản, Lỗi chế biến, Lỗi order của phục vụ) để quy trách nhiệm chính xác."
      ]
    },
    {
      "stepTitle": "Tái chế sáng tạo phụ phẩm và họp rà soát tuần",
      "actions": [
        "Thiết kế các món tận dụng phần cắt tỉa đạt chuẩn vệ sinh (ví dụ: đầu cá/xương nấu nước dùng, thịt vụn làm món nhân viên hoặc món đặc biệt trong ngày).",
        "Tổng hợp giá trị tiền hủy hàng hằng tuần so với doanh thu; nếu vượt ngưỡng 1.5-2% phải điều chỉnh lại PAR Level hoặc đào tạo lại thao tác bếp."
      ]
    }
  ],
  "rules": [
    "Tỷ lệ thu hồi (Yield %) = (Trọng lượng sử dụng được EP / Trọng lượng mua ban đầu AP) x 100%.",
    "Tỷ lệ hao hụt (Waste %) = (Trọng lượng hao hụt / Trọng lượng mua ban đầu AP) x 100% = 100% - Yield %.",
    "Tỷ lệ hủy đồ ăn (Food Waste Rate %) = (Tổng giá trị hàng hủy trong kỳ / Tổng doanh thu F&B) x 100% (mục tiêu chuẩn ngành <= 1.5% - 2.0%).",
    "Lượng cần sơ chế (Prep Qty) = Mức PAR chuẩn ngày hôm nay - Lượng tồn đạt chuẩn còn lại từ hôm trước."
  ],
  "pitfalls": [
    "Nhân viên bếp sợ bị trừ lương nên lén vứt đồ hỏng mà không ghi vào Waste Log, khiến quản lý không bao giờ biết nguyên nhân thất thoát thật.",
    "Đánh giá nhà cung cấp chỉ dựa vào giá mua trên kg mà không làm Yield Test (ví dụ: cá rẻ hơn 10% nhưng tỷ lệ đầu xương/mạ băng cao hơn làm giá thành EP đắt hơn 15%).",
    "Sơ chế một lần cho cả tuần đối với các nguyên liệu nhanh xuống chất lượng, dẫn đến hao nước, đổi màu và phải hủy bỏ hàng loạt."
  ],
  "checklist": [
    "Biểu mẫu kết quả Yield Test chuẩn cho top 20 nguyên liệu chi phí cao nhất của bếp.",
    "Bảng định mức PAR Level và Mẫu phiếu sơ chế hằng ngày (Daily Prep Sheet).",
    "Biểu mẫu Nhật ký hủy hàng (Waste Log) phân loại theo 4 nhóm nguyên nhân.",
    "Bộ nhãn dán kiểm soát hạn sử dụng (Day-dot / Shelf-life Labels) và quy định lưu kho FIFO."
  ]
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
