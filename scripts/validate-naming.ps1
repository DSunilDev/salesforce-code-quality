$errors = @()

# Custom Objects
Get-ChildItem "force-app/main/default/objects" -Directory | ForEach-Object {
    if ($_.Name -notmatch '^PRC_') {
        $errors += "Object Naming Violation: $($_.Name)"
    }
}

# Flows
Get-ChildItem "force-app/main/default/flows" -Filter "*.flow-meta.xml" -ErrorAction SilentlyContinue | ForEach-Object {
    if ($_.BaseName -notmatch '^PRC_') {
        $errors += "Flow Naming Violation: $($_.BaseName)"
    }
}

# Apex Classes
Get-ChildItem "force-app/main/default/classes" -Filter "*.cls" | ForEach-Object {
    if ($_.BaseName -notmatch '^PRC') {
        $errors += "Class Naming Violation: $($_.BaseName)"
    }
}

Get-ChildItem "force-app/main/default/triggers" -Filter "*.trigger" | ForEach-Object {
    if ($_.BaseName -notmatch '^PRC') {
        $errors += "Trigger Naming Violation: $($_.BaseName)"
    }
}

if ($errors.Count -gt 0) {
    Write-Host ""
    Write-Host "=== Naming Convention Violations ==="
    $errors | ForEach-Object { Write-Host $_ }

    exit 1
}

Write-Host "All metadata names comply with standards"