# Default task
task Default -Jobs Pack, Test

# Clean build artifacts
task Clean {
    Write-Build Green "Cleaning build artifacts..."
    Remove-Item -Path './buildartifacts' -Recurse -Force -ErrorAction SilentlyContinue
}

# Build/Pack nuget packages
task Pack Clean, {
    Write-Build Green "Packing Chocolatey packages..."
    Get-ChildItem -Path '.' -Filter '*.nuspec' | ForEach-Object {
        # choco pack $_.FullName --outputdirectory ./buildartifacts
    }
}

# Run tests
task Test {
    Write-Build Green "Running tests..."    
}

# Push packages to Chocolatey
task Push Pack, {
    Write-Build Green "Pushing packages to Chocolatey..."
    Get-ChildItem -Path './buildartifacts' -Filter '*.nupkg' | ForEach-Object {
        # choco push $_.FullName
    }
}