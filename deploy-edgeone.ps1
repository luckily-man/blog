# EdgeOne Pages 部署脚本
# 使用前请确保：1) Node 版本 >= 18  2) 在下方或环境变量中配置 API Token 与项目名

$ProjectName = "lzk-blog"
$Token = $env:EDGEONE_PAGES_API_TOKEN
if (-not $Token) {
    # 若未设置环境变量，可从 Cursor MCP 配置读取（仅本机）
    $mcpPath = "$env:USERPROFILE\.cursor\mcp.json"
    if (Test-Path $mcpPath) {
        $mcp = Get-Content $mcpPath -Raw | ConvertFrom-Json
        $Token = $mcp.mcpServers.'edgeone-pages-mcp-server'.env.EDGEONE_PAGES_API_TOKEN
        $ProjectName = $mcp.mcpServers.'edgeone-pages-mcp-server'.env.EDGEONE_PAGES_PROJECT_NAME
    }
}
if (-not $Token) {
    Write-Host "错误: 未找到 EDGEONE_PAGES_API_TOKEN。请设置环境变量或在 Cursor 的 mcp.json 中配置。" -ForegroundColor Red
    exit 1
}

$dir = $PSScriptRoot
Write-Host "正在部署: $dir -> 项目 $ProjectName" -ForegroundColor Cyan
npx --yes edgeone pages deploy $dir -n $ProjectName -t $Token
if ($LASTEXITCODE -eq 0) { Write-Host "部署完成。" -ForegroundColor Green } else { exit $LASTEXITCODE }
