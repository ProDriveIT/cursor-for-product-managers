# Verify Principia Skills and Conflicts SharePoint provisioning.
# Read-only. Run only on the principia CLI connection as JStock_jit.

[CmdletBinding()]
param(
    [string]$SiteUrl = 'https://principiaadv.sharepoint.com/sites/SkillsAndConflicts'
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$ExpectedConnection = 'principia'
$ExpectedAccount = 'JStock_jit@principia-advisory.com'
$StaffGroupId = 'd4832d30-8c2f-4608-9333-ae815daedcba'
$ReviewersGroupId = 'aa611c36-8e5d-4f07-9106-65569acb660b'
$StaffRoleName = 'Contribute - No Delete'
$failures = New-Object System.Collections.Generic.List[string]

function Invoke-M365 {
    param([Parameter(Mandatory)][AllowEmptyString()][string[]]$CliArgs)
    $output = & m365 @CliArgs 2>&1
    $text = ($output | ForEach-Object { "$_" }) -join [Environment]::NewLine
    if ($LASTEXITCODE -ne 0) {
        throw "m365 $($CliArgs -join ' ') failed:`n$text"
    }
    return $text
}

function Get-M365Json {
    param([Parameter(Mandatory)][string[]]$CliArgs)
    $text = Invoke-M365 ($CliArgs + @('--output', 'json'))
    if ([string]::IsNullOrWhiteSpace($text)) { return $null }
    return $text | ConvertFrom-Json
}

function Add-Failure {
    param([string]$Message)
    $failures.Add($Message) | Out-Null
    Write-Host "FAIL: $Message"
}

function Get-Field {
    param($Fields, [string]$InternalName)
    return @($Fields) | Where-Object { $_.InternalName -eq $InternalName } | Select-Object -First 1
}

$status = Get-M365Json @('status')
if ($status.connectionName -ne $ExpectedConnection -or $status.connectedAs -ne $ExpectedAccount) {
    throw "Wrong identity: $($status.connectionName) / $($status.connectedAs)"
}

$web = Get-M365Json @('spo', 'web', 'get', '--url', $SiteUrl)
if ([int]$web.Language -ne 1033) { Add-Failure "Site language is $($web.Language), expected 1033." }

$admins = @(Get-M365Json @('spo', 'site', 'admin', 'list', '--siteUrl', $SiteUrl, '--asAdmin'))
foreach ($needed in @('svc-registers@principia-advisory.com', 'jstock_jit@principia-advisory.com', 'tom.needham-bennett@principia-advisory.com', 'clive.garfield@principia-advisory.com')) {
    $hit = $admins | Where-Object { ([string]$_.LoginName).ToLower().Contains($needed) -or ([string]$_.Email).ToLower() -eq $needed }
    if (-not $hit) { Add-Failure "Missing site collection admin $needed" }
}

$webAssignments = Get-M365Json @('request', '--url', "$SiteUrl/_api/web/roleassignments?`$expand=Member,RoleDefinitionBindings", '--method', 'get')
$everyone = @($webAssignments.value) | Where-Object {
    ([string]$_.Member.LoginName) -match 'spo-grid-all-users|c:0\(\.s\|true'
}
if ($everyone) { Add-Failure 'Site still grants access to Everyone or Everyone except external users.' }

$roles = @(Get-M365Json @('spo', 'roledefinition', 'list', '--webUrl', $SiteUrl))
$staffRole = $roles | Where-Object { $_.Name -eq $StaffRoleName } | Select-Object -First 1
if (-not $staffRole) {
    Add-Failure "Missing permission level $StaffRoleName"
}
elseif (@($staffRole.BasePermissionsValue) -contains 'DeleteListItems') {
    Add-Failure "$StaffRoleName still includes DeleteListItems"
}

function Assert-ListField {
    param($Fields, [string]$ListTitle, [string]$InternalName, [string]$Type, [switch]$Indexed, [switch]$Unique)
    $field = Get-Field $Fields $InternalName
    if (-not $field) {
        Add-Failure "$ListTitle missing field $InternalName"
        return
    }
    if ($Type -and $field.TypeAsString -ne $Type) {
        Add-Failure "$ListTitle.$InternalName type is $($field.TypeAsString), expected $Type"
    }
    if ($Indexed -and -not $field.Indexed) {
        Add-Failure "$ListTitle.$InternalName is not indexed"
    }
    if ($Unique -and -not $field.EnforceUniqueValues) {
        Add-Failure "$ListTitle.$InternalName is not unique"
    }
}

$questionFields = @(Get-M365Json @('spo', 'field', 'list', '--webUrl', $SiteUrl, '--listTitle', 'Skills Questions'))
Assert-ListField $questionFields 'Skills Questions' 'Title' 'Text' -Indexed -Unique
Assert-ListField $questionFields 'Skills Questions' 'Section' 'Text'
Assert-ListField $questionFields 'Skills Questions' 'SortOrder' 'Number'
Assert-ListField $questionFields 'Skills Questions' 'QuestionText' 'Note'
Assert-ListField $questionFields 'Skills Questions' 'AnswerType' 'Choice'
Assert-ListField $questionFields 'Skills Questions' 'Options' 'Note'
Assert-ListField $questionFields 'Skills Questions' 'Active' 'Boolean'

$answerFields = @(Get-M365Json @('spo', 'field', 'list', '--webUrl', $SiteUrl, '--listTitle', 'Skills Answers'))
Assert-ListField $answerFields 'Skills Answers' 'Title' 'Text' -Indexed
Assert-ListField $answerFields 'Skills Answers' 'UserKey' 'Text' -Indexed
Assert-ListField $answerFields 'Skills Answers' 'StaffName' 'Text'
Assert-ListField $answerFields 'Skills Answers' 'QuestionKey' 'Text' -Indexed
Assert-ListField $answerFields 'Skills Answers' 'Section' 'Text'
Assert-ListField $answerFields 'Skills Answers' 'Question' 'Note'
Assert-ListField $answerFields 'Skills Answers' 'Answer' 'Note'
Assert-ListField $answerFields 'Skills Answers' 'Details' 'Note'
Assert-ListField $answerFields 'Skills Answers' 'LastUpdated' 'DateTime'
$answerTitle = Get-Field $answerFields 'Title'
if ($answerTitle -and $answerTitle.EnforceUniqueValues) {
    Add-Failure 'Skills Answers.Title is unique, which SharePoint rejects when item-level security is enabled.'
}

$conflictFields = @(Get-M365Json @('spo', 'field', 'list', '--webUrl', $SiteUrl, '--listTitle', 'Conflicts of Interest'))
foreach ($name in @('UserKey', 'StaffName', 'PrincipiaEmail', 'RoleAtOrg', 'ExpectedDuration')) {
    Assert-ListField $conflictFields 'Conflicts of Interest' $name 'Text' -Indexed:($name -eq 'UserKey')
}
Assert-ListField $conflictFields 'Conflicts of Interest' 'Status' 'Choice' -Indexed
Assert-ListField $conflictFields 'Conflicts of Interest' 'DateEnded' 'DateTime'
Assert-ListField $conflictFields 'Conflicts of Interest' 'OrganisationType' 'Note'
Assert-ListField $conflictFields 'Conflicts of Interest' 'DateBegan' 'DateTime'
Assert-ListField $conflictFields 'Conflicts of Interest' 'PeopleInCommon' 'Choice'
Assert-ListField $conflictFields 'Conflicts of Interest' 'PeopleInCommonDetails' 'Note'
Assert-ListField $conflictFields 'Conflicts of Interest' 'SubjectOverlap' 'Choice'
Assert-ListField $conflictFields 'Conflicts of Interest' 'SubjectOverlapDetails' 'Note'
Assert-ListField $conflictFields 'Conflicts of Interest' 'ClientsInCommon' 'Choice'
Assert-ListField $conflictFields 'Conflicts of Interest' 'ClientsInCommonDetails' 'Note'
Assert-ListField $conflictFields 'Conflicts of Interest' 'OtherConflict' 'Choice'
Assert-ListField $conflictFields 'Conflicts of Interest' 'OtherConflictDetails' 'Note'
Assert-ListField $conflictFields 'Conflicts of Interest' 'LastUpdated' 'DateTime'

$questions = Get-M365Json @('spo', 'list', 'get', '--webUrl', $SiteUrl, '--title', 'Skills Questions', '--properties', 'Title,ReadSecurity,WriteSecurity,ItemCount,HasUniqueRoleAssignments')
$answers = Get-M365Json @('spo', 'list', 'get', '--webUrl', $SiteUrl, '--title', 'Skills Answers', '--properties', 'Title,ReadSecurity,WriteSecurity,ItemCount,HasUniqueRoleAssignments')
$conflicts = Get-M365Json @('spo', 'list', 'get', '--webUrl', $SiteUrl, '--title', 'Conflicts of Interest', '--properties', 'Title,ReadSecurity,WriteSecurity,ItemCount,HasUniqueRoleAssignments')

if ([int]$questions.ReadSecurity -ne 1 -or [int]$questions.WriteSecurity -ne 1) { Add-Failure 'Skills Questions should not use item-level security.' }
if ([int]$answers.ReadSecurity -ne 2 -or [int]$answers.WriteSecurity -ne 2) { Add-Failure 'Skills Answers item-level security is not ReadSecurity=2 WriteSecurity=2.' }
if ([int]$conflicts.ReadSecurity -ne 2 -or [int]$conflicts.WriteSecurity -ne 2) { Add-Failure 'Conflicts of Interest item-level security is not ReadSecurity=2 WriteSecurity=2.' }
if (-not $questions.HasUniqueRoleAssignments) { Add-Failure 'Skills Questions still inherits site permissions.' }
if (-not $answers.HasUniqueRoleAssignments) { Add-Failure 'Skills Answers still inherits site permissions.' }
if (-not $conflicts.HasUniqueRoleAssignments) { Add-Failure 'Conflicts of Interest still inherits site permissions.' }
if ([int]$questions.ItemCount -ne 44) { Add-Failure "Skills Questions item count is $($questions.ItemCount), expected 44." }

$items = @(Get-M365Json @('spo', 'listitem', 'list', '--webUrl', $SiteUrl, '--listTitle', 'Skills Questions', '--fields', 'Title,Section,SortOrder,QuestionText,AnswerType,Options,Active'))
if ($items.Count -ne 44) { Add-Failure "Seeded question rows: $($items.Count), expected 44." }
$sk10 = $items | Where-Object { $_.Title -eq 'SK-10' } | Select-Object -First 1
$sk12 = $items | Where-Object { $_.Title -eq 'SK-12' } | Select-Object -First 1
$sk13 = $items | Where-Object { $_.Title -eq 'SK-13' } | Select-Object -First 1
$sk40 = $items | Where-Object { $_.Title -eq 'SK-40' } | Select-Object -First 1
$sk23 = $items | Where-Object { $_.Title -eq 'SK-23' } | Select-Object -First 1
$sk39 = $items | Where-Object { $_.Title -eq 'SK-39' } | Select-Object -First 1
if (-not $sk10 -or $sk10.QuestionText -notmatch 'practical/') { Add-Failure 'SK-10 typo fix missing.' }
if (-not $sk12 -or $sk12.AnswerType -ne 'YN_Details') { Add-Failure 'SK-12 is not YN_Details.' }
if (-not $sk13 -or $sk13.QuestionText.Length -lt 255) { Add-Failure 'SK-13 question text truncated or missing.' }
if (-not $sk40 -or $sk40.QuestionText -notmatch 'should') { Add-Failure 'SK-40 typo fix missing.' }
if (-not $sk23 -or (@($sk23.Options -split "`n")).Count -ne 18) { Add-Failure 'SK-23 does not have 18 sector options.' }
if (-not $sk39 -or (@($sk39.Options -split "`n")).Count -ne 9) { Add-Failure 'SK-39 does not have 9 region options.' }

function Assert-ListRole {
    param([string]$ListTitle, [string]$GroupId, [string]$RoleName)
    $encoded = [uri]::EscapeDataString($ListTitle)
    $assignments = Get-M365Json @('request', '--url', "$SiteUrl/_api/web/lists/getbytitle('$encoded')/roleassignments?`$expand=Member,RoleDefinitionBindings", '--method', 'get')
    $row = @($assignments.value) | Where-Object { ([string]$_.Member.LoginName) -like "*$GroupId*" -or ([string]$_.Member.Title) -like "*$GroupId*" }
    if (-not $row) {
        Add-Failure "$ListTitle has no assignment for group $GroupId"
        return
    }
    $roleNames = @($row.RoleDefinitionBindings | ForEach-Object { $_.Name })
    if ($roleNames -notcontains $RoleName) {
        Add-Failure "$ListTitle group $GroupId roles are $($roleNames -join ', '), expected $RoleName"
    }
}

Assert-ListRole 'Skills Questions' $StaffGroupId 'Read'
Assert-ListRole 'Skills Questions' $ReviewersGroupId 'Full Control'
Assert-ListRole 'Skills Answers' $StaffGroupId $StaffRoleName
Assert-ListRole 'Skills Answers' $ReviewersGroupId 'Full Control'
Assert-ListRole 'Conflicts of Interest' $StaffGroupId $StaffRoleName
Assert-ListRole 'Conflicts of Interest' $ReviewersGroupId 'Full Control'

$reminderFields = @(Get-M365Json @('spo', 'field', 'list', '--webUrl', $SiteUrl, '--listTitle', 'Reminder Log'))
Assert-ListField $reminderFields 'Reminder Log' 'UserKey' 'Text' -Indexed
Assert-ListField $reminderFields 'Reminder Log' 'LastReminded' 'DateTime'
Assert-ListField $reminderFields 'Reminder Log' 'FlowName' 'Text'
$staffDirFields = @(Get-M365Json @('spo', 'field', 'list', '--webUrl', $SiteUrl, '--listTitle', 'Staff Directory'))
Assert-ListField $staffDirFields 'Staff Directory' 'UserKey' 'Text' -Indexed -Unique
Assert-ListField $staffDirFields 'Staff Directory' 'StaffName' 'Text'
Assert-ListField $staffDirFields 'Staff Directory' 'PrincipiaEmail' 'Text'
$reviewerFields = @(Get-M365Json @('spo', 'field', 'list', '--webUrl', $SiteUrl, '--listTitle', 'App Reviewers'))
Assert-ListField $reviewerFields 'App Reviewers' 'UserKey' 'Text' -Indexed -Unique

function Assert-NoStaffAccess {
    param([string]$ListTitle)
    $encoded = [uri]::EscapeDataString($ListTitle)
    $assignments = Get-M365Json @('request', '--url', "$SiteUrl/_api/web/lists/getbytitle('$encoded')/roleassignments?`$expand=Member,RoleDefinitionBindings", '--method', 'get')
    $staff = @($assignments.value) | Where-Object { ([string]$_.Member.LoginName) -like "*$StaffGroupId*" }
    if ($staff) { Add-Failure "$ListTitle still grants Staff access." }
}

foreach ($privateList in @('Reminder Log', 'Staff Directory')) {
    $meta = Get-M365Json @('spo', 'list', 'get', '--webUrl', $SiteUrl, '--title', $privateList, '--properties', 'Title,HasUniqueRoleAssignments,ReadSecurity,WriteSecurity')
    if (-not $meta.HasUniqueRoleAssignments) { Add-Failure "$privateList still inherits site permissions." }
    Assert-ListRole $privateList $ReviewersGroupId 'Full Control'
    Assert-NoStaffAccess $privateList
}

$appReviewers = Get-M365Json @('spo', 'list', 'get', '--webUrl', $SiteUrl, '--title', 'App Reviewers', '--properties', 'Title,HasUniqueRoleAssignments,ItemCount')
if (-not $appReviewers.HasUniqueRoleAssignments) { Add-Failure 'App Reviewers still inherits site permissions.' }
Assert-ListRole 'App Reviewers' $StaffGroupId 'Read'
Assert-ListRole 'App Reviewers' $ReviewersGroupId 'Full Control'

$staffRows = @(Get-M365Json @('spo', 'listitem', 'list', '--webUrl', $SiteUrl, '--listTitle', 'Staff Directory', '--fields', 'Title,UserKey,PrincipiaEmail'))
$reviewerRows = @(Get-M365Json @('spo', 'listitem', 'list', '--webUrl', $SiteUrl, '--listTitle', 'App Reviewers', '--fields', 'Title,UserKey'))
if ($staffRows.Count -lt 2) { Add-Failure "Staff Directory has $($staffRows.Count) rows, expected the Stage 1 Staff members." }
if ($reviewerRows.Count -lt 3) { Add-Failure "App Reviewers has $($reviewerRows.Count) rows, expected the Stage 1 Reviewers." }
foreach ($needed in @('catherine.greene@principia-advisory.com', 'tom.needham-bennett@principia-advisory.com')) {
    if (-not ($staffRows | Where-Object { $_.UserKey -eq $needed })) { Add-Failure "Staff Directory missing $needed" }
}
foreach ($needed in @('catherine.greene@principia-advisory.com', 'tom.needham-bennett@principia-advisory.com', 'clive.garfield@principia-advisory.com')) {
    if (-not ($reviewerRows | Where-Object { $_.UserKey -eq $needed })) { Add-Failure "App Reviewers missing $needed" }
}

$answerViews = @(Get-M365Json @('spo', 'list', 'view', 'list', '--webUrl', $SiteUrl, '--listTitle', 'Skills Answers'))
$conflictViews = @(Get-M365Json @('spo', 'list', 'view', 'list', '--webUrl', $SiteUrl, '--listTitle', 'Conflicts of Interest'))
if (-not ($answerViews | Where-Object { $_.Title -eq 'Export - Skills' })) { Add-Failure 'Missing view Export - Skills' }
$activeView = $conflictViews | Where-Object { $_.Title -eq 'Export - Active Conflicts' } | Select-Object -First 1
$allView = $conflictViews | Where-Object { $_.Title -eq 'Export - All Conflicts' } | Select-Object -First 1
if (-not $activeView) { Add-Failure 'Missing view Export - Active Conflicts' }
elseif ($activeView.ViewQuery -notmatch 'Ended') { Add-Failure 'Export - Active Conflicts is not filtered on Ended.' }
if (-not $allView) { Add-Failure 'Missing view Export - All Conflicts' }

if ($failures.Count -gt 0) {
    throw "Verification failed with $($failures.Count) issue(s)."
}

Write-Host 'Verification passed.'
Write-Host "Site: $SiteUrl"
Write-Host "Seeded questions: $($items.Count)"
Write-Host "Skills Answers ReadSecurity/WriteSecurity: $($answers.ReadSecurity)/$($answers.WriteSecurity)"
Write-Host "Conflicts ReadSecurity/WriteSecurity: $($conflicts.ReadSecurity)/$($conflicts.WriteSecurity)"
