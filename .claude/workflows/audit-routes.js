// ルート監査ワークフロー（雛形）
// lib/app/router.dart に定義されたルートと、画面ファイルの対応を洗い出す。
// 実行例: node .claude/workflows/audit-routes.js
const fs = require('fs');
const path = require('path');

const root = path.resolve(__dirname, '..', '..');
const routerSrc = fs.readFileSync(path.join(root, 'lib/app/router.dart'), 'utf8');

const routes = [...routerSrc.matchAll(/path:\s*'([^']+)'/g)].map((m) => m[1]);

console.log('定義されているルート:');
for (const r of routes) console.log(`  - ${r}`);
if (routes.length === 0) console.log('  (ルートが見つかりませんでした)');
