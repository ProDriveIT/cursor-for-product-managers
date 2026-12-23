# Provision Principia Skills and Conflicts SharePoint lists.
# Idempotent. Run only on the principia CLI connection as JStock_jit.

[CmdletBinding()]
param(
    [string]$SiteUrl = 'https://principiaadv.sharepoint.com/sites/SkillsAndConflicts',
    [string]$SeedPath = (Join-Path $PSScriptRoot 'skills-questions-seed.json')
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$ExpectedConnection = 'principia'
$ExpectedAccount = 'JStock_jit@principia-advisory.com'
$ServiceAccount = 'svc-registers@principia-advisory.com'
$StaffGroupId = 'd4832d30-8c2f-4608-9333-ae815daedcba'
$ReviewersGroupId = 'aa611c36-8e5d-4f07-9106-65569acb660b'
$SiteAdmins = @(
    'JStock_jit@principia-advisory.com',
    'tom.needham-bennett@principia-advisory.com',
    'clive.garfield@principia-advisory.com'
)
$StaffRoleName = 'Contribute - No Delete'
$RoleFullControl = 1073741829
$RoleRead = 1073741826
$script:FieldCache = @{}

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

function Test-M365Ok {
    param([Parameter(Mandatory)][string[]]$CliArgs)
    $null = & m365 @CliArgs --output none 2>&1
    return ($LASTEXITCODE -eq 0)
}

function Get-ListByTitle {
    param([string]$Title)
    $lists = @(Get-M365Json @('spo', 'list', 'list', '--webUrl', $SiteUrl, '--properties', 'Id,Title,Hidden'))
    return $lists | Where-Object { $_.Title -eq $Title } | Select-Object -First 1
}

function Get-ListFields {
    param(
        [string]$ListTitle,
        [switch]$Refresh
    )
    if ($Refresh -or -not $script:FieldCache.ContainsKey($ListTitle)) {
        $script:FieldCache[$ListTitle] = @(Get-M365Json @('spo', 'field', 'list', '--webUrl', $SiteUrl, '--listTitle', $ListTitle))
    }
    return @($script:FieldCache[$ListTitle])
}

function Ensure-List {
    param(
        [string]$Title,
        [string]$Description
    )
    $existing = Get-ListByTitle -Title $Title
    if ($existing) {
        Write-Host "List exists: $Title"
        return $existing
    }
    Write-Host "Creating list: $Title"
    $null = Invoke-M365 @(
        'spo', 'list', 'add',
        '--webUrl', $SiteUrl,
        '--title', $Title,
        '--baseTemplate', 'GenericList',
        '--description', $Description,
        '--enableVersioning', 'true',
        '--majorVersionLimit', '50',
        '--enableAttachments', 'false',
        '--disableCommenting', 'true',
        '--onQuickLaunch', 'true'
    )
    return Get-ListByTitle -Title $Title
}

function New-FieldXml {
    param(
        [string]$Type,
        [string]$Name,
        [string]$DisplayName,
        [switch]$Required,
        [switch]$Indexed,
        [switch]$Unique,
        [string]$Format,
        [string[]]$Choices,
        [string]$Default
    )
    $requiredValue = if ($Required) { 'TRUE' } else { 'FALSE' }
    $indexedValue = if ($Indexed -or $Unique) { 'TRUE' } else { 'FALSE' }
    $uniqueValue = if ($Unique) { 'TRUE' } else { 'FALSE' }
    $attrs = @(
        "Type=`"$Type`""
        "DisplayName=`"$([System.Security.SecurityElement]::Escape($DisplayName))`""
        "Name=`"$Name`""
        "StaticName=`"$Name`""
        "Required=`"$requiredValue`""
        "Indexed=`"$indexedValue`""
        "EnforceUniqueValues=`"$uniqueValue`""
        'Group="Principia Registers"'
    )
    if ($Format) { $attrs += "Format=`"$Format`"" }
    if ($Type -eq 'Note') {
        $attrs += 'NumLines="6"'
        $attrs += 'RichText="FALSE"'
        $attrs += 'AppendOnly="FALSE"'
    }
    if ($Type -eq 'Number') {
        $attrs += 'Decimals="0"'
    }
    $inner = ''
    if ($Choices -and $Choices.Count -gt 0) {
        $choiceXml = ($Choices | ForEach-Object { "<CHOICE>$([System.Security.SecurityElement]::Escape($_))</CHOICE>" }) -join ''
        $inner += "<CHOICES>$choiceXml</CHOICES>"
    }
    if ($null -ne $Default -and $Default -ne '') {
        $inner += "<Default>$([System.Security.SecurityElement]::Escape($Default))</Default>"
    }
    return "<Field $($attrs -join ' ')>$inner</Field>"
}

function Ensure-Field {
    param(
        [string]$ListTitle,
        [string]$InternalName,
        [string]$Xml
    )
    $fields = Get-ListFields -ListTitle $ListTitle
    $existing = $fields | Where-Object { $_.InternalName -eq $InternalName } | Select-Object -First 1
    if ($existing) { return }
    Write-Host "Adding field $ListTitle.$InternalName"
    $null = Invoke-M365 @(
        'spo', 'field', 'add',
        '--webUrl', $SiteUrl,
        '--listTitle', $ListTitle,
        '--xml', $Xml,
        '--options', 'AddFieldToDefaultView'
    )
    $created = Get-ListFields -ListTitle $ListTitle -Refresh | Where-Object { $_.InternalName -eq $InternalName } | Select-Object -First 1
    if (-not $created) {
        throw "Field $ListTitle.$InternalName was not created with the expected internal name."
    }
}

function Set-FieldDisplayName {
    param(
        [string]$ListTitle,
        [string]$InternalName,
        [string]$DisplayName
    )
    $field = Get-ListFields -ListTitle $ListTitle | Where-Object { $_.InternalName -eq $InternalName } | Select-Object -First 1
    if (-not $field) { throw "Cannot rename missing field $ListTitle.$InternalName" }
    if ($field.Title -eq $DisplayName) { return }
    Write-Host "Renaming $ListTitle.$InternalName to '$DisplayName'"
    Set-FieldProperties $ListTitle $InternalName @{ Title = $DisplayName }
    $null = Get-ListFields -ListTitle $ListTitle -Refresh
}

function Set-FieldProperties {
    param(
        [string]$ListTitle,
        [string]$InternalName,
        [hashtable]$Properties
    )
    $cliArgs = @(
        'spo', 'field', 'set',
        '--webUrl', $SiteUrl,
        '--listTitle', $ListTitle,
        '--internalName', $InternalName
    )
    foreach ($key in $Properties.Keys) {
        $cliArgs += @("--$key", [string]$Properties[$key])
    }
    $null = Invoke-M365 $cliArgs
}

function Ensure-View {
    param(
        [string]$ListTitle,
        [string]$Title,
        [string]$Fields,
        [string]$ViewQuery,
        [switch]$Default
    )
    $views = @(Get-M365Json @('spo', 'list', 'view', 'list', '--webUrl', $SiteUrl, '--listTitle', $ListTitle))
    $existing = $views | Where-Object { $_.Title -eq $Title } | Select-Object -First 1
    if (-not $existing) {
        Write-Host "Creating view $ListTitle / $Title"
        $cliArgs = @(
            'spo', 'list', 'view', 'add',
            '--webUrl', $SiteUrl,
            '--listTitle', $ListTitle,
            '--title', $Title,
            '--fields', $Fields,
            '--rowLimit', '5000',
            '--paged', 'true'
        )
        if ($ViewQuery) { $cliArgs += @('--viewQuery', $ViewQuery) }
        if ($Default) { $cliArgs += '--default' }
        $null = Invoke-M365 $cliArgs
        return
    }
    Write-Host "View exists: $ListTitle / $Title"
    if ($Default -and -not $existing.DefaultView) {
        $null = Invoke-M365 @(
            'spo', 'list', 'view', 'set',
            '--webUrl', $SiteUrl,
            '--listTitle', $ListTitle,
            '--title', $Title,
            '--DefaultView', 'true'
        )
    }
}

function Get-WebRoleAssignments {
    $url = "$SiteUrl/_api/web/roleassignments?`$expand=Member,RoleDefinitionBindings"
    return Get-M365Json @('request', '--url', $url, '--method', 'get')
}

function Get-ListRoleAssignments {
    param([string]$ListTitle)
    $encoded = [uri]::EscapeDataString($ListTitle).Replace("'", "''")
    $url = "$SiteUrl/_api/web/lists/getbytitle('$encoded')/roleassignments?`$expand=Member,RoleDefinitionBindings"
    return Get-M365Json @('request', '--url', $url, '--method', 'get')
}

function Test-PrincipalHasRole {
    param(
        $Assignments,
        [string]$LoginFragment,
        [int]$RoleId
    )
    $rows = @($Assignments.value)
    foreach ($row in $rows) {
        $login = [string]$row.Member.LoginName
        $title = [string]$row.Member.Title
        if ($login -like "*$LoginFragment*" -or $title -like "*$LoginFragment*") {
            $roleIds = @($row.RoleDefinitionBindings | ForEach-Object { [int]$_.Id })
            if ($roleIds -contains $RoleId) { return $true }
        }
    }
    return $false
}

Write-Host 'Checking CLI identity...'
$status = Get-M365Json @('status')
if ($status.connectionName -ne $ExpectedConnection -or $status.connectedAs -ne $ExpectedAccount) {
    throw "Wrong identity: $($status.connectionName) / $($status.connectedAs). Expected $ExpectedConnection / $ExpectedAccount."
}

if (-not (Test-Path -LiteralPath $SeedPath)) {
    throw "Seed file not found: $SeedPath"
}
$seed = @(Get-Content -LiteralPath $SeedPath -Raw -Encoding utf8 | ConvertFrom-Json)
if ($seed.Count -ne 44) {
    throw "Seed must contain 44 questions. Found $($seed.Count)."
}

Write-Host 'Ensuring site...'
if (-not (Test-M365Ok @('spo', 'site', 'get', '--url', $SiteUrl))) {
    Write-Host "Creating communication site $SiteUrl"
    $null = Invoke-M365 @(
        'spo', 'site', 'add',
        '--type', 'CommunicationSite',
        '--url', $SiteUrl,
        '--title', 'Skills and Conflicts',
        '--description', 'Private site for the Principia skills matrix and conflicts of interest register.',
        '--siteDesign', 'Blank',
        '--lcid', '1033',
        '--owners', $ServiceAccount
    )
    Start-Sleep -Seconds 10
}

foreach ($admin in $SiteAdmins) {
    $admins = @(Get-M365Json @('spo', 'site', 'admin', 'list', '--siteUrl', $SiteUrl, '--asAdmin'))
    $already = $admins | Where-Object { $_.LoginName -like "*$admin" -or $_.Email -eq $admin }
    if (-not $already) {
        Write-Host "Adding site collection admin $admin"
        $null = Invoke-M365 @('spo', 'site', 'admin', 'add', '--siteUrl', $SiteUrl, '--userName', $admin, '--asAdmin')
    }
}

Write-Host 'Hardening site sharing...'
$null = Invoke-M365 @(
    'spo', 'site', 'set',
    '--url', $SiteUrl,
    '--sharingCapability', 'Disabled',
    '--shareByEmailEnabled', 'false',
    '--wait'
)
$null = Invoke-M365 @('spo', 'site', 'accessrequest', 'setting', 'set', '--siteUrl', $SiteUrl, '--disabled')

Write-Host 'Ensuring Entra groups on the site...'
$null = Invoke-M365 @('spo', 'user', 'ensure', '--webUrl', $SiteUrl, '--entraGroupId', $StaffGroupId)
$null = Invoke-M365 @('spo', 'user', 'ensure', '--webUrl', $SiteUrl, '--entraGroupId', $ReviewersGroupId)

$roles = @(Get-M365Json @('spo', 'roledefinition', 'list', '--webUrl', $SiteUrl))
$staffRole = $roles | Where-Object { $_.Name -eq $StaffRoleName } | Select-Object -First 1
if (-not $staffRole) {
    $contribute = $roles | Where-Object { $_.RoleTypeKind -eq 3 } | Select-Object -First 1
    if (-not $contribute) { throw 'Contribute role definition not found.' }
    $rights = @($contribute.BasePermissionsValue | Where-Object { $_ -notin @('DeleteListItems', 'DeleteVersions') })
    Write-Host "Creating permission level $StaffRoleName"
    $null = Invoke-M365 @(
        'spo', 'roledefinition', 'add',
        '--webUrl', $SiteUrl,
        '--name', $StaffRoleName,
        '--description', 'Contribute without delete. Staff can add and edit their own records and cannot delete them.',
        '--rights', ($rights -join ',')
    )
    $roles = @(Get-M365Json @('spo', 'roledefinition', 'list', '--webUrl', $SiteUrl))
    $staffRole = $roles | Where-Object { $_.Name -eq $StaffRoleName } | Select-Object -First 1
}
if (-not $staffRole) { throw "Permission level $StaffRoleName was not created." }
$staffRoleId = [int]$staffRole.Id
$staffRights = @($staffRole.BasePermissionsValue)
if ($staffRights -contains 'DeleteListItems') {
    throw "$StaffRoleName still includes DeleteListItems."
}

Write-Host 'Granting site access to Staff and Reviewers...'
$webAssignments = Get-WebRoleAssignments
if (-not (Test-PrincipalHasRole -Assignments $webAssignments -LoginFragment $StaffGroupId -RoleId $RoleRead)) {
    $null = Invoke-M365 @(
        'spo', 'web', 'roleassignment', 'add',
        '--webUrl', $SiteUrl,
        '--entraGroupId', $StaffGroupId,
        '--roleDefinitionId', "$RoleRead"
    )
}
if (-not (Test-PrincipalHasRole -Assignments $webAssignments -LoginFragment $ReviewersGroupId -RoleId $RoleRead)) {
    $null = Invoke-M365 @(
        'spo', 'web', 'roleassignment', 'add',
        '--webUrl', $SiteUrl,
        '--entraGroupId', $ReviewersGroupId,
        '--roleDefinitionId', "$RoleRead"
    )
}

$questionsList = Ensure-List -Title 'Skills Questions' -Description 'Catalogue of skills questions. Staff read; reviewers edit.'
$answersList = Ensure-List -Title 'Skills Answers' -Description 'Tall skills answers. One row per person per question.'
$conflictsList = Ensure-List -Title 'Conflicts of Interest' -Description 'One row per declared organisation, plus Nothing to declare.'

# Skills Questions
Ensure-Field 'Skills Questions' 'Section' (New-FieldXml -Type 'Text' -Name 'Section' -DisplayName 'Section' -Required)
Ensure-Field 'Skills Questions' 'SortOrder' (New-FieldXml -Type 'Number' -Name 'SortOrder' -DisplayName 'SortOrder' -Required)
Ensure-Field 'Skills Questions' 'QuestionText' (New-FieldXml -Type 'Note' -Name 'QuestionText' -DisplayName 'QuestionText' -Required)
Ensure-Field 'Skills Questions' 'AnswerType' (New-FieldXml -Type 'Choice' -Name 'AnswerType' -DisplayName 'AnswerType' -Required -Format 'Dropdown' -Choices @('YNW_Details', 'YN_Details', 'Text', 'MultiSelect', 'Number_1_5'))
Ensure-Field 'Skills Questions' 'Options' (New-FieldXml -Type 'Note' -Name 'Options' -DisplayName 'Options')
Ensure-Field 'Skills Questions' 'Active' (New-FieldXml -Type 'Boolean' -Name 'Active' -DisplayName 'Active' -Default '1')
Set-FieldProperties 'Skills Questions' 'Title' @{ Title = 'QuestionKey'; Indexed = 'true'; EnforceUniqueValues = 'true'; Required = 'true' }

# Skills Answers
# Create columns with internal-name display labels first. SharePoint derives the
# internal name from the display name when they differ, so export headings are
# applied afterwards with Set-FieldDisplayName.
Ensure-Field 'Skills Answers' 'UserKey' (New-FieldXml -Type 'Text' -Name 'UserKey' -DisplayName 'UserKey' -Required -Indexed)
Ensure-Field 'Skills Answers' 'StaffName' (New-FieldXml -Type 'Text' -Name 'StaffName' -DisplayName 'StaffName' -Required)
Ensure-Field 'Skills Answers' 'QuestionKey' (New-FieldXml -Type 'Text' -Name 'QuestionKey' -DisplayName 'QuestionKey' -Required -Indexed)
Ensure-Field 'Skills Answers' 'Section' (New-FieldXml -Type 'Text' -Name 'Section' -DisplayName 'Section')
Ensure-Field 'Skills Answers' 'Question' (New-FieldXml -Type 'Note' -Name 'Question' -DisplayName 'Question')
Ensure-Field 'Skills Answers' 'Answer' (New-FieldXml -Type 'Note' -Name 'Answer' -DisplayName 'Answer')
Ensure-Field 'Skills Answers' 'Details' (New-FieldXml -Type 'Note' -Name 'Details' -DisplayName 'Details')
Ensure-Field 'Skills Answers' 'LastUpdated' (New-FieldXml -Type 'DateTime' -Name 'LastUpdated' -DisplayName 'LastUpdated' -Format 'DateTime')
# SharePoint blocks EnforceUniqueValues on lists with ReadSecurity=2 / WriteSecurity=2.
# Keep AnswerKey indexed. The canvas app must Patch by AnswerKey to prevent duplicates.
Set-FieldProperties 'Skills Answers' 'Title' @{ Title = 'AnswerKey'; Indexed = 'true'; EnforceUniqueValues = 'false'; Required = 'true' }
Set-FieldDisplayName 'Skills Answers' 'StaffName' 'Name'
Set-FieldDisplayName 'Skills Answers' 'LastUpdated' 'Last updated'

# Conflicts of Interest
Ensure-Field 'Conflicts of Interest' 'UserKey' (New-FieldXml -Type 'Text' -Name 'UserKey' -DisplayName 'UserKey' -Required -Indexed)
Ensure-Field 'Conflicts of Interest' 'StaffName' (New-FieldXml -Type 'Text' -Name 'StaffName' -DisplayName 'StaffName' -Required)
Ensure-Field 'Conflicts of Interest' 'PrincipiaEmail' (New-FieldXml -Type 'Text' -Name 'PrincipiaEmail' -DisplayName 'PrincipiaEmail' -Required)
Ensure-Field 'Conflicts of Interest' 'Status' (New-FieldXml -Type 'Choice' -Name 'Status' -DisplayName 'Status' -Required -Indexed -Format 'Dropdown' -Choices @('Current', 'Ended', 'Nothing to declare') -Default 'Current')
Ensure-Field 'Conflicts of Interest' 'DateEnded' (New-FieldXml -Type 'DateTime' -Name 'DateEnded' -DisplayName 'DateEnded' -Format 'DateOnly')
Ensure-Field 'Conflicts of Interest' 'OrganisationType' (New-FieldXml -Type 'Note' -Name 'OrganisationType' -DisplayName 'OrganisationType')
Ensure-Field 'Conflicts of Interest' 'RoleAtOrg' (New-FieldXml -Type 'Text' -Name 'RoleAtOrg' -DisplayName 'RoleAtOrg')
Ensure-Field 'Conflicts of Interest' 'DateBegan' (New-FieldXml -Type 'DateTime' -Name 'DateBegan' -DisplayName 'DateBegan' -Format 'DateOnly')
Ensure-Field 'Conflicts of Interest' 'ExpectedDuration' (New-FieldXml -Type 'Text' -Name 'ExpectedDuration' -DisplayName 'ExpectedDuration')
$yesNoDontKnow = @('Yes', 'No', "Don't know")
Ensure-Field 'Conflicts of Interest' 'PeopleInCommon' (New-FieldXml -Type 'Choice' -Name 'PeopleInCommon' -DisplayName 'PeopleInCommon' -Format 'Dropdown' -Choices $yesNoDontKnow)
Ensure-Field 'Conflicts of Interest' 'PeopleInCommonDetails' (New-FieldXml -Type 'Note' -Name 'PeopleInCommonDetails' -DisplayName 'PeopleInCommonDetails')
Ensure-Field 'Conflicts of Interest' 'SubjectOverlap' (New-FieldXml -Type 'Choice' -Name 'SubjectOverlap' -DisplayName 'SubjectOverlap' -Format 'Dropdown' -Choices $yesNoDontKnow)
Ensure-Field 'Conflicts of Interest' 'SubjectOverlapDetails' (New-FieldXml -Type 'Note' -Name 'SubjectOverlapDetails' -DisplayName 'SubjectOverlapDetails')
Ensure-Field 'Conflicts of Interest' 'ClientsInCommon' (New-FieldXml -Type 'Choice' -Name 'ClientsInCommon' -DisplayName 'ClientsInCommon' -Format 'Dropdown' -Choices $yesNoDontKnow)
Ensure-Field 'Conflicts of Interest' 'ClientsInCommonDetails' (New-FieldXml -Type 'Note' -Name 'ClientsInCommonDetails' -DisplayName 'ClientsInCommonDetails')
Ensure-Field 'Conflicts of Interest' 'OtherConflict' (New-FieldXml -Type 'Choice' -Name 'OtherConflict' -DisplayName 'OtherConflict' -Format 'Dropdown' -Choices $yesNoDontKnow)
Ensure-Field 'Conflicts of Interest' 'OtherConflictDetails' (New-FieldXml -Type 'Note' -Name 'OtherConflictDetails' -DisplayName 'OtherConflictDetails')
Ensure-Field 'Conflicts of Interest' 'LastUpdated' (New-FieldXml -Type 'DateTime' -Name 'LastUpdated' -DisplayName 'LastUpdated' -Format 'DateTime')
Set-FieldProperties 'Conflicts of Interest' 'Title' @{ Title = 'Organisation'; Required = 'true' }
Set-FieldDisplayName 'Conflicts of Interest' 'StaffName' 'Name'
Set-FieldDisplayName 'Conflicts of Interest' 'PrincipiaEmail' 'Principia email'
Set-FieldDisplayName 'Conflicts of Interest' 'DateEnded' 'Date ended'
Set-FieldDisplayName 'Conflicts of Interest' 'OrganisationType' 'Type of organisation'
Set-FieldDisplayName 'Conflicts of Interest' 'RoleAtOrg' 'Role'
Set-FieldDisplayName 'Conflicts of Interest' 'DateBegan' 'Date work began'
Set-FieldDisplayName 'Conflicts of Interest' 'ExpectedDuration' 'Expected duration'
Set-FieldDisplayName 'Conflicts of Interest' 'LastUpdated' 'Last updated'

Write-Host 'Applying list settings...'
$null = Invoke-M365 @(
    'spo', 'list', 'set',
    '--webUrl', $SiteUrl,
    '--title', 'Skills Questions',
    '--enableVersioning', 'true',
    '--majorVersionLimit', '50',
    '--enableAttachments', 'false',
    '--disableCommenting', 'true',
    '--readSecurity', '1',
    '--writeSecurity', '1'
)
foreach ($privateList in @('Skills Answers', 'Conflicts of Interest')) {
    $null = Invoke-M365 @(
        'spo', 'list', 'set',
        '--webUrl', $SiteUrl,
        '--title', $privateList,
        '--enableVersioning', 'true',
        '--majorVersionLimit', '50',
        '--enableAttachments', 'false',
        '--disableCommenting', 'true',
        '--readSecurity', '2',
        '--writeSecurity', '2'
    )
}

function Set-ListAccess {
    param(
        [string]$ListTitle,
        [int]$StaffPermissionId
    )
    Write-Host "Setting unique permissions on $ListTitle"
    $null = Invoke-M365 @(
        'spo', 'list', 'roleinheritance', 'break',
        '--webUrl', $SiteUrl,
        '--listTitle', $ListTitle,
        '--clearExistingPermissions',
        '--force'
    )
    $null = Invoke-M365 @(
        'spo', 'list', 'roleassignment', 'add',
        '--webUrl', $SiteUrl,
        '--listTitle', $ListTitle,
        '--entraGroupId', $StaffGroupId,
        '--roleDefinitionId', "$StaffPermissionId"
    )
    $null = Invoke-M365 @(
        'spo', 'list', 'roleassignment', 'add',
        '--webUrl', $SiteUrl,
        '--listTitle', $ListTitle,
        '--entraGroupId', $ReviewersGroupId,
        '--roleDefinitionId', "$RoleFullControl"
    )
}

function Set-PrivateOpsAccess {
    param([string]$ListTitle)
    Write-Host "Setting unique permissions on $ListTitle"
    $null = Invoke-M365 @(
        'spo', 'list', 'roleinheritance', 'break',
        '--webUrl', $SiteUrl,
        '--listTitle', $ListTitle,
        '--clearExistingPermissions',
        '--force'
    )
    $null = Invoke-M365 @(
        'spo', 'list', 'roleassignment', 'add',
        '--webUrl', $SiteUrl,
        '--listTitle', $ListTitle,
        '--upn', $ServiceAccount,
        '--roleDefinitionId', "$RoleFullControl"
    )
    $null = Invoke-M365 @(
        'spo', 'list', 'roleassignment', 'add',
        '--webUrl', $SiteUrl,
        '--listTitle', $ListTitle,
        '--entraGroupId', $ReviewersGroupId,
        '--roleDefinitionId', "$RoleFullControl"
    )
}

function Get-EntraGroupUsers {
    param([string]$GroupId)
    $members = @(Get-M365Json @('entra', 'group', 'member', 'list', '--groupId', $GroupId, '--properties', 'id,displayName,userPrincipalName,mail'))
    return @($members | Where-Object { $_.userPrincipalName })
}

function Sync-DirectoryList {
    param(
        [string]$ListTitle,
        [string]$GroupId,
        [switch]$IncludeNameAndEmail
    )
    Write-Host "Syncing $ListTitle from Entra group $GroupId"
    $wanted = @{}
    foreach ($member in (Get-EntraGroupUsers -GroupId $GroupId)) {
        $key = ([string]$member.userPrincipalName).ToLowerInvariant()
        $wanted[$key] = $member
    }
    $fieldList = if ($IncludeNameAndEmail) { 'Id,Title,UserKey,StaffName,PrincipiaEmail' } else { 'Id,Title,UserKey' }
    $existing = @(Get-M365Json @('spo', 'listitem', 'list', '--webUrl', $SiteUrl, '--listTitle', $ListTitle, '--fields', $fieldList))
    foreach ($row in $existing) {
        $rowKey = ([string]$row.Title).ToLowerInvariant()
        if (-not $wanted.ContainsKey($rowKey)) {
            Write-Host "Removing stale $ListTitle row $rowKey"
            $null = Invoke-M365 @('spo', 'listitem', 'remove', '--webUrl', $SiteUrl, '--listTitle', $ListTitle, '--id', "$($row.Id)", '--force')
        }
    }
    $existing = @(Get-M365Json @('spo', 'listitem', 'list', '--webUrl', $SiteUrl, '--listTitle', $ListTitle, '--fields', $fieldList))
    foreach ($key in $wanted.Keys) {
        $member = $wanted[$key]
        $displayName = [string]$member.displayName
        $email = if ($member.mail) { [string]$member.mail } else { [string]$member.userPrincipalName }
        $match = $existing | Where-Object { ([string]$_.Title).ToLowerInvariant() -eq $key } | Select-Object -First 1
        $itemArgs = @('--Title', $key, '--UserKey', $key)
        if ($IncludeNameAndEmail) {
            $itemArgs += @('--StaffName', $displayName, '--PrincipiaEmail', $email)
        }
        if ($match) {
            $same = (([string]$match.UserKey).ToLowerInvariant() -eq $key)
            if ($IncludeNameAndEmail) {
                $same = $same -and ([string]$match.StaffName -eq $displayName) -and ([string]$match.PrincipiaEmail -eq $email)
            }
            if ($same) { continue }
            $null = Invoke-M365 (@(
                    'spo', 'listitem', 'set',
                    '--webUrl', $SiteUrl,
                    '--listTitle', $ListTitle,
                    '--id', "$($match.Id)"
                ) + $itemArgs)
        }
        else {
            Write-Host "Adding $ListTitle $key"
            $null = Invoke-M365 (@(
                    'spo', 'listitem', 'add',
                    '--webUrl', $SiteUrl,
                    '--listTitle', $ListTitle
                ) + $itemArgs)
        }
    }
}

Set-ListAccess -ListTitle 'Skills Questions' -StaffPermissionId $RoleRead
Set-ListAccess -ListTitle 'Skills Answers' -StaffPermissionId $staffRoleId
Set-ListAccess -ListTitle 'Conflicts of Interest' -StaffPermissionId $staffRoleId

# Helper lists keep the flows and canvas on SharePoint + Outlook only.
# Microsoft Entra ID Get group members is Standard, but the connector asks for
# directory write consent and is unreliable under MFA Conditional Access.
$null = Ensure-List -Title 'Reminder Log' -Description 'FR-16 dedupe. Staff have no access.'
Ensure-Field 'Reminder Log' 'UserKey' (New-FieldXml -Type 'Text' -Name 'UserKey' -DisplayName 'UserKey' -Required -Indexed)
Ensure-Field 'Reminder Log' 'LastReminded' (New-FieldXml -Type 'DateTime' -Name 'LastReminded' -DisplayName 'LastReminded' -Format 'DateTime')
Ensure-Field 'Reminder Log' 'FlowName' (New-FieldXml -Type 'Text' -Name 'FlowName' -DisplayName 'FlowName')
Set-FieldDisplayName 'Reminder Log' 'Title' 'UserKey'
Set-PrivateOpsAccess -ListTitle 'Reminder Log'

$null = Ensure-List -Title 'Staff Directory' -Description 'Current Staff group members for FR-17. Staff have no access.'
Ensure-Field 'Staff Directory' 'UserKey' (New-FieldXml -Type 'Text' -Name 'UserKey' -DisplayName 'UserKey' -Required -Indexed -Unique)
Ensure-Field 'Staff Directory' 'StaffName' (New-FieldXml -Type 'Text' -Name 'StaffName' -DisplayName 'StaffName' -Required)
Ensure-Field 'Staff Directory' 'PrincipiaEmail' (New-FieldXml -Type 'Text' -Name 'PrincipiaEmail' -DisplayName 'PrincipiaEmail' -Required)
Set-FieldProperties 'Staff Directory' 'Title' @{ Title = 'UserKey'; Indexed = 'true'; EnforceUniqueValues = 'true'; Required = 'true' }
Set-PrivateOpsAccess -ListTitle 'Staff Directory'

$null = Ensure-List -Title 'App Reviewers' -Description 'Reviewer lookup for the canvas app. Staff can read; they cannot see answers here.'
Ensure-Field 'App Reviewers' 'UserKey' (New-FieldXml -Type 'Text' -Name 'UserKey' -DisplayName 'UserKey' -Required -Indexed -Unique)
Set-FieldProperties 'App Reviewers' 'Title' @{ Title = 'UserKey'; Indexed = 'true'; EnforceUniqueValues = 'true'; Required = 'true' }
Set-ListAccess -ListTitle 'App Reviewers' -StaffPermissionId $RoleRead

Sync-DirectoryList -ListTitle 'Staff Directory' -GroupId $StaffGroupId -IncludeNameAndEmail
Sync-DirectoryList -ListTitle 'App Reviewers' -GroupId $ReviewersGroupId

Write-Host 'Seeding Skills Questions...'
$existingItems = @(Get-M365Json @('spo', 'listitem', 'list', '--webUrl', $SiteUrl, '--listTitle', 'Skills Questions', '--fields', 'Id,Title,Section,SortOrder,QuestionText,AnswerType,Options,Active'))
foreach ($question in $seed) {
    $match = $existingItems | Where-Object { $_ -and $_.Title -eq $question.QuestionKey } | Select-Object -First 1
    $activeValue = if ($question.Active) { 'true' } else { 'false' }
    $optionsValue = if ($null -eq $question.Options) { '' } else { [string]$question.Options }
    if ($match) {
        $existingOptions = if ($null -eq $match.Options) { '' } else { [string]$match.Options }
        $existingActive = if ($match.Active) { 'true' } else { 'false' }
        $unchanged = (
            [string]$match.Section -eq [string]$question.Section -and
            [string]$match.SortOrder -eq [string]$question.SortOrder -and
            [string]$match.QuestionText -eq [string]$question.QuestionText -and
            [string]$match.AnswerType -eq [string]$question.AnswerType -and
            $existingOptions -eq $optionsValue -and
            $existingActive -eq $activeValue
        )
        if ($unchanged) { continue }
    }
    $itemArgs = @(
        '--Title', $question.QuestionKey,
        '--Section', $question.Section,
        '--SortOrder', "$($question.SortOrder)",
        '--QuestionText', $question.QuestionText,
        '--AnswerType', $question.AnswerType,
        '--Active', $activeValue
    )
    if (-not [string]::IsNullOrEmpty($optionsValue)) {
        $itemArgs += @('--Options', $optionsValue)
    }
    if ($match) {
        $null = Invoke-M365 (@(
            'spo', 'listitem', 'set',
            '--webUrl', $SiteUrl,
            '--listTitle', 'Skills Questions',
            '--id', "$($match.Id)"
        ) + $itemArgs)
    }
    else {
        Write-Host "Seeding $($question.QuestionKey)"
        $null = Invoke-M365 (@(
            'spo', 'listitem', 'add',
            '--webUrl', $SiteUrl,
            '--listTitle', 'Skills Questions'
        ) + $itemArgs)
    }
}

Ensure-View -ListTitle 'Skills Questions' -Title 'All questions' -Fields 'Title,Section,SortOrder,QuestionText,AnswerType,Active' -ViewQuery '<OrderBy><FieldRef Name="SortOrder" Ascending="TRUE" /></OrderBy>' -Default
Ensure-View -ListTitle 'Skills Answers' -Title 'Export - Skills' -Fields 'StaffName,Section,Question,Answer,Details,LastUpdated' -ViewQuery '<OrderBy><FieldRef Name="StaffName" Ascending="TRUE" /><FieldRef Name="QuestionKey" Ascending="TRUE" /></OrderBy>' -Default
$activeConflictsQuery = '<Where><Neq><FieldRef Name="Status" /><Value Type="Choice">Ended</Value></Neq></Where><OrderBy><FieldRef Name="StaffName" Ascending="TRUE" /></OrderBy>'
$conflictExportFields = 'StaffName,PrincipiaEmail,Status,Title,OrganisationType,RoleAtOrg,DateBegan,ExpectedDuration,PeopleInCommon,PeopleInCommonDetails,SubjectOverlap,SubjectOverlapDetails,ClientsInCommon,ClientsInCommonDetails,OtherConflict,OtherConflictDetails,LastUpdated'
Ensure-View -ListTitle 'Conflicts of Interest' -Title 'Export - Active Conflicts' -Fields $conflictExportFields -ViewQuery $activeConflictsQuery -Default
Ensure-View -ListTitle 'Conflicts of Interest' -Title 'Export - All Conflicts' -Fields "$conflictExportFields,DateEnded" -ViewQuery '<OrderBy><FieldRef Name="StaffName" Ascending="TRUE" /></OrderBy>'

Write-Host 'Provision complete.'
Write-Host "Site: $SiteUrl"
Write-Host "Staff role: $StaffRoleName ($staffRoleId)"
