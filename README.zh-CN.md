# Lumen Series

[English](README.md) | **简体中文**

![Lumen Series Typora 写作主题](assets/preview/lumen-series-poster-zh-cn.png)

Lumen Series（`v2.0.0`）是一套面向长文写作、技术笔记与正式 PDF 导出的 Typora 现代编辑风主题。

它以衬线正文搭配克制的无衬线界面，通过细边框、柔和的表面层级与恰当的留白建立秩序，让注意力始终停留在文字本身。

## 主题列表

| 配色 | Light | Dark | 气质 |
| --- | --- | --- | --- |
| Azure | **Lumen Azure Light** | **Lumen Azure Dark** | 清透、理性、现代蓝调 |
| Forest | **Lumen Forest Light** | **Lumen Forest Dark** | 沉静、自然、深林翡翠 |

## 设计特点

- **屏幕与打印双字体策略：** 日常在屏幕上写作阅读时，优先使用 `Georgia` 搭配宋体（`Noto Serif SC`、`Songti SC`、`SimSun`），在 1080p 与高分屏下都保持锐利清晰；导出 PDF 时，打印样式会自动切换为 `Times New Roman` + 楷体（`KaiTi`），兼顾日常清晰度与正式文稿的书面质感。
- **克制的编辑风层级：** H1–H6 节奏分明，H2 采用短强调线，H3 采用紧凑的 `//` 等宽前缀；引用块、YAML Front Matter 与文内目录均采用细边框与轻表面色，去掉多余的阴影与花哨装饰。
- **专注的代码与图表呈现：** 代码块采用干净的细边框布局，无多余窗口装饰，并与 Typora 源代码模式共享同一套多色语义高亮；Mermaid 图表在明暗模式下均做了独立可读性适配。
- **通透的表格排版：** 采用无内部竖线的水平分割线设计；紧凑表格贴合内容宽度，宽数据表在表格容器内局部横向滚动，不会在窄窗口下把英文单词或标识符强行劈断，也不会撑破整页排版。
- **统一的 Typora 原生界面：** 侧边栏文件树、大纲、快速打开、搜索面板、表格工具栏以及 Typora「偏好设置」窗口均完全遵循当前主题的明暗配色，界面观感完整统一。

## 安装方式

### 方式一：从 Releases 下载（推荐）

1. 前往 [GitHub Releases](https://github.com/HenryK39B5/typora_theme_custom/releases) 下载 `lumen-series-v2.0.0.zip`。
2. 在 Typora 中打开 `文件` -> `偏好设置` -> `外观`，点击 `打开主题文件夹`。
3. 将压缩包直接解压到主题目录中，确保 4 个 `.css` 入口文件与 `lumen-series/` 文件夹位于同一级：

```text
themes/
  lumen-azure-light.css
  lumen-azure-dark.css
  lumen-forest-light.css
  lumen-forest-dark.css
  lumen-series/
    _base.css
    code-mermaid.css
    components.css
    layout.css
    print.css
    tables.css
    tokens-bridge.css
    typography.css
    ui-chrome.css
```

4. 重启 Typora，在 `主题` 菜单中选择任意 Lumen 主题即可。

### 方式二：克隆仓库

克隆本仓库后，将 `src/` 目录下的全部内容按上述结构复制到 Typora 主题文件夹中。

## PDF 导出建议

Lumen 内置完整的 A4 打印样式：白色纸张底色、自动表头重复、防跨页断行，并自动切换为 `Times New Roman` + 楷体排版。

在 Windows 和 Linux 下，Typora 原生 PDF 页眉与页脚位于主题 CSS 控制之外，若直接使用 Dark 主题按 `Current Theme`（当前主题）导出，原生页眉页脚仍可能保留暗色背景。建议在 Typora 中一次性建好两个基于 Light 主题的导出预设，之后无论当前使用 Light 还是 Dark 主题，都可以直接导出：

| 导出预设 | 使用主题 | 适用场景 |
| --- | --- | --- |
| `PDF - Lumen Azure` | `Lumen Azure Light` | Lumen Azure Light / Dark |
| `PDF - Lumen Forest` | `Lumen Forest Light` | Lumen Forest Light / Dark |

1. 按 `Ctrl + ,` 打开偏好设置，进入 `导出`。
2. 点击左下角 `+` 号新建 `PDF (Typora / WebKit)`，重命名为 `PDF - Lumen Azure` 或 `PDF - Lumen Forest`。
3. 在右侧 `主题` 中选择对应的 Light 主题，并按需配置 A4 页边距、页眉与页脚。
4. 之后导出时直接从 `文件` -> `导出` 选择对应预设即可；其他非 Lumen 主题继续使用默认的 `PDF`（`Current Theme`）即可。

## 字体说明

Lumen 使用本地系统字体与完整回退链，开箱即用，无需额外安装字体：

- **屏幕阅读：** `Georgia`、`Newsreader`、`Source Serif 4`、`Noto Serif SC`、`Songti SC`、`SimSun`、`Microsoft YaHei`
- **打印 / PDF：** `Times New Roman`、`Georgia`、`KaiTi`、`SimKai`、`STKaiti`、`Microsoft YaHei`
- **界面与表格：** `Segoe UI`、`Microsoft YaHei`
- **代码：** `JetBrains Mono`、`Cascadia Code`、`Fira Code`、`Consolas`

推荐安装 **JetBrains Mono**（或使用 Windows 自带的 **Cascadia Code**）以获得最佳代码阅读体验。

## 开发与校验

校验主题变量、对比度与打印归一化契约：

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File scripts\validate-theme.ps1
```

重新生成中英文 4K 预览海报：

```powershell
node tools/poster/render.mjs
```

版本更新记录见 [CHANGELOG.md](CHANGELOG.md)。

## 开源协议

[MIT](LICENSE)
