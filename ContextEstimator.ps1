# Copyright 2026 Craig Larsen
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#     https://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

$exts = @("*.cs","*.cshtml","*.razor","*.xaml","*.json","*.xml","*.config","*.sql","*.js","*.ts","*.css","*.scss","*.md")

$files = Get-ChildItem -Recurse -File -Include $exts |
    Where-Object { $_.FullName -notmatch '\\(bin|obj|packages|node_modules|TestResults|artifacts)\\' }

$totalChars = 0
$totalLines = 0

foreach ($file in $files) {
    $text = Get-Content $file.FullName -Raw -ErrorAction SilentlyContinue
    if ($null -ne $text) {
        $totalChars += $text.Length
        $totalLines += ($text -split "`r?`n").Count
    }
}

$estimatedTokensConservative = [math]::Round($totalChars / 3)
$estimatedTokensOfficial = [math]::Round($totalChars / 4)

[PSCustomObject]@{
    Files                              = $files.Count.ToString("N0")
    TotalChars                         = $totalChars.ToString("N0")
    TotalLines                         = $totalLines.ToString("N0")
    EstimatedTokens_Conservative       = $estimatedTokensConservative.ToString("N0")
    EstimatedTokens_OfficialRuleOfThumb = $estimatedTokensOfficial.ToString("N0")
}