#!/usr/bin/env python3
"""Python runner and input validator for tax-amendment-01khbs-filing."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "045",
  "slug": "tax-amendment-01khbs-filing",
  "title": "Lập hồ sơ khai bổ sung 01/KHBS (thời hiệu 5 năm Luật QLT 108/2025)",
  "description": "Hướng dẫn lập hồ sơ khai bổ sung thuế (Tờ khai điều chỉnh, Bản giải trình khai bổ sung 01/KHBS và 01-1/KHBS) khi phát hiện sai sót kỳ cũ, kiểm soát thời hiệu 5 năm theo Luật Quản lý thuế 108/2025/QH15 và xử lý tiền chậm nộp.",
  "category": "Thuế & Kế toán Doanh nghiệp 2026",
  "language": "vi",
  "nd30Compliant": true,
  "inputsRequired": [
    {
      "field": "Tờ khai gốc đã nộp",
      "detail": "File XML/PDF tờ khai của kỳ có sai sót và các kỳ tiếp theo (nếu có ảnh hưởng liên hoàn đến chỉ tiêu [43] VAT)."
    },
    {
      "field": "Nguyên nhân & số liệu đúng",
      "detail": "Hóa đơn bỏ sót, hóa đơn điều chỉnh, chứng từ chi phí bị loại hoặc sai số học cần điều chỉnh."
    },
    {
      "field": "Tình trạng thanh kiểm tra",
      "detail": "Xác nhận cơ quan thuế đã ban hành Quyết định thanh tra/kiểm tra tại trụ sở cho kỳ thuế đó hay chưa."
    },
    {
      "field": "Ngày dự kiến nộp tiền",
      "detail": "Ngày thực tế nộp tiền thuế chênh lệch tăng và tiền chậm nộp vào NSNN."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Kiểm tra điều kiện và thời hiệu khai bổ sung (5 năm)",
      "actions": [
        "Kiểm tra kỳ thuế sai sót có nằm trong thời hiệu 05 năm kể từ ngày hết hạn nộp tờ khai gốc theo Luật Quản lý thuế 108/2025/QH15 hay không.",
        "Xác nhận kỳ thuế chưa có Quyết định thanh tra/kiểm tra tại trụ sở (nếu đã có quyết định thì quy trình xử lý sẽ khác tùy trường hợp tăng/giảm nghĩa vụ)."
      ]
    },
    {
      "stepTitle": "Lập Tờ khai bổ sung và giải trình 01/KHBS, 01-1/KHBS",
      "actions": [
        "Mở tờ khai kỳ sai sót ở trạng thái 'Khai bổ sung' (chọn lần bổ sung thứ N), nhập số liệu đúng vào các chỉ tiêu tương ứng.",
        "Tổng hợp chênh lệch trên Phụ lục 01-1/KHBS và lập Tờ khai 01/KHBS; ghi rõ lý do điều chỉnh trong phần giải trình."
      ]
    },
    {
      "stepTitle": "Xử lý ảnh hưởng liên hoàn đối với thuế GTGT (chỉ tiêu [43] -> [37]/[38])",
      "actions": [
        "Nếu khai bổ sung kỳ cũ làm TĂNG số thuế GTGT còn được khấu trừ (tăng [43]): đưa phần chênh lệch tăng vào chỉ tiêu [38] ('Điều chỉnh tăng thuế GTGT còn được khấu trừ của các kỳ trước') của kỳ hiện tại.",
        "Nếu khai bổ sung kỳ cũ làm GIẢM số thuế GTGT còn được khấu trừ (giảm [43]): đưa phần chênh lệch giảm vào chỉ tiêu [37] của kỳ hiện tại (KHÔNG sửa lại chuỗi tờ khai các kỳ trung gian)."
      ]
    },
    {
      "stepTitle": "Tính và nộp ngay số thuế tăng thêm + tiền chậm nộp",
      "actions": [
        "Nếu phát sinh số thuế phải nộp tăng thêm, tính tiền chậm nộp = Số thuế tăng thêm x 0,03%/ngày x Số ngày từ ngày tiếp theo hạn nộp gốc đến ngày thực nộp.",
        "Nộp tiền thuế gốc và tiền chậm nộp (tiểu mục 4911/4917...) vào NSNN ngay trong ngày nộp 01/KHBS."
      ]
    },
    {
      "stepTitle": "Hạch toán điều chỉnh sổ kế toán và lưu hồ sơ",
      "actions": [
        "Ghi nhận bút toán điều chỉnh sổ sách kế toán (hoặc hồi tố theo VAS 29 nếu trọng yếu).",
        "Lưu trọn bộ tờ khai bổ sung, 01/KHBS, 01-1/KHBS, chứng từ nộp tiền và tài liệu chứng minh sai sót."
      ]
    }
  ],
  "rules": [
    "Thời hiệu khai bổ sung hồ sơ khai thuế: 05 năm kể từ ngày hết hạn nộp hồ sơ khai thuế của kỳ có sai, sót (Luật QLT 108/2025/QH15).",
    "Tiền chậm nộp = Số thuế phải nộp tăng thêm x 0,03%/ngày x Số ngày chậm nộp.",
    "Quy tắc VAT liên hoàn: Chỉ sửa tờ khai của kỳ bị sai, sau đó đẩy chênh lệch chỉ tiêu [43] vào chỉ tiêu [37] (giảm khấu trừ) hoặc [38] (tăng khấu trừ) trên tờ khai 01/GTGT của kỳ hiện tại."
  ],
  "pitfalls": [
    "Khi sửa chỉ tiêu [43] của kỳ cũ lại đi khai bổ sung hàng loạt tất cả các tờ khai từ kỳ đó đến nay thay vì dùng chỉ tiêu [37]/[38] tại kỳ hiện tại.",
    "Nộp 01/KHBS làm tăng số thuế phải nộp nhưng quên nộp tiền thuế và tiền chậm nộp kèm theo, dẫn đến bị cưỡng chế hoặc tiếp tục tính chậm nộp.",
    "Không ghi rõ lý do giải trình hoặc thiếu chứng từ đính kèm khi khai bổ sung làm giảm số thuế phải nộp."
  ],
  "checklist": [
    "Tờ khai bổ sung (XML/PDF) kèm Mẫu 01/KHBS và Phụ lục 01-1/KHBS.",
    "Bảng tính chi tiết tiền chậm nộp 0,03%/ngày đến ngày thực nộp.",
    "Giấy nộp tiền NSNN (thuế gốc tăng thêm + tiền chậm nộp).",
    "Bút toán hạch toán điều chỉnh trên sổ kế toán (và cập nhật chỉ tiêu [37]/[38] nếu là VAT)."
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
