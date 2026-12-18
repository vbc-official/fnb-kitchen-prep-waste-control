#!/usr/bin/env python3
"""Python runner and input validator for fnb-kitchen-prep-waste-control."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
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
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
