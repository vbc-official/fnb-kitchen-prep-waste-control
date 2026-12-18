<#
.SYNOPSIS
PowerShell runner for standalone skill repository fnb-kitchen-prep-waste-control.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/fnb-kitchen-prep-waste-control'
)

$ErrorActionPreference = 'Stop'
$SkillId = '305'
$SkillSlug = 'fnb-kitchen-prep-waste-control'
$RepoUrl = 'https://github.com/vbc-official/fnb-kitchen-prep-waste-control.git'

$RequiredInputs = @(
    @{ Field = 'Danh mục nguyên liệu tươi sống'; Detail = 'Các mặt hàng có hao hụt cao như thịt bò, heo, gà, cá nguyên con, tôm, mực, rau củ quả.' },
    @{ Field = 'Dữ liệu bán hàng theo ngày/tuần'; Detail = 'Sản lượng tiêu thụ bình quân của các món trong 4 tuần gần nhất (tách ngày thường và cuối tuần).' },
    @{ Field = 'Quy trình bảo quản hiện tại'; Detail = 'Thời hạn sử dụng nội bộ (Shelf-life) sau khi rã đông hoặc sơ chế, nhiệt độ kho mát/đông.' },
    @{ Field = 'Lịch sử hủy hàng gần nhất'; Detail = 'Ghi nhận các nguyên nhân hủy hàng hiện có (hỏng, quá hạn, cháy khét, khách trả món).' }
)
$Checklist = @(
    'Biểu mẫu kết quả Yield Test chuẩn cho top 20 nguyên liệu chi phí cao nhất của bếp.',
    'Bảng định mức PAR Level và Mẫu phiếu sơ chế hằng ngày (Daily Prep Sheet).',
    'Biểu mẫu Nhật ký hủy hàng (Waste Log) phân loại theo 4 nhóm nguyên nhân.',
    'Bộ nhãn dán kiểm soát hạn sử dụng (Day-dot / Shelf-life Labels) và quy định lưu kho FIFO.'
)

$WorkflowSteps = @(
    @{ Step = 'Thực hiện Yield Test thực tế cho các nguyên liệu trọng yếu'; Actions = @('Cân trọng lượng mua vào ban đầu (AP Weight), tiến hành sơ chế theo đúng chuẩn của nhà hàng rồi cân riêng từng phần: phần thịt chính dùng được (EP Weight), phần phụ phẩm tận dụng được (xương nấu nước dùng, thịt vụn làm nhân) và phần bỏ đi không dùng được.', 'Lặp lại test tối thiểu 3 lần trên các lô hàng khác nhau để lấy tỷ lệ thu hồi (Yield %) trung bình và cập nhật vào phần mềm tính giá vốn.') },
    @{ Step = 'Thiết lập bảng định mức tồn chuẩn (PAR Level) và Phiếu sơ chế (Prep List)'; Actions = @('Xác định lượng tồn tối thiểu (PAR Level) cho từng bán thành phẩm vào đầu ca dựa trên dự báo số khách ngày thường và cuối tuần.', 'Yêu cầu bếp trưởng lập Prep List vào cuối ca tối hôm trước hoặc đầu ca sáng, chỉ sơ chế đủ lượng cần dùng trong 24-48 giờ để giữ độ tươi và giảm hàng tồn.') },
    @{ Step = 'Áp dụng kỷ luật dán nhãn Date và luân chuyển FIFO/FEFO'; Actions = @('Quy định bắt buộc dán nhãn ghi rõ Tên nguyên liệu, Ngày sơ chế, Hạn sử dụng (Use-by Date) và Tên người sơ chế trên mọi hộp bảo quản.', 'Sắp xếp kho theo nguyên tắc FIFO (mới để sau/dưới, cũ để trước/trên) và kiểm tra hạn sử dụng đầu mỗi ca làm việc.') },
    @{ Step = 'Triển khai Nhật ký hủy hàng (Waste Log) bắt buộc ghi nhận'; Actions = @('Đặt bảng Waste Log tại khu vực bếp và quầy bar; mọi món ăn nấu hỏng, thực phẩm hết hạn hoặc bị khách trả lại đều phải cân/đếm và ghi lý do trước khi bỏ vào thùng rác.', 'Phân loại mã lỗi hủy hàng (Lỗi nhà cung cấp, Lỗi bảo quản, Lỗi chế biến, Lỗi order của phục vụ) để quy trách nhiệm chính xác.') },
    @{ Step = 'Tái chế sáng tạo phụ phẩm và họp rà soát tuần'; Actions = @('Thiết kế các món tận dụng phần cắt tỉa đạt chuẩn vệ sinh (ví dụ: đầu cá/xương nấu nước dùng, thịt vụn làm món nhân viên hoặc món đặc biệt trong ngày).', 'Tổng hợp giá trị tiền hủy hàng hằng tuần so với doanh thu; nếu vượt ngưỡng 1.5-2% phải điều chỉnh lại PAR Level hoặc đào tạo lại thao tác bếp.') }
)
$Rules = @(
    'Tỷ lệ thu hồi (Yield %) = (Trọng lượng sử dụng được EP / Trọng lượng mua ban đầu AP) x 100%.',
    'Tỷ lệ hao hụt (Waste %) = (Trọng lượng hao hụt / Trọng lượng mua ban đầu AP) x 100% = 100% - Yield %.',
    'Tỷ lệ hủy đồ ăn (Food Waste Rate %) = (Tổng giá trị hàng hủy trong kỳ / Tổng doanh thu F&B) x 100% (mục tiêu chuẩn ngành <= 1.5% - 2.0%).',
    'Lượng cần sơ chế (Prep Qty) = Mức PAR chuẩn ngày hôm nay - Lượng tồn đạt chuẩn còn lại từ hôm trước.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Kiểm soát định mức sơ chế (Yield Test) và giảm tỷ lệ hủy đồ ăn'
            Category = 'F&B, Nhà hàng, Khách sạn & Du lịch'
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
