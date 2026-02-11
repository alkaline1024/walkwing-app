# Windows PowerShell script to clean and build the Flutter project

Write-Host "Running flutter clean..."
flutter clean

Write-Host "Removing swagger generated code..."
Remove-Item -Recurse -Force lib\app\swagger_generated_code

Write-Host "Getting packages..."
flutter pub get

Write-Host "Running build_runner..."
dart run build_runner build --delete-conflicting-outputs

Write-Host "Done."
