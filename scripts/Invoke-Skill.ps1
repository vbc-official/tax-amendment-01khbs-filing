<#
.SYNOPSIS
PowerShell runner for standalone skill repository tax-amendment-01khbs-filing.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/tax-amendment-01khbs-filing'
)

$ErrorActionPreference = 'Stop'
$SkillId = '045'
$SkillSlug = 'tax-amendment-01khbs-filing'
$RepoUrl = 'https://github.com/vbc-official/tax-amendment-01khbs-filing.git'

$RequiredInputs = @(
    @{ Field = 'Tờ khai gốc đã nộp'; Detail = 'File XML/PDF tờ khai của kỳ có sai sót và các kỳ tiếp theo (nếu có ảnh hưởng liên hoàn đến chỉ tiêu [43] VAT).' },
    @{ Field = 'Nguyên nhân & số liệu đúng'; Detail = 'Hóa đơn bỏ sót, hóa đơn điều chỉnh, chứng từ chi phí bị loại hoặc sai số học cần điều chỉnh.' },
    @{ Field = 'Tình trạng thanh kiểm tra'; Detail = 'Xác nhận cơ quan thuế đã ban hành Quyết định thanh tra/kiểm tra tại trụ sở cho kỳ thuế đó hay chưa.' },
    @{ Field = 'Ngày dự kiến nộp tiền'; Detail = 'Ngày thực tế nộp tiền thuế chênh lệch tăng và tiền chậm nộp vào NSNN.' }
)
$Checklist = @(
    'Tờ khai bổ sung (XML/PDF) kèm Mẫu 01/KHBS và Phụ lục 01-1/KHBS.',
    'Bảng tính chi tiết tiền chậm nộp 0,03%/ngày đến ngày thực nộp.',
    'Giấy nộp tiền NSNN (thuế gốc tăng thêm + tiền chậm nộp).',
    'Bút toán hạch toán điều chỉnh trên sổ kế toán (và cập nhật chỉ tiêu [37]/[38] nếu là VAT).'
)

$WorkflowSteps = @(
    @{ Step = 'Kiểm tra điều kiện và thời hiệu khai bổ sung (5 năm)'; Actions = @('Kiểm tra kỳ thuế sai sót có nằm trong thời hiệu 05 năm kể từ ngày hết hạn nộp tờ khai gốc theo Luật Quản lý thuế 108/2025/QH15 hay không.', 'Xác nhận kỳ thuế chưa có Quyết định thanh tra/kiểm tra tại trụ sở (nếu đã có quyết định thì quy trình xử lý sẽ khác tùy trường hợp tăng/giảm nghĩa vụ).') },
    @{ Step = 'Lập Tờ khai bổ sung và giải trình 01/KHBS, 01-1/KHBS'; Actions = @('Mở tờ khai kỳ sai sót ở trạng thái ''Khai bổ sung'' (chọn lần bổ sung thứ N), nhập số liệu đúng vào các chỉ tiêu tương ứng.', 'Tổng hợp chênh lệch trên Phụ lục 01-1/KHBS và lập Tờ khai 01/KHBS; ghi rõ lý do điều chỉnh trong phần giải trình.') },
    @{ Step = 'Xử lý ảnh hưởng liên hoàn đối với thuế GTGT (chỉ tiêu [43] -> [37]/[38])'; Actions = @('Nếu khai bổ sung kỳ cũ làm TĂNG số thuế GTGT còn được khấu trừ (tăng [43]): đưa phần chênh lệch tăng vào chỉ tiêu [38] (''Điều chỉnh tăng thuế GTGT còn được khấu trừ của các kỳ trước'') của kỳ hiện tại.', 'Nếu khai bổ sung kỳ cũ làm GIẢM số thuế GTGT còn được khấu trừ (giảm [43]): đưa phần chênh lệch giảm vào chỉ tiêu [37] của kỳ hiện tại (KHÔNG sửa lại chuỗi tờ khai các kỳ trung gian).') },
    @{ Step = 'Tính và nộp ngay số thuế tăng thêm + tiền chậm nộp'; Actions = @('Nếu phát sinh số thuế phải nộp tăng thêm, tính tiền chậm nộp = Số thuế tăng thêm x 0,03%/ngày x Số ngày từ ngày tiếp theo hạn nộp gốc đến ngày thực nộp.', 'Nộp tiền thuế gốc và tiền chậm nộp (tiểu mục 4911/4917...) vào NSNN ngay trong ngày nộp 01/KHBS.') },
    @{ Step = 'Hạch toán điều chỉnh sổ kế toán và lưu hồ sơ'; Actions = @('Ghi nhận bút toán điều chỉnh sổ sách kế toán (hoặc hồi tố theo VAS 29 nếu trọng yếu).', 'Lưu trọn bộ tờ khai bổ sung, 01/KHBS, 01-1/KHBS, chứng từ nộp tiền và tài liệu chứng minh sai sót.') }
)
$Rules = @(
    'Thời hiệu khai bổ sung hồ sơ khai thuế: 05 năm kể từ ngày hết hạn nộp hồ sơ khai thuế của kỳ có sai, sót (Luật QLT 108/2025/QH15).',
    'Tiền chậm nộp = Số thuế phải nộp tăng thêm x 0,03%/ngày x Số ngày chậm nộp.',
    'Quy tắc VAT liên hoàn: Chỉ sửa tờ khai của kỳ bị sai, sau đó đẩy chênh lệch chỉ tiêu [43] vào chỉ tiêu [37] (giảm khấu trừ) hoặc [38] (tăng khấu trừ) trên tờ khai 01/GTGT của kỳ hiện tại.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Lập hồ sơ khai bổ sung 01/KHBS (thời hiệu 5 năm Luật QLT 108/2025)'
            Category = 'Thuế & Kế toán Doanh nghiệp 2026'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}
