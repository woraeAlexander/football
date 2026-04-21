$root = 'C:\Users\User\Desktop\html\New folder (5)'
$styleMap = [ordered]@{}
$counter = 0

function Get-ClassName($style) {
    if (-not $styleMap.ContainsKey($style)) {
        $counter++
        $styleMap[$style] = "generated-style-$counter"
    }
    return $styleMap[$style]
}

$regex = [regex]'(?<before><[^>]*?)(?:\s+)style="(?<style>[^"]*)"(?<after>[^>]*?>)'

Get-ChildItem -Path $root -Recurse -Filter '*.html' | ForEach-Object {
    $path = $_.FullName
    $content = Get-Content -Raw -Path $path
    $content = $regex.Replace($content, {
        param($m)
        $before = $m.Groups['before'].Value
        $style = $m.Groups['style'].Value.Trim()
        $after = $m.Groups['after'].Value
        $className = Get-ClassName $style

        if ($before -match 'class="([^"]*)"') {
            $existing = $matches[1]
            $newBefore = $before -replace 'class="([^"]*)"', "class=\"$existing $className\""
        } else {
            $newBefore = "$before class=\"$className\""
        }

        return "$newBefore$after"
    })

    while ($content -match 'class="([^"]*)"\s+class="([^"]*)"') {
        $content = [regex]::Replace($content, 'class="([^"]*)"\s+class="([^"]*)"', 'class="$1 $2"')
    }

    Set-Content -Path $path -Value $content
}

$cssPath = Join-Path $root 'assets\css\style.css'
$cssContent = "`n/* Generated helper classes from inline HTML styles */`n"
foreach ($style in $styleMap.Keys) {
    $cssContent += ".{0} {{ {1} }}`n" -f $styleMap[$style], $style
}

Add-Content -Path $cssPath -Value $cssContent
Write-Output "Generated $($styleMap.Count) helper classes and updated HTML files."
