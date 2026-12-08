# 发布 dsh-finance-review 到 npm + GitHub
# 用法：在 PowerShell 里执行  .\发布.ps1 -Repo "https://github.com/hzdw327/dsh-finance-review.git"
# 前置：本机已装 Node.js(>=20) 与 Git；先执行 npm login 登录 npm 账号
param(
  [string]$Repo = "https://github.com/hzdw327/dsh-finance-review.git"
)
$ErrorActionPreference = "Stop"
Set-Location $PSScriptRoot

Write-Host "== 1/5 环境检查 ==" -ForegroundColor Cyan
node -v; npm -v; git --version
npm whoami

Write-Host "== 2/5 打包自检 ==" -ForegroundColor Cyan
npm pack --dry-run

Write-Host "== 3/5 提交到 Git ==" -ForegroundColor Cyan
if (-not (Test-Path ".git")) { git init | Out-Null }
git add -A
git -c user.name="hzdw327" -c user.email="2657160571@qq.com" commit -m "feat: finance-review 1.0.0 skill bundle" 2>$null
git branch -M main
git remote remove origin 2>$null
git remote add origin $Repo
git push -u origin main

Write-Host "== 4/5 发布 npm ==" -ForegroundColor Cyan
npm publish --access public

Write-Host "== 5/5 完成 ==" -ForegroundColor Green
Write-Host "npm: https://www.npmjs.com/package/dsh-finance-review"
Write-Host "仓库: $Repo"
Write-Host "市场索引由 GitHub 仓库自动抓取，收录有延迟（小时级），无需提交申请。"
