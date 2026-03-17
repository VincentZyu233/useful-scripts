# --- Node ---
$env:FNM_NODE_DIST_MIRROR = "https://npmmirror.com/mirrors/node"
$env:FNM_DIR = "D:\SSoftwareFiles\nodejs\fnm"
fnm env --use-on-cd | Out-String | Invoke-Expression
$env:npm_config_cache = "E:\cache\node\npm-cache"

# --- fnm reload ---
function fnmr { fnm env --use-on-cd | Out-String | Invoke-Expression }