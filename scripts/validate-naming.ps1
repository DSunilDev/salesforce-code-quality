$errors = @()

# Custom Objects
Get-ChildItem "force-app/main/default/objects" -Directory -ErrorAction SilentlyContinue | ForEach-Object {
    if ($_.Name -notmatch '^PRC_') {
        $errors += "Object Naming Violation: $($_.Name)"
    }
}

# Custom Fields
Get-ChildItem "force-app/main/default/objects" -Recurse -Filter "*.field-meta.xml" -ErrorAction SilentlyContinue | ForEach-Object {
    if ($_.BaseName -notmatch '^PRC_') {
        $errors += "Field Naming Violation: $($_.BaseName)"
    }
}

# Flows
Get-ChildItem "force-app/main/default/flows" -Filter "*.flow-meta.xml" -ErrorAction SilentlyContinue | ForEach-Object {
    if ($_.BaseName -notmatch '^PRC_') {
        $errors += "Flow Naming Violation: $($_.BaseName)"
    }
}

# Apex Classes
Get-ChildItem "force-app/main/default/classes" -Filter "*.cls" -ErrorAction SilentlyContinue | ForEach-Object {
    if ($_.BaseName -notmatch '^PRC') {
        $errors += "Class Naming Violation: $($_.BaseName)"
    }
}

# Triggers
Get-ChildItem "force-app/main/default/triggers" -Filter "*.trigger" -ErrorAction SilentlyContinue | ForEach-Object {
    if ($_.BaseName -notmatch '^PRC') {
        $errors += "Trigger Naming Violation: $($_.BaseName)"
    }
}

# LWC Components
Get-ChildItem "force-app/main/default/lwc" -Directory -ErrorAction SilentlyContinue | ForEach-Object {
    if ($_.Name -notmatch '^prc') {
        $errors += "LWC Naming Violation: $($_.Name)"
    }
}

if ($errors.Count -gt 0) {

    Write-Host ""
    Write-Host "====================================="
    Write-Host "NAMING CONVENTION VIOLATIONS FOUND"
    Write-Host "====================================="

    $errors | ForEach-Object { Write-Host $_ }

    exit 1
}

Write-Host "All metadata names comply with standards."
