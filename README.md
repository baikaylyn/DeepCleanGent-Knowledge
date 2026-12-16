# DeepCleanGent-Knowledge

DeepCleanGent 的可更新目录归因知识包。

## 文件

- `knowledge.json`：知识条目（目录名、bundle id、路径特征、关键词与解释）。
- `manifest.json`：当前版本清单，包含 `fileUrl` 与 `sha256`；DeepCleanGent 通过 Release 资产读取。

## 条目字段

| 字段 | 说明 |
|---|---|
| `id` | 唯一标识；同 id 会覆盖 App 内置条目 |
| `title` | 展示标题 |
| `dirNames` / `bundleIds` / `pathContains` / `keywords` | 自动匹配依据 |
| `owner` | 属于哪个软件或工具 |
| `purpose` | 是什么、用来做什么 |
| `deleteImpact` | 删除影响与建议 |
| `confidence` | `high` / `medium` / `low` |
| `source` / `updatedAt` | 来源与更新时间 |

## 发布

修改 `knowledge.json` 后：

```bash
./make-release.sh v2
```

脚本会更新 `manifest.json` 的 `sha256` 与 `fileUrl`（指向对应 tag 的 Release 资产），提交并创建 Release，上传 `manifest.json` 和 `knowledge.json`。

DeepCleanGent 默认同步地址：

```
https://github.com/baikaylyn/DeepCleanGent-Knowledge/releases/latest/download/manifest.json
```
